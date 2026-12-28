import 'package:flutter/material.dart';
import '../data/mushroom_data.dart';

class HomeScreen extends StatelessWidget {
  final TabController tabController;
  final ValueChanged<int> onSelectGenus;

  const HomeScreen({
    super.key,
    required this.tabController,
    required this.onSelectGenus,
  });

  @override
  Widget build(BuildContext context) {
    const dustyPink = Color(0xFFE5A9B8);
    const darkText = Color(0xFF23272E);
    const secondaryDarkText = Color(0xFF454B57);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 1. ÜST KARŞILAMA KARTI (Lila/Mavi-Pembe Mantar Çizimi Arka Planlı)
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9C89B8).withOpacity(0.22),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/icons/hero_mushroom.jpeg',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF3A2E4D).withOpacity(0.72),
                          const Color(0xFF53436B).withOpacity(0.56),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Doğadaki 9 Mantar Türünü\nSaniyeler İçinde Tanıyın',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Fotoğraf çekin veya galeriden yükleyin; kapsamdaki 9 mantar cinsi arasından en olası sonuçları ve ayırt edici özellikleri inceleyin.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.96),
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => tabController.animateTo(1),
                          icon: const Icon(Icons.camera_alt_rounded,
                              color: Color(0xFF4A3B63)),
                          label: const Text(
                            'Hemen Taramaya Başla',
                            style: TextStyle(
                              color: Color(0xFF4A3B63),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // 2. BELİRGİN GÜVENLİK UYARISI KARTI
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3CD),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFD99B26),
              width: 1.6,
            ),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.warning_amber_rounded,
                  color: Color(0xFF8A5A00), size: 24),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Önemli Güvenlik Uyarısı',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5C3C00),
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Bu uygulama yalnızca cins düzeyinde tahmin yapar. Yenilebilirlik veya zehirlilik kararı için tek başına kesinlikle kullanılamaz.',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF422B00),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // 3. ÜÇLÜ PASTEL ÖZELLİK ROZETLERİ
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.category_outlined,
                value: '9 Cins',
                label: 'Sınıflandırma',
                bgColor: const Color(0xFFDCEAF2),
                iconColor: const Color(0xFF2D536B),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildStatCard(
                icon: Icons.bolt_rounded,
                value: 'Çevrimdışı',
                label: 'Hızlı Analiz',
                bgColor: const Color(0xFFF7ECC2),
                iconColor: const Color(0xFF634D0B),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildStatCard(
                icon: Icons.collections_outlined,
                value: '36 Örnek',
                label: 'Referans Görsel',
                bgColor: const Color(0xFFF2D4DC),
                iconColor: const Color(0xFF753244),
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        // 4. NELER YAPABİLİRSİNİZ? (Çizimli & Renkli Kartlar)
        const Text(
          'Neler Yapabilirsiniz?',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: darkText,
          ),
        ),
        const SizedBox(height: 10),

        _buildActionCard(
          imagePath: 'assets/icons/icon_scan.jpeg',
          title: 'Mantar Tanıma',
          subtitle: 'Kamerayla çekin veya galeriden seçip olasılıkları görün.',
          cardBgColor: const Color(0xFFC3D7E0),
          textColor: const Color(0xFF1D323D),
          onTap: () => tabController.animateTo(1),
        ),

        _buildActionCard(
          imagePath: 'assets/icons/icon_guide.jpeg',
          title: 'Mantar Rehberi',
          subtitle:
              '9 mantar cinsinin açıklamalarını ve örnek fotoğraflarını inceleyin.',
          cardBgColor: const Color(0xFFEBC6CE),
          textColor: const Color(0xFF3D1E26),
          onTap: () => tabController.animateTo(2),
        ),

        _buildActionCard(
          imagePath: 'assets/icons/icon_tips.jpeg',
          title: 'Çekim Kılavuzu',
          subtitle: 'Daha yüksek doğruluk için doğru çekim açılarını öğrenin.',
          cardBgColor: const Color(0xFFF5EBC2),
          textColor: const Color(0xFF3D330E),
          onTap: () => tabController.animateTo(3),
        ),

        const SizedBox(height: 16),

        // 5. CİNS ÖNİZLEME ŞERİDİ (Tıklanan cinse doğrudan Rehber'de gider)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Kapsamdaki Cinsler',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            TextButton(
              onPressed: () => tabController.animateTo(2),
              child: const Text(
                'Tümünü Gör',
                style: TextStyle(
                  color: Color(0xFF39678F),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 94,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: mushroomVarieties.length,
            itemBuilder: (context, index) {
              final item = mushroomVarieties[index];
              return GestureDetector(
                onTap: () => onSelectGenus(index),
                child: Container(
                  width: 78,
                  margin: const EdgeInsets.only(right: 10),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: dustyPink,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            item.coverImage,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 56,
                              height: 56,
                              color: const Color(0xFFFCEEF2),
                              child: const Icon(Icons.image_outlined,
                                  color: Color(0xFFC9738A)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: darkText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // 6. HAKKINDA VE VERİ KAYNAĞI KARTI
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.75),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF9C7BB8).withOpacity(0.3)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.menu_book_outlined,
                  color: Color(0xFF5A4273), size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hakkında ve Veri Kaynağı',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Model eğitim verisi: Kaggle Mushrooms Classification Dataset.\nRehber ve kılavuz görselleri: iNaturalist (inaturalist.org) kullanıcı gözlemlerinden alınmıştır.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: secondaryDarkText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color bgColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13.5,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: iconColor.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required String imagePath,
    required String title,
    required String subtitle,
    required Color cardBgColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: cardBgColor.withOpacity(0.45),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  imagePath,
                  width: 58,
                  height: 58,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: textColor.withOpacity(0.9),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: textColor.withOpacity(0.8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}