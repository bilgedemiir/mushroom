import 'package:flutter/material.dart';

class PhotoTipsScreen extends StatelessWidget {
  const PhotoTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Doğru Fotoğraf Çekim Kılavuzu 📸',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF23272E),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Modelin mantar cinsini en yüksek doğrulukla tahmin edebilmesi için çekim yaparken şu kurallara dikkat edin:',
          style: TextStyle(
            fontSize: 13.5,
            color: Color(0xFF3D424D),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 18),

        const Text(
          'Çekim Kuralları',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF23272E),
          ),
        ),
        const SizedBox(height: 10),

        _buildRuleCard(
          icon: Icons.crop_free_rounded,
          title: '1. Şapka ve Sapı Birlikte Kadraja Alın',
          description:
              'Sadece mantarın tepesinden çekilen fotoğraflar şapka altı yapısını ve sap özelliklerini gizler. Hafif yan/çapraz açıdan çekim yapın.',
          iconColor: const Color(0xFF4A7CA5),
          iconBg: const Color(0xFFEAF3FB),
        ),
        _buildRuleCard(
          icon: Icons.wb_sunny_outlined,
          title: '2. Doğal ve Yeterli Işık Kullanın',
          description:
              'Karanlık orman tabanında veya aşırı gölgede renkler bozulur. Gerekirse telefonun flaşını açın veya mantarı daha aydınlık bir açıdan çekin.',
          iconColor: const Color(0xFF9C7B16),
          iconBg: const Color(0xFFFFF8DF),
        ),
        _buildRuleCard(
          icon: Icons.filter_center_focus_rounded,
          title: '3. Tek Bir Mantara Odaklanın',
          description:
              'Karede birden fazla farklı cinste mantar veya çok fazla yaprak/ot karmaşası olması modelin kafasını karıştırır. Hedef mantarı ekranın ortasına yerleştirin.',
          iconColor: const Color(0xFFB55D74),
          iconBg: const Color(0xFFFCEEF2),
        ),
        _buildRuleCard(
          icon: Icons.zoom_in_rounded,
          title: '4. İdeal Mesafeyi Koruyun',
          description:
              'Mantarın tamamı kadrajın yaklaşık %60-%70\'ini kaplamalıdır. Çok uzaktan çekilen küçük mantarlar detay kaybına yol açar.',
          iconColor: const Color(0xFF764E94),
          iconBg: const Color(0xFFF6EFFB),
        ),

        const SizedBox(height: 14),

        const Text(
          'Örnek Çekim Karşılaştırması',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF23272E),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildPhotoComparisonCard(
                isGood: true,
                label: 'Doğru Çekim',
                detail: 'Şapka ve sap net, tek mantar, iyi ışık',
                imagePath: 'assets/mushrooms/good_example.jpg',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildPhotoComparisonCard(
                isGood: false,
                label: 'Hatalı Çekim',
                detail: 'Çok karanlık, bulanık veya çok uzak',
                imagePath: 'assets/mushrooms/bad_example.jpg',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Görseller: iNaturalist (inaturalist.org) kullanıcı gözlemlerinden alınmıştır.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF3D424D),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildPhotoComparisonCard({
    required bool isGood,
    required String label,
    required String detail,
    required String imagePath,
  }) {
    final badgeColor = isGood ? const Color(0xFF39678F) : const Color(0xFFA8425B);
    const pastelOrchidCardBg = Color(0xFFEADDF3);
    const orchidTextDark = Color(0xFF311E40);

    return Container(
      decoration: BoxDecoration(
        color: pastelOrchidCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: badgeColor.withOpacity(0.6), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9C7BB8).withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFDFCCED),
                      child: const Center(
                        child: Icon(Icons.image_outlined, size: 36),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: pastelOrchidCardBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isGood ? Icons.check_circle : Icons.cancel,
                        color: badgeColor,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: badgeColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.3,
                    color: orchidTextDark.withOpacity(0.95),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleCard({
    required IconData icon,
    required String title,
    required String description,
    required Color iconColor,
    required Color iconBg,
  }) {
    const pastelOrchidCardBg = Color(0xFFEADDF3);
    const pastelOrchidAccent = Color(0xFF9C7BB8);
    const orchidTextDark = Color(0xFF311E40);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: pastelOrchidCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: pastelOrchidAccent.withOpacity(0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: pastelOrchidAccent.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: orchidTextDark,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: orchidTextDark.withOpacity(0.95),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}