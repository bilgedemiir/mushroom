import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_litert/flutter_litert.dart';
import 'package:image/image.dart' as img;

class Prediction {
  final String label;
  final double score;
  Prediction(this.label, this.score);
}

class MushroomClassifier {
  static const int size = 224;
  late final Interpreter _interpreter;
  late final List<String> labels;
  int preMs = 0;
  int inferMs = 0;

  Future<void> load() async {
    _interpreter = await Interpreter.fromAsset('assets/mantar_model.tflite');
    final raw = await rootBundle.loadString('assets/labels.txt');
    labels = raw.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  }

  // TensorFlow tf.image.resize (bilinear, yarım piksel merkezli, antialias yok) ile aynı
  List<List<List<double>>> _resizeBilinear(img.Image src) {
    final w = src.width, h = src.height;
    final sx = w / size, sy = h / size;
    return List.generate(size, (y) {
      final fy = (y + 0.5) * sy - 0.5;
      final fyf = fy.floorToDouble();
      final y0 = fyf.toInt().clamp(0, h - 1).toInt();
      final y1 = (fyf.toInt() + 1).clamp(0, h - 1).toInt();
      final wy = fy - fyf;
      return List.generate(size, (x) {
        final fx = (x + 0.5) * sx - 0.5;
        final fxf = fx.floorToDouble();
        final x0 = fxf.toInt().clamp(0, w - 1).toInt();
        final x1 = (fxf.toInt() + 1).clamp(0, w - 1).toInt();
        final wx = fx - fxf;
        final p00 = src.getPixel(x0, y0), p01 = src.getPixel(x1, y0);
        final p10 = src.getPixel(x0, y1), p11 = src.getPixel(x1, y1);
        double ch(num a, num b, num c, num d) =>
            (a * (1 - wx) + b * wx) * (1 - wy) + (c * (1 - wx) + d * wx) * wy;
        return [
          ch(p00.r, p01.r, p10.r, p11.r),
          ch(p00.g, p01.g, p10.g, p11.g),
          ch(p00.b, p01.b, p10.b, p11.b),
        ];
      });
    });
  }

  List<Prediction> predict(File file) {
    final sw = Stopwatch()..start();
    final decoded = img.decodeImage(file.readAsBytesSync());
    if (decoded == null) throw Exception('Görüntü okunamadı');
    final upright = img.bakeOrientation(decoded);

    final input = [_resizeBilinear(upright)];          // [1, 224, 224, 3], 0-255
    final output = List.generate(1, (_) => List.filled(labels.length, 0.0));
    preMs = sw.elapsedMilliseconds;

    sw.reset();
    _interpreter.run(input, output);
    inferMs = sw.elapsedMilliseconds;

    final scores = (output[0] as List).cast<double>();
    final preds = List.generate(scores.length, (i) => Prediction(labels[i], scores[i]));
    preds.sort((a, b) => b.score.compareTo(a.score));
    return preds.take(3).toList();
  }
}