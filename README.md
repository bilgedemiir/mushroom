# Derin Öğrenme Tabanlı Mantar Cinsi Sınıflandırma ve Mobil Tanıma Uygulaması

Görüntü İşleme dersi dönem projesi. Fotoğraftan 9 mantar cinsini (Agaricus, Amanita, Boletus, Cortinarius, Entoloma, Hygrocybe, Lactarius, Russula, Suillus) tanıyan bir model eğitildi ve internet bağlantısı olmadan çalışan bir Flutter (Android) uygulamasına entegre edildi.

> **Uyarı:** Uygulama yalnızca cins düzeyinde tahmin yapar. Yenilebilirlik kararı için kullanılmamalıdır.

## Veri
- Kaynak: [Mushrooms classification – Common genus's images](https://www.kaggle.com/datasets/maysee/mushrooms-classification-common-genuss-images) (Kaggle, maysee; lisans: "Data files © Original Authors"). Veri bu depoya dahil değildir.
- 13.428 görüntü; MD5 ve pHash ile kopyalar temizlendikten sonra 6.636 görüntü.
- Bölme: %70 eğitim / %15 doğrulama / %15 test (stratified, seed 42).

## Yöntem
- **Temel model:** HOG + HSV histogramı + RBF-SVM.
- **Ana model:** MobileNetV2 (ImageNet ön eğitimli), iki aşamalı transfer öğrenme (üst katman, ardından ince ayar), veri artırma, dropout, erken durdurma.
- **Dışa aktarma:** TensorFlow Lite (float16, ≈4,5 MB), giriş 224×224×3 (0–255).
- **Açıklanabilirlik:** Grad-CAM.

## Sonuçlar (test kümesi)
| Model | Accuracy | Makro F1 | Makro ROC-AUC |
| --- | --- | --- | --- |
| HOG+HSV+SVM (temel) | ≈ 0,43 | ≈ 0,34 | ≈ 0,77 |
| MobileNetV2 | ≈ 0,86 | ≈ 0,85 | ≈ 0,99 |

Ayrıntılı metrikler, grafikler ve hata analizi `docs/` klasöründeki raporda ve defterde bulunur.

## Mobil uygulama
- Flutter, `flutter_litert` ile cihaz üzerinde TFLite çıkarımı.
- Kamera/galeriden fotoğraf seçimi (`image_picker`), en olası 3 tahmin ve güven düzeyine göre mesaj.
- Çevrimdışı çalışır.

### Çalıştırma

flutter pub get
flutter run --release

## Klasör yapısı
- `lib/`: uygulama kodu
- `assets/`: `mantar_model.tflite`, `labels.txt`
- `docs/`: rapor ve Colab defteri (`mushroom_model.ipynb`)

## Sınırlılıklar
- Benzer cinslerde (ör. Lactarius–Russula–Cortinarius) karışma olur.
- Eğitim verisi Kuzey Avrupa kaynaklı, internetten toplanmış fotoğraflardır; farklı bölge ve ışık koşullarında başarı düşebilir.
- Yalnızca 9 cins vardır, "bilinmeyen" sınıfı yoktur.

## Kaynaklar
Sandler vd. (2018) MobileNetV2, CVPR; Selvaraju vd. (2017) Grad-CAM, ICCV; Dalal ve Triggs (2005) HOG, CVPR. Tam liste raporda.

## Yazar
Bilge Demir, Giresun Üniversitesi, Bilgisayar Mühendisliği