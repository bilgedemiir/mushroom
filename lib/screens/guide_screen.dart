import 'package:flutter/material.dart';
import '../data/mushroom_data.dart';
import '../models/mushroom_info.dart';

class GuideScreen extends StatefulWidget {
  final int initialIndex;
  final int jumpTrigger;

  const GuideScreen({
    super.key,
    this.initialIndex = 0,
    this.jumpTrigger = 0,
  });

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final ScrollController _scrollController = ScrollController();
  late final List<GlobalKey> _itemKeys;
  late int _selectedIndex;
  bool _isMenuExpanded = false;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _itemKeys = List.generate(mushroomVarieties.length, (_) => GlobalKey());

    if (_selectedIndex > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToVariety(_selectedIndex);
      });
    }
  }

  @override
  void didUpdateWidget(covariant GuideScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.jumpTrigger != oldWidget.jumpTrigger) {
      Future.delayed(const Duration(milliseconds: 220), () {
        if (mounted) {
          _scrollToVariety(widget.initialIndex);
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToVariety(int index) {
    setState(() {
      _selectedIndex = index;
      _isMenuExpanded = false;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _itemKeys[index].currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 380),
          curve: Curves.easeInOut,
          alignment: 0.02,
        );
      }
    });
  }

  void _openGallery(BuildContext context, MushroomVariety item) {
    final images =
        item.extraImages.isNotEmpty ? item.extraImages : [item.coverImage];
    int currentPage = 0;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          backgroundColor: const Color(0xFFF9F5FC),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.name} Örnekleri',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B264D),
                        ),
                      ),
                    ),
                    Text(
                      '${currentPage + 1} / ${images.length}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF664682),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(Icons.close_rounded),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 270,
                  child: PageView.builder(
                    itemCount: images.length,
                    onPageChanged: (p) => setDialogState(() => currentPage = p),
                    itemBuilder: (_, idx) => ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        images[idx],
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFEADDF3),
                          child: const Center(
                            child: Icon(Icons.image_outlined, size: 42),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Diğer fotoğrafları görmek için sağa veya sola kaydırın',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF3D424D)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMushroomCard(int index) {
    const pastelOrchidCardBg = Color(0xFFEADDF3);
    const pastelOrchidAccent = Color(0xFF9C7BB8);
    const orchidTextDark = Color(0xFF311E40);
    const orchidSubtitle = Color(0xFF643E80);

    final item = mushroomVarieties[index];
    final totalPhotos =
        item.extraImages.isNotEmpty ? item.extraImages.length : 1;

    return Container(
      key: _itemKeys[index],
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: pastelOrchidCardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: pastelOrchidAccent.withOpacity(0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: pastelOrchidAccent.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () => _openGallery(context, item),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(19),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      item.coverImage,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFDFCCED),
                        child: const Center(
                          child: Icon(Icons.image_outlined, size: 40),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.62),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.collections_outlined,
                              color: Colors.white,
                              size: 14,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '$totalPhotos örnek',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: orchidTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: orchidSubtitle,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.description,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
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

  @override
  Widget build(BuildContext context) {
    const pastelOrchidCardBg = Color(0xFFEADDF3);
    const pastelOrchidAccent = Color(0xFF9C7BB8);
    const orchidTextDark = Color(0xFF311E40);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  '9 mantar cinsi hakkında kısa bilgileri bu sayfada görebilirsiniz ⭐',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: orchidTextDark,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: pastelOrchidCardBg,
                    width: 2.2,
                  ),
                ),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () =>
                          setState(() => _isMenuExpanded = !_isMenuExpanded),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 11),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.grid_view_rounded,
                              size: 20,
                              color: pastelOrchidAccent,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _isMenuExpanded
                                    ? 'Gitmek istediğiniz cinsi seçin'
                                    : 'Cins seçin: ${mushroomVarieties[_selectedIndex].name}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: orchidTextDark,
                                ),
                              ),
                            ),
                            Icon(
                              _isMenuExpanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: pastelOrchidAccent,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_isMenuExpanded)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(mushroomVarieties.length,
                              (index) {
                            final item = mushroomVarieties[index];
                            final isSelected = _selectedIndex == index;
                            return ChoiceChip(
                              label: Text(item.name),
                              selected: isSelected,
                              onSelected: (_) => _scrollToVariety(index),
                              selectedColor: pastelOrchidAccent,
                              backgroundColor: pastelOrchidCardBg,
                              labelStyle: TextStyle(
                                color:
                                    isSelected ? Colors.white : orchidTextDark,
                                fontWeight: FontWeight.w600,
                                fontSize: 12.5,
                              ),
                              side: BorderSide(
                                color: pastelOrchidAccent.withOpacity(0.35),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            );
                          }),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
            child: Column(
              children: [
                for (int i = 0; i < mushroomVarieties.length; i++)
                  _buildMushroomCard(i),
                const Padding(
                  padding: EdgeInsets.only(top: 4, bottom: 8),
                  child: Text(
                    'Görseller: iNaturalist (inaturalist.org) kullanıcı gözlemlerinden alınmıştır.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF3D424D),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}