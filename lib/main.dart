import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'data/mounir_data.dart';

void main() {
  runApp(const ManayraApp());
}

const List<double> _grayscaleMatrix = <double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0, 0, 0, 1, 0,
];

class ManayraApp extends StatefulWidget {
  const ManayraApp({super.key});

  @override
  State<ManayraApp> createState() => _ManayraAppState();
}

class _ManayraAppState extends State<ManayraApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isArabic = true;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _themeMode == ThemeMode.dark;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: _isArabic ? 'منايره' : 'Manayra',
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD97706),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD97706),
          brightness: Brightness.dark,
        ),
      ),
      builder: (BuildContext context, Widget? child) {
        return Directionality(
          textDirection: _isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: ManayraHomePage(
        isArabic: _isArabic,
        isDarkMode: isDark,
        onToggleLanguage: _toggleLanguage,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class _SongWithAlbum {
  const _SongWithAlbum({required this.song, required this.album});

  final MounirSong song;
  final MounirAlbum album;
}

class ManayraHomePage extends StatefulWidget {
  const ManayraHomePage({
    super.key,
    required this.isArabic,
    required this.isDarkMode,
    required this.onToggleLanguage,
    required this.onToggleTheme,
  });

  final bool isArabic;
  final bool isDarkMode;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;

  @override
  State<ManayraHomePage> createState() => _ManayraHomePageState();
}

class _ManayraHomePageState extends State<ManayraHomePage> {
  int _selectedTab = 0;
  final Set<String> _favoriteSongIds = <String>{
    'shababeek_1',
    'shababeek_2',
    'masaken_2',
    'taam_1',
  };

  void _toggleFavorite(String songId) {
    setState(() {
      if (_favoriteSongIds.contains(songId)) {
        _favoriteSongIds.remove(songId);
      } else {
        _favoriteSongIds.add(songId);
      }
    });
  }

  void _showAboutSheet(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return Directionality(
          textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      ClipOval(
                        child: Image.asset(
                          'assets/images/app_icon.png',
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              ar
                                  ? 'منايره — محمد منير'
                                  : 'Manayra — Mohamed Mounir',
                              style: Theme.of(sheetContext)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              ar
                                  ? 'الكينج (1954 – 2026)'
                                  : 'The King (1954 – 2026)',
                              style: Theme.of(sheetContext)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    ar
                        ? 'تطبيق تكريمي بسيط يجمع صور الفنان الراحل محمد منير ودليلًا موثقًا لأشهر ألبوماته وأغانيه بالعربية والإنجليزية، مع دعم الوضع الداكن والفاتح.'
                        : 'A simple tribute app featuring photos of the late Egyptian icon Mohamed Mounir ("The King") and a curated bilingual guide to his albums and songs, with Dark & Light themes.',
                    style: Theme.of(sheetContext).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ar
                        ? 'ملاحظة: التطبيق لا يتضمن ملفات صوتية محفوظة احترامًا لحقوق الملكية، ويمكنك نسخ اسم أي أغنية والألبوم للبحث عنها في منصتك المفضلة.'
                        : 'Note: Audio files are not bundled in respect of copyrights. Tap any song to view its album details and copy its title for easy lookup on your favorite streaming platform.',
                    style: Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text(
                    ar
                        ? 'مصادر الصور: ويكيميديا كومنز (Euku • Alaa Helaly • IssamBarhoumi)'
                        : 'Photo credits: Wikimedia Commons (Euku • Alaa Helaly • IssamBarhoumi)',
                    style: Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showSongSheet(BuildContext context, MounirSong song, MounirAlbum album) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool isFav = _favoriteSongIds.contains(song.id);
    final String? note = song.note(ar);
    final String copyText = ar
        ? 'محمد منير - ${song.titleAr} (${album.titleAr})'
        : 'Mohamed Mounir - ${song.titleEn} (${album.titleEn})';

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return Directionality(
          textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              song.title(ar),
                              style: Theme.of(sheetContext)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              ar ? 'محمد منير' : 'Mohamed Mounir',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _InfoRow(
                    icon: Icons.album_outlined,
                    label: ar ? 'الألبوم' : 'Album',
                    value: album.title(ar),
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    label: ar ? 'السنة' : 'Year',
                    value: album.year,
                  ),
                  if (note != null) ...<Widget>[
                    const SizedBox(height: 8),
                    _InfoRow(
                      icon: Icons.info_outline,
                      label: ar ? 'تفاصيل' : 'Note',
                      value: note,
                    ),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: copyText));
                            Navigator.of(sheetContext).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  ar
                                      ? 'تم نسخ: $copyText'
                                      : 'Copied: $copyText',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.copy_rounded),
                          label: Text(ar ? 'نسخ اسم الأغنية' : 'Copy Song Name'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filledTonal(
                        tooltip: ar
                            ? (isFav ? 'إزالة من المفضلة' : 'إضافة للمفضلة')
                            : (isFav ? 'Remove favorite' : 'Add to favorites'),
                        onPressed: () {
                          _toggleFavorite(song.id);
                          Navigator.of(sheetContext).pop();
                        },
                        icon: Icon(
                          isFav
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: isFav ? colors.error : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: <Widget>[
            ClipOval(
              child: Image.asset(
                'assets/images/app_icon.png',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    ar ? 'منايره' : 'Manayra',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    ar ? 'محمد منير • الكينج' : 'Mohamed Mounir • The King',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: widget.onToggleLanguage,
            style: TextButton.styleFrom(
              minimumSize: const Size(48, 40),
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Text(
              ar ? 'EN' : 'عربي',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: ar
                ? (widget.isDarkMode ? 'الوضع الفاتح' : 'الوضع الداكن')
                : (widget.isDarkMode ? 'Light mode' : 'Dark mode'),
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          IconButton(
            tooltip: ar ? 'عن التطبيق' : 'About',
            onPressed: () => _showAboutSheet(context),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedTab,
          children: <Widget>[
            _PhotosTab(isArabic: ar),
            _AlbumsTab(
              isArabic: ar,
              favoriteSongIds: _favoriteSongIds,
              onToggleFavorite: _toggleFavorite,
              onSelectSong: (MounirSong song, MounirAlbum album) =>
                  _showSongSheet(context, song, album),
            ),
            _FavoritesTab(
              isArabic: ar,
              favoriteSongIds: _favoriteSongIds,
              onToggleFavorite: _toggleFavorite,
              onSelectSong: (MounirSong song, MounirAlbum album) =>
                  _showSongSheet(context, song, album),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (int idx) {
          setState(() {
            _selectedTab = idx;
          });
        },
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: const Icon(Icons.photo_library_outlined),
            selectedIcon: const Icon(Icons.photo_library_rounded),
            label: ar ? 'الصور' : 'Photos',
          ),
          NavigationDestination(
            icon: const Icon(Icons.library_music_outlined),
            selectedIcon: const Icon(Icons.library_music_rounded),
            label: ar ? 'الأغاني' : 'Songs',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _favoriteSongIds.isNotEmpty,
              label: Text('${_favoriteSongIds.length}'),
              child: const Icon(Icons.favorite_outline_rounded),
            ),
            selectedIcon: Badge(
              isLabelVisible: _favoriteSongIds.isNotEmpty,
              label: Text('${_favoriteSongIds.length}'),
              child: const Icon(Icons.favorite_rounded),
            ),
            label: ar ? 'المفضلة' : 'Favorites',
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Icon(icon, size: 18, color: colors.primary),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: colors.onSurfaceVariant,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _PhotosTab extends StatefulWidget {
  const _PhotosTab({required this.isArabic});

  final bool isArabic;

  @override
  State<_PhotosTab> createState() => _PhotosTabState();
}

class _PhotosTabState extends State<_PhotosTab> {
  late final PageController _pageController;
  final List<TransformationController> _zoomControllers =
      List<TransformationController>.generate(
        kMounirPhotos.length,
        (_) => TransformationController(),
      );

  int _currentIndex = 0;
  bool _isGrayscale = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (final TransformationController c in _zoomControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _goToPage(int index) {
    final int target = index.clamp(0, kMounirPhotos.length - 1);
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _toggleDoubleTapZoom(int index) {
    final TransformationController controller = _zoomControllers[index];
    if (controller.value != Matrix4.identity()) {
      controller.value = Matrix4.identity();
    } else {
      controller.value = Matrix4.diagonal3Values(2.0, 2.0, 1.0);
    }
  }

  Widget _buildImage(MounirPhoto photo, bool ar) {
    final Widget image = Image.asset(
      photo.assetPath,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      semanticLabel: photo.title(ar),
    );
    if (!_isGrayscale) {
      return image;
    }
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(_grayscaleMatrix),
      child: image,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final MounirPhoto currentPhoto = kMounirPhotos[_currentIndex];

    return Column(
      children: <Widget>[
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: colors.outlineVariant.withValues(alpha: 0.6),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  PageView.builder(
                    controller: _pageController,
                    itemCount: kMounirPhotos.length,
                    onPageChanged: (int idx) {
                      setState(() {
                        _currentIndex = idx;
                      });
                    },
                    itemBuilder: (BuildContext context, int idx) {
                      return GestureDetector(
                        onDoubleTap: () => _toggleDoubleTapZoom(idx),
                        child: InteractiveViewer(
                          transformationController: _zoomControllers[idx],
                          minScale: 1.0,
                          maxScale: 4.0,
                          child: Center(
                            child: _buildImage(kMounirPhotos[idx], ar),
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 12,
                    left: ar ? 12 : null,
                    right: ar ? null : 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surface.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: colors.outlineVariant.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        '${_currentIndex + 1} / ${kMounirPhotos.length}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: ar ? 8 : null,
                    left: ar ? null : 8,
                    child: IconButton.filledTonal(
                      tooltip: ar
                          ? (_isGrayscale ? 'إرجاع الألوان' : 'أبيض وأسود')
                          : (_isGrayscale ? 'Color' : 'Black & white'),
                      onPressed: () {
                        setState(() {
                          _isGrayscale = !_isGrayscale;
                        });
                      },
                      icon: Icon(
                        _isGrayscale
                            ? Icons.filter_b_and_w_rounded
                            : Icons.palette_outlined,
                        color: _isGrayscale ? colors.primary : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
          child: Column(
            children: <Widget>[
              Text(
                currentPhoto.title(ar),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                ar
                    ? 'اسحب للتبديل بين الصور • اضغط مرتين للتكبير'
                    : 'Swipe to browse • Double-tap to zoom',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              IconButton.filledTonal(
                tooltip: ar ? 'الصورة السابقة' : 'Previous photo',
                onPressed: _currentIndex > 0
                    ? () => _goToPage(_currentIndex - 1)
                    : null,
                icon: Icon(ar ? Icons.chevron_right : Icons.chevron_left),
              ),
              const SizedBox(width: 12),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List<Widget>.generate(kMounirPhotos.length, (int idx) {
                  final bool selected = idx == _currentIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: GestureDetector(
                      onTap: () => _goToPage(idx),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: selected ? 60 : 50,
                        height: selected ? 60 : 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? colors.primary
                                : colors.outlineVariant,
                            width: selected ? 2.5 : 1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Opacity(
                          opacity: selected ? 1.0 : 0.6,
                          child: Image.asset(
                            kMounirPhotos[idx].assetPath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(width: 12),
              IconButton.filledTonal(
                tooltip: ar ? 'الصورة التالية' : 'Next photo',
                onPressed: _currentIndex < kMounirPhotos.length - 1
                    ? () => _goToPage(_currentIndex + 1)
                    : null,
                icon: Icon(ar ? Icons.chevron_left : Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AlbumsTab extends StatefulWidget {
  const _AlbumsTab({
    required this.isArabic,
    required this.favoriteSongIds,
    required this.onToggleFavorite,
    required this.onSelectSong,
  });

  final bool isArabic;
  final Set<String> favoriteSongIds;
  final ValueChanged<String> onToggleFavorite;
  final void Function(MounirSong song, MounirAlbum album) onSelectSong;

  @override
  State<_AlbumsTab> createState() => _AlbumsTabState();
}

class _AlbumsTabState extends State<_AlbumsTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MounirAlbum> _filterAlbums() {
    final String q = _query.trim().toLowerCase();
    if (q.isEmpty) {
      return kMounirAlbums;
    }
    final List<MounirAlbum> result = <MounirAlbum>[];
    for (final MounirAlbum album in kMounirAlbums) {
      final bool albumMatches =
          album.titleAr.toLowerCase().contains(q) ||
          album.titleEn.toLowerCase().contains(q) ||
          album.year.toLowerCase().contains(q);
      if (albumMatches) {
        result.add(album);
        continue;
      }
      final List<MounirSong> matchingSongs = album.songs.where((MounirSong s) {
        return s.titleAr.toLowerCase().contains(q) ||
            s.titleEn.toLowerCase().contains(q);
      }).toList();
      if (matchingSongs.isNotEmpty) {
        result.add(
          MounirAlbum(
            id: album.id,
            titleAr: album.titleAr,
            titleEn: album.titleEn,
            year: album.year,
            songs: matchingSongs,
            isCollection: album.isCollection,
          ),
        );
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final List<MounirAlbum> albums = _filterAlbums();

    return Column(
      children: <Widget>[
        // Stats summary + search
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: <Widget>[
              TextField(
                controller: _searchController,
                onChanged: (String val) {
                  setState(() {
                    _query = val;
                  });
                },
                decoration: InputDecoration(
                  hintText: ar
                      ? 'ابحث باسم أغنية أو ألبوم أو سنة...'
                      : 'Search song, album, or year...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: ar ? 'مسح البحث' : 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _query = '';
                            });
                          },
                          icon: const Icon(Icons.clear_rounded),
                        )
                      : null,
                  filled: true,
                  fillColor: colors.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    ar
                        ? '${kMounirAlbums.length} ألبوم ومجموعة • $totalSongsCount أغنية'
                        : '${kMounirAlbums.length} albums & collections • $totalSongsCount songs',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    ar ? 'اضغط لعرض الأغاني' : 'Tap to expand',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: albums.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.search_off_rounded,
                        size: 48,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ar ? 'لا توجد نتائج مطابقة' : 'No matching results',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: albums.length,
                  itemBuilder: (BuildContext context, int index) {
                    final MounirAlbum album = albums[index];
                    final bool autoExpand =
                        _query.trim().isNotEmpty || index == 1;
                    return Card(
                      key: ValueKey<String>('${album.id}_${_query.trim()}'),
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      color: colors.surfaceContainerLow,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: colors.outlineVariant.withValues(alpha: 0.5),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: ExpansionTile(
                        initiallyExpanded: autoExpand,
                        shape: const Border(),
                        collapsedShape: const Border(),
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: album.isCollection
                                ? colors.secondaryContainer
                                : colors.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            album.isCollection
                                ? Icons.movie_outlined
                                : Icons.album_rounded,
                            color: album.isCollection
                                ? colors.onSecondaryContainer
                                : colors.onPrimaryContainer,
                          ),
                        ),
                        title: Text(
                          album.title(ar),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          ar
                              ? '${album.year} • ${album.songs.length} ${album.songs.length == 1 ? 'أغنية' : 'أغاني'}'
                              : '${album.year} • ${album.songs.length} ${album.songs.length == 1 ? 'song' : 'songs'}',
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        children: List<Widget>.generate(album.songs.length, (
                          int songIdx,
                        ) {
                          final MounirSong song = album.songs[songIdx];
                          final bool isFav = widget.favoriteSongIds.contains(
                            song.id,
                          );
                          final String? note = song.note(ar);
                          return ListTile(
                            onTap: () => widget.onSelectSong(song, album),
                            dense: true,
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: colors.surfaceContainerHighest,
                              child: Text(
                                '${songIdx + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            title: Text(
                              song.title(ar),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: note != null
                                ? Text(
                                    note,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: colors.onSurfaceVariant,
                                    ),
                                  )
                                : null,
                            trailing: IconButton(
                              tooltip: ar
                                  ? (isFav
                                      ? 'إزالة من المفضلة'
                                      : 'إضافة للمفضلة')
                                  : (isFav
                                      ? 'Remove favorite'
                                      : 'Add to favorites'),
                              onPressed: () => widget.onToggleFavorite(song.id),
                              icon: Icon(
                                isFav
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: isFav
                                    ? colors.error
                                    : colors.onSurfaceVariant,
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _FavoritesTab extends StatelessWidget {
  const _FavoritesTab({
    required this.isArabic,
    required this.favoriteSongIds,
    required this.onToggleFavorite,
    required this.onSelectSong,
  });

  final bool isArabic;
  final Set<String> favoriteSongIds;
  final ValueChanged<String> onToggleFavorite;
  final void Function(MounirSong song, MounirAlbum album) onSelectSong;

  @override
  Widget build(BuildContext context) {
    final bool ar = isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final List<_SongWithAlbum> favorites = <_SongWithAlbum>[];
    for (final MounirAlbum album in kMounirAlbums) {
      for (final MounirSong song in album.songs) {
        if (favoriteSongIds.contains(song.id)) {
          favorites.add(_SongWithAlbum(song: song, album: album));
        }
      }
    }

    if (favorites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                Icons.favorite_outline_rounded,
                size: 56,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(
                ar ? 'قائمة المفضلة فارغة' : 'No favorites yet',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                ar
                    ? 'اضغط على أيقونة القلب بجانب أي أغنية في تبويب الأغاني لإضافتها هنا.'
                    : 'Tap the heart icon next to any song in the Songs tab to save it here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      itemCount: favorites.length,
      itemBuilder: (BuildContext context, int index) {
        final _SongWithAlbum item = favorites[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          elevation: 0,
          color: colors.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: colors.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: ListTile(
            onTap: () => onSelectSong(item.song, item.album),
            leading: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.music_note_rounded,
                color: colors.onPrimaryContainer,
              ),
            ),
            title: Text(
              item.song.title(ar),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${item.album.title(ar)} • ${item.album.year}',
              style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
            ),
            trailing: IconButton(
              tooltip: ar ? 'إزالة من المفضلة' : 'Remove favorite',
              onPressed: () => onToggleFavorite(item.song.id),
              icon: Icon(Icons.favorite_rounded, color: colors.error),
            ),
          ),
        );
      },
    );
  }
}
