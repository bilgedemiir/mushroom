import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../classifier.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({super.key});

  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen>
    with AutomaticKeepAliveClientMixin {
  final _classifier = MushroomClassifier();
  final _picker = ImagePicker();
  File? _image;
  List<Prediction>? _results;
  bool _ready = false;
  bool _busy = false;
  String? _error;
  int? _ms;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _classifier.load().then((_) {
      if (mounted) setState(() => _ready = true);
    }).catchError((e) {
      if (mounted) setState(() => _error = 'Model yüklenemedi: $e');
    });
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final x = await _picker.pickImage(source: source);
      if (x == null) return;
      setState(() {
        _image = File(x.path);
        _results = null;
        _busy = true;
        _error = null;
      });
      await Future.delayed(const Duration(milliseconds: 50));
      final sw = Stopwatch()..start();
      final r = _classifier.predict(_image!);
      sw.stop();
      setState(() {
        _results = r;
        _ms = sw.elapsedMilliseconds;
        _busy = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Hata: $e';
        _busy = false;
      });
    }
  }

  Widget _buildSafetyWarningCard() {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFD99B26),
          width: 1.5,
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded,
              size: 22, color: Color(0xFF8A5A00)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Uyarı: Bu uygulama yalnızca cins düzeyinde tahmin yapar. '
              'Yenilebilirlik veya zehirlilik kararı için tek başına kesinlikle kullanılamaz.',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w600,
                color: Color(0xFF422B00),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _resultWidgets(Prediction top) {
    String msg;
    if (top.score >= 0.8) {
      msg = 'Yüksek güven';
    } else if (top.score >= 0.5) {
      msg = 'Olası sonuç, emin değilim';
    } else {
      msg = 'Tanıyamadım, mantarı farklı bir açıdan çekmeyi deneyin';
    }

    final barColors = [
      const Color(0xFF9C7BB8),
      const Color(0xFFE5A9B8),
      const Color(0xFFE6C86E),
    ];

    return [
      Text(
        msg,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.5,
          color: Color(0xFF23272E),
        ),
      ),
      const SizedBox(height: 8),
      for (int i = 0; i < _results!.length; i++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_results![i].label}  %${(_results![i].score * 100).toStringAsFixed(1).replaceAll('.', ',')}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF23272E),
                ),
              ),
              const SizedBox(height: 5),
              LinearProgressIndicator(
                value: _results![i].score,
                minHeight: 10,
                color: barColors[i % barColors.length],
                backgroundColor: barColors[i % barColors.length].withOpacity(0.18),
                borderRadius: BorderRadius.circular(6),
              ),
            ],
          ),
        ),
      const SizedBox(height: 6),
      if (_ms != null)
        Text(
          'Tahmin süresi: $_ms ms',
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF3D424D),
          ),
        ),
      const SizedBox(height: 14),
      _buildSafetyWarningCard(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    const pastelOrchidBox = Color(0xFFEADDF3);
    const pastelOrchidAccent = Color(0xFF9C7BB8);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Mantar cinsini tanıyın 🍄',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF23272E),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _ready
              ? 'Kamera veya galeriden bir mantar fotoğrafı seçin.'
              : 'Model yükleniyor...',
          style: const TextStyle(
            color: Color(0xFF3D424D),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        AspectRatio(
          aspectRatio: 4 / 3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: _image == null
                ? Container(
                    decoration: BoxDecoration(
                      color: pastelOrchidBox,
                      border: Border.all(
                        color: pastelOrchidAccent.withOpacity(0.45),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.photo_camera_outlined,
                        size: 48,
                        color: pastelOrchidAccent,
                      ),
                    ),
                  )
                : Image.file(_image!, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed:
                    _ready && !_busy ? () => _pick(ImageSource.camera) : null,
                icon: const Icon(Icons.photo_camera),
                label: const Text('Kamera'),
                style: FilledButton.styleFrom(
                  backgroundColor: pastelOrchidAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed:
                    _ready && !_busy ? () => _pick(ImageSource.gallery) : null,
                icon: const Icon(Icons.photo_library, color: Color(0xFF9E445C)),
                label: const Text(
                  'Galeri',
                  style: TextStyle(
                    color: Color(0xFF9E445C),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFFFCEEF2),
                  side: const BorderSide(color: Color(0xFFE5A9B8)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Kutusuz, renksiz, doğrudan ampul ikonlu çekim ipucu
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb_outline_rounded,
                  size: 20, color: Color(0xFF5A4273)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Daha doğru sonuç için: Mantarın şapkasını ve sapını net şekilde '
                  'kadraja alın. Çok uzaktan veya karanlık ortamda çekim yapmayın.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF311E40),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
        if (_busy)
          const Center(
            child: CircularProgressIndicator(color: pastelOrchidAccent),
          ),
        if (_error != null)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFDE8EC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFC94A6A)),
            ),
            child: Text(
              _error!,
              style: const TextStyle(
                color: Color(0xFF8F243E),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        if (_results != null) ..._resultWidgets(_results!.first),
        if (_results == null) ...[
          const SizedBox(height: 14),
          _buildSafetyWarningCard(),
        ],
        const SizedBox(height: 12),
      ],
    );
  }
}