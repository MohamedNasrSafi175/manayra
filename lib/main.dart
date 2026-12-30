import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/mounir_data.dart';
import 'theme/app_theme.dart';
import 'widgets/clip_player_page.dart';

void main() {
  runApp(const ManayraApp());
}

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
      title: _isArabic ? 'ويري' : 'Weiri',
      themeMode: _themeMode,
      themeAnimationDuration: const Duration(milliseconds: 280),
      themeAnimationCurve: Curves.easeOutCubic,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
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

class _BrandBadge extends StatelessWidget {
  const _BrandBadge({this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: palette.brandGradient,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.brandShadow,
            blurRadius: size * 0.28,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: Icon(
        Icons.music_note_rounded,
        size: size * 0.54,
        color: const Color(0xFFFFFBF2),
      ),
    );
  }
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
    'single_2',
    'taam_1',
  };

  ClipEntry? _activeClip;
  List<ClipEntry> _activeQueue = kMounirClips;

  void _toggleFavorite(String songId) {
    setState(() {
      if (_favoriteSongIds.contains(songId)) {
        _favoriteSongIds.remove(songId);
      } else {
        _favoriteSongIds.add(songId);
      }
    });
  }

  void _openClipPlayer(List<ClipEntry> queue, int index) {
    if (queue.isEmpty) return;
    final int safeIndex = index.clamp(0, queue.length - 1);
    setState(() {
      _activeQueue = queue;
      _activeClip = queue[safeIndex];
    });
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => ClipPlayerPage(
          queue: queue,
          initialIndex: safeIndex,
          isArabic: widget.isArabic,
          favoriteSongIds: _favoriteSongIds,
          onToggleFavorite: _toggleFavorite,
          onClipChanged: (ClipEntry clip) {
            if (mounted) {
              setState(() => _activeClip = clip);
            }
          },
        ),
      ),
    );
  }

  void _playShuffle(List<ClipEntry> clips) {
    if (clips.isEmpty) return;
    final List<ClipEntry> shuffled = List<ClipEntry>.from(clips)
      ..shuffle(Random());
    _openClipPlayer(shuffled, 0);
  }

  Future<void> _openSongOnYouTube(MounirSong song) async {
    final Uri uri = Uri.parse(song.youtubeWatchUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _showSongSheet(
    BuildContext context,
    MounirSong song,
    MounirAlbum album,
  ) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool isFav = _favoriteSongIds.contains(song.id);
    final String? note = song.note(ar);
    final String year = song.yearOverride ?? album.year;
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
                  if (song.hasClip) ...<Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: ClipThumbnailImage(url: song.thumbnailUrl),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  Text(
                    song.title(ar),
                    style: Theme.of(sheetContext)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${album.title(ar)} • $year',
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  if (note != null) ...<Widget>[
                    const SizedBox(height: 6),
                    Text(
                      note,
                      style: TextStyle(
                        fontSize: 13,
                        color: colors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.of(sheetContext).pop();
                            if (song.hasClip) {
                              final List<ClipEntry> all = kMounirClips;
                              final int idx = all.indexWhere(
                                (ClipEntry c) => c.song.id == song.id,
                              );
                              _openClipPlayer(all, idx >= 0 ? idx : 0);
                            } else {
                              _openSongOnYouTube(song);
                            }
                          },
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: Text(
                            song.hasClip
                                ? (ar ? 'تشغيل الكليب' : 'Play Clip')
                                : (ar ? 'بحث على يوتيوب' : 'Play on YouTube'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        tooltip: ar ? 'نسخ الاسم' : 'Copy title',
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: copyText));
                          Navigator.of(sheetContext).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                ar ? 'تم نسخ: $copyText' : 'Copied: $copyText',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_rounded),
                      ),
                      const SizedBox(width: 4),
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
                          color: isFav ? context.palette.favoriteActive : null,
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
                      const _BrandBadge(size: 46),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              ar
                                  ? 'ويري — محمد منير'
                                  : 'Weiri — Mohamed Mounir',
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
                        ? 'تطبيق تفاعلي يضم أشهر كليبات محمد منير مع صورها الحقيقية ومشغّل مدمج عبر يوتيوب، إلى جانب دليل الألبومات وقصة حياته الكاملة ومحطاته الزمنية بالعربية والإنجليزية.'
                        : 'An interactive tribute app featuring Mohamed Mounir’s official clips with their real thumbnails and in-app YouTube playback, plus his albums, full life story, and milestones in Arabic and English.',
                    style: Theme.of(sheetContext).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ar
                        ? 'ملاحظة: يتم عرض صور الكليبات وتشغيل الفيديو مباشرة من القنوات الرسمية عبر يوتيوب احترامًا لحقوق الملكية، دون تضمين ملفات صوتية داخل التطبيق.'
                        : 'Note: Clip thumbnails and video playback stream directly from YouTube in respect of copyrights; no audio files are bundled inside the app.',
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

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final ClipEntry? active = _activeClip;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: <Widget>[
            const _BrandBadge(size: 34),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    ar ? 'ويري' : 'Weiri',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    ar ? 'الكينج • كليبات وحكاية عمر' : 'The King • Clips & Legacy',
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
        child: Column(
          children: <Widget>[
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: <Widget>[
                  _ClipsTab(
                    isArabic: ar,
                    favoriteSongIds: _favoriteSongIds,
                    activeSongId: active?.song.id,
                    onToggleFavorite: _toggleFavorite,
                    onPlayClip: _openClipPlayer,
                    onShuffleAll: _playShuffle,
                  ),
                  _AlbumsTab(
                    isArabic: ar,
                    favoriteSongIds: _favoriteSongIds,
                    onToggleFavorite: _toggleFavorite,
                    onSelectSong: (MounirSong song, MounirAlbum album) =>
                        _showSongSheet(context, song, album),
                    onPlayClipById: (String songId) {
                      final List<ClipEntry> all = kMounirClips;
                      final int idx = all.indexWhere(
                        (ClipEntry c) => c.song.id == songId,
                      );
                      if (idx >= 0) _openClipPlayer(all, idx);
                    },
                  ),
                  _BiographyTab(isArabic: ar),
                  _FavoritesTab(
                    isArabic: ar,
                    favoriteSongIds: _favoriteSongIds,
                    onToggleFavorite: _toggleFavorite,
                    onSelectSong: (MounirSong song, MounirAlbum album) =>
                        _showSongSheet(context, song, album),
                    onPlayQueue: _openClipPlayer,
                  ),
                ],
              ),
            ),
            if (active != null)
              _MiniPlayerBar(
                entry: active,
                isArabic: ar,
                onTap: () {
                  final int idx = _activeQueue.indexWhere(
                    (ClipEntry c) => c.song.id == active.song.id,
                  );
                  _openClipPlayer(_activeQueue, idx >= 0 ? idx : 0);
                },
                onClose: () => setState(() => _activeClip = null),
                onNext: () {
                  final int idx = _activeQueue.indexWhere(
                    (ClipEntry c) => c.song.id == active.song.id,
                  );
                  final int nextIdx =
                      idx >= 0 ? (idx + 1) % _activeQueue.length : 0;
                  _openClipPlayer(_activeQueue, nextIdx);
                },
              ),
          ],
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          border: Border(
            top: BorderSide(
              color: colors.outlineVariant.withValues(alpha: 0.75),
              width: 0.8,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedTab,
          onDestinationSelected: (int idx) {
            setState(() => _selectedTab = idx);
          },
          destinations: <NavigationDestination>[
            NavigationDestination(
              icon: const Icon(Icons.play_circle_outline_rounded),
              selectedIcon: const Icon(Icons.play_circle_rounded),
              label: ar ? 'الكليبات' : 'Clips',
            ),
            NavigationDestination(
              icon: const Icon(Icons.library_music_outlined),
              selectedIcon: const Icon(Icons.library_music_rounded),
              label: ar ? 'الألبومات' : 'Albums',
            ),
            NavigationDestination(
              icon: const Icon(Icons.auto_stories_outlined),
              selectedIcon: const Icon(Icons.auto_stories_rounded),
              label: ar ? 'السيرة' : 'Story',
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
      ),
    );
  }
}

class _MiniPlayerBar extends StatelessWidget {
  const _MiniPlayerBar({
    required this.entry,
    required this.isArabic,
    required this.onTap,
    required this.onNext,
    required this.onClose,
  });

  final ClipEntry entry;
  final bool isArabic;
  final VoidCallback onTap;
  final VoidCallback onNext;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final AppPalette palette = context.palette;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        boxShadow: palette.miniPlayerShadow,
        border: Border(
          top: BorderSide(
            color: colors.primary.withValues(alpha: 0.5),
            width: 1.2,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 58,
                  height: 36,
                  child: ClipThumbnailImage(
                    url: entry.song.thumbnailUrl,
                    compact: true,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      entry.song.title(isArabic),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      '${entry.album.title(isArabic)} • ${entry.displayYear}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: isArabic ? 'الكليب التالي' : 'Next clip',
                onPressed: onNext,
                icon: Icon(
                  isArabic
                      ? Icons.skip_previous_rounded
                      : Icons.skip_next_rounded,
                ),
              ),
              IconButton(
                tooltip: isArabic ? 'تشغيل' : 'Open player',
                onPressed: onTap,
                icon: Icon(
                  Icons.play_arrow_rounded,
                  color: colors.primary,
                ),
              ),
              IconButton(
                tooltip: isArabic ? 'إغلاق' : 'Close',
                onPressed: onClose,
                icon: const Icon(Icons.close_rounded, size: 18),
              ),
            ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ClipsTab extends StatefulWidget {
  const _ClipsTab({
    required this.isArabic,
    required this.favoriteSongIds,
    required this.activeSongId,
    required this.onToggleFavorite,
    required this.onPlayClip,
    required this.onShuffleAll,
  });

  final bool isArabic;
  final Set<String> favoriteSongIds;
  final String? activeSongId;
  final ValueChanged<String> onToggleFavorite;
  final void Function(List<ClipEntry> queue, int index) onPlayClip;
  final ValueChanged<List<ClipEntry>> onShuffleAll;

  @override
  State<_ClipsTab> createState() => _ClipsTabState();
}

class _ClipsTabState extends State<_ClipsTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  SongEra _selectedEra = SongEra.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _eraLabel(SongEra era, bool ar) {
    switch (era) {
      case SongEra.all:
        return ar ? 'الكل' : 'All';
      case SongEra.classic:
        return ar ? '70–80' : '70s–80s';
      case SongEra.nineties:
        return ar ? 'التسعينيات' : '90s';
      case SongEra.twothousands:
        return ar ? 'الألفية' : '2000s';
      case SongEra.modern:
        return ar ? 'الحديثة' : '2010–25';
    }
  }

  List<ClipEntry> _filteredClips() {
    final String q = _query.trim().toLowerCase();
    return kMounirClips.where((ClipEntry entry) {
      if (_selectedEra != SongEra.all && entry.era != _selectedEra) {
        return false;
      }
      if (q.isEmpty) return true;
      return entry.song.titleAr.toLowerCase().contains(q) ||
          entry.song.titleEn.toLowerCase().contains(q) ||
          entry.album.titleAr.toLowerCase().contains(q) ||
          entry.album.titleEn.toLowerCase().contains(q) ||
          entry.displayYear.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final AppPalette palette = context.palette;
    final List<ClipEntry> clips = _filteredClips();

    return CustomScrollView(
      slivers: <Widget>[
        // Interactive hero banner (no personal photo)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: palette.heroBorder),
                boxShadow: palette.cardShadow,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: palette.heroGradient,
                ),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          ar ? 'مكتبة كليبات الكينج' : "The King's Clips",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ar
                              ? '$totalClipsCount كليب بصورته الحقيقية • $totalSongsCount أغنية'
                              : '$totalClipsCount official clips • $totalSongsCount songs',
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: <Widget>[
                            FilledButton.icon(
                              onPressed: clips.isEmpty
                                  ? null
                                  : () => widget.onPlayClip(clips, 0),
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: Text(ar ? 'تشغيل الآن' : 'Play Now'),
                            ),
                            OutlinedButton.icon(
                              onPressed: clips.isEmpty
                                  ? null
                                  : () => widget.onShuffleAll(clips),
                              icon: const Icon(Icons.shuffle_rounded, size: 18),
                              label: Text(ar ? 'عشوائي' : 'Shuffle'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const _BrandBadge(size: 56),
                ],
              ),
            ),
          ),
        ),

        // Search input
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (String v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: ar
                    ? 'ابحث عن كليب أو ألبوم أو سنة...'
                    : 'Search clip, album, or year...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: ar ? 'مسح' : 'Clear',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.clear_rounded),
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
              ),
            ),
          ),
        ),

        // Era Filter Chips
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: SongEra.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (BuildContext context, int i) {
                final SongEra era = SongEra.values[i];
                final bool selected = era == _selectedEra;
                return FilterChip(
                  label: Text(_eraLabel(era, ar)),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedEra = era),
                );
              },
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 8)),

        if (clips.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                ar ? 'لا توجد كليبات مطابقة' : 'No matching clips',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            sliver: SliverList.builder(
              itemCount: clips.length,
              itemBuilder: (BuildContext context, int index) {
                final ClipEntry entry = clips[index];
                final bool isFav = widget.favoriteSongIds.contains(
                  entry.song.id,
                );
                final bool isActive = widget.activeSongId == entry.song.id;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: isActive
                          ? <BoxShadow>[
                              BoxShadow(
                                color: palette.activeGlow,
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                              ...palette.cardShadow,
                            ]
                          : palette.cardShadow,
                    ),
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                    color: colors.surfaceContainerLow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(
                        color: isActive
                            ? colors.primary
                            : colors.outlineVariant.withValues(alpha: 0.85),
                        width: isActive ? 1.8 : 0.9,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => widget.onPlayClip(clips, index),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          // Real clip thumbnail 16:9
                          AspectRatio(
                            aspectRatio: 16 / 9,
                            child: Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                ClipThumbnailImage(url: entry.song.thumbnailUrl),
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: palette.mediaScrim,
                                    ),
                                  ),
                                ),
                                // Centered Play Overlay
                                Center(
                                  child: Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: palette.mediaPlayBg,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: palette.mediaPlayBorder,
                                        width: 1.8,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Color(0xFFFAF8F4),
                                      size: 34,
                                    ),
                                  ),
                                ),
                                // Year badge
                                Positioned(
                                  top: 10,
                                  left: ar ? 10 : null,
                                  right: ar ? null : 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.mediaBadgeBg,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: const Color(0x2EFFFFFF),
                                        width: 0.7,
                                      ),
                                    ),
                                    child: Text(
                                      entry.displayYear,
                                      style: const TextStyle(
                                        color: Color(0xFFFAF8F4),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                if (isActive)
                                  Positioned(
                                    top: 10,
                                    right: ar ? 10 : null,
                                    left: ar ? null : 10,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.primary,
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        ar ? 'يعمل الآن' : 'Playing',
                                        style: TextStyle(
                                          color: colors.onPrimary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // Card metadata
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        entry.song.title(ar),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        entry.album.title(ar),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                      if (entry.song.channel != null)
                                        Text(
                                          entry.song.channel!,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: colors.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: ar
                                      ? (isFav
                                          ? 'إزالة من المفضلة'
                                          : 'إضافة للمفضلة')
                                      : (isFav
                                          ? 'Remove favorite'
                                          : 'Add to favorites'),
                                  onPressed: () =>
                                      widget.onToggleFavorite(entry.song.id),
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: isFav
                                        ? palette.favoriteActive
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
              },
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
    required this.onPlayClipById,
  });

  final bool isArabic;
  final Set<String> favoriteSongIds;
  final ValueChanged<String> onToggleFavorite;
  final void Function(MounirSong song, MounirAlbum album) onSelectSong;
  final ValueChanged<String> onPlayClipById;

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
    if (q.isEmpty) return kMounirAlbums;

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
            era: album.era,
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
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: <Widget>[
              TextField(
                controller: _searchController,
                onChanged: (String val) => setState(() => _query = val),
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
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.clear_rounded),
                        )
                      : null,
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
                        ? '${kMounirAlbums.length} ألبوم ومجموعة • $totalSongsCount أغنية (1977–2025)'
                        : '${kMounirAlbums.length} albums & sets • $totalSongsCount songs (1977–2025)',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    ar ? 'بالترتيب الزمني' : 'Chronological',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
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
                  child: Text(
                    ar ? 'لا توجد نتائج مطابقة' : 'No matching results',
                    style: Theme.of(context).textTheme.titleMedium,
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
                            onTap: () => song.hasClip
                                ? widget.onPlayClipById(song.id)
                                : widget.onSelectSong(song, album),
                            leading: song.hasClip
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: SizedBox(
                                      width: 60,
                                      height: 38,
                                      child: ClipThumbnailImage(
                                        url: song.thumbnailUrl,
                                        compact: true,
                                      ),
                                    ),
                                  )
                                : CircleAvatar(
                                    radius: 16,
                                    backgroundColor:
                                        colors.surfaceContainerHighest,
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
                                : Text(
                                    song.hasClip
                                        ? (ar
                                            ? 'اضغط لتشغيل الكليب'
                                            : 'Tap to play clip')
                                        : (ar
                                            ? 'اضغط للبحث على يوتيوب'
                                            : 'Tap to search on YouTube'),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: colors.primary,
                                    ),
                                  ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  tooltip: ar
                                      ? (isFav
                                          ? 'إزالة من المفضلة'
                                          : 'إضافة للمفضلة')
                                      : (isFav
                                          ? 'Remove favorite'
                                          : 'Add to favorites'),
                                  onPressed: () =>
                                      widget.onToggleFavorite(song.id),
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: isFav
                                        ? context.palette.favoriteActive
                                        : colors.onSurfaceVariant,
                                    size: 20,
                                  ),
                                ),
                                IconButton(
                                  tooltip: ar ? 'تفاصيل' : 'Details',
                                  onPressed: () =>
                                      widget.onSelectSong(song, album),
                                  icon: const Icon(
                                    Icons.more_vert_rounded,
                                    size: 20,
                                  ),
                                ),
                              ],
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

class _BiographyTab extends StatefulWidget {
  const _BiographyTab({required this.isArabic});

  final bool isArabic;

  @override
  State<_BiographyTab> createState() => _BiographyTabState();
}

class _BiographyTabState extends State<_BiographyTab> {
  BioCategory _selectedCategory = BioCategory.all;

  String _catLabel(BioCategory c, bool ar) {
    switch (c) {
      case BioCategory.all:
        return ar ? 'الكل' : 'All';
      case BioCategory.roots:
        return ar ? 'النشأة' : 'Roots';
      case BioCategory.rise:
        return ar ? 'الانطلاقة' : 'Rise';
      case BioCategory.cinema:
        return ar ? 'السينما والمسرح' : 'Cinema & Stage';
      case BioCategory.global:
        return ar ? 'العالمية' : 'Global';
      case BioCategory.farewell:
        return ar ? 'السنوات الأخيرة' : 'Final Years';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final AppPalette palette = context.palette;
    final List<BioChapter> chapters = kBioChapters
        .where(
          (BioChapter c) =>
              _selectedCategory == BioCategory.all ||
              c.category == _selectedCategory,
        )
        .toList();
    final List<LifeMilestone> milestones = kLifeMilestones
        .where(
          (LifeMilestone m) =>
              _selectedCategory == BioCategory.all ||
              m.category == _selectedCategory,
        )
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        // Tribute Header (no personal photo inside the app)
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: palette.bioBorder),
            boxShadow: palette.cardShadow,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: palette.bioGradient,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                ar
                    ? 'محمد منير أبا زيد جبريل متولي'
                    : 'Mohamed Mounir Aba Zeid Gibril Metwally',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: <Widget>[
                  Chip(
                    backgroundColor: palette.surfaceOverlay,
                    side: BorderSide(color: palette.bioBorder),
                    avatar: Icon(
                      Icons.cake_outlined,
                      size: 16,
                      color: colors.primary,
                    ),
                    label: Text(
                      ar ? '10 أكتوبر 1954' : 'Oct 10, 1954',
                      style: const TextStyle(fontSize: 12),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    backgroundColor: palette.surfaceOverlay,
                    side: BorderSide(color: palette.bioBorder),
                    avatar: Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: colors.secondary,
                    ),
                    label: Text(
                      ar ? 'منشية النوبة، أسوان' : 'Manshiyat Al-Nuba, Aswan',
                      style: const TextStyle(fontSize: 12),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    backgroundColor: palette.surfaceOverlay,
                    side: BorderSide(color: palette.bioBorder),
                    avatar: Icon(
                      Icons.star_outline_rounded,
                      size: 16,
                      color: colors.tertiary,
                    ),
                    label: Text(
                      ar ? 'الكينج • 21 ديسمبر 2026' : 'The King • Dec 21, 2026',
                      style: const TextStyle(fontSize: 12),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Interactive Category Filters
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: BioCategory.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (BuildContext context, int i) {
              final BioCategory cat = BioCategory.values[i];
              return FilterChip(
                label: Text(_catLabel(cat, ar)),
                selected: cat == _selectedCategory,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Story Chapters
        Text(
          ar ? 'قصة حياته' : 'Full Life Story',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        for (int i = 0; i < chapters.length; i++)
          Card(
            key: ValueKey<String>(chapters[i].id),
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
              initiallyExpanded: i == 0,
              shape: const Border(),
              collapsedShape: const Border(),
              title: Text(
                chapters[i].title(ar),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                chapters[i].period(ar),
                style: TextStyle(
                  fontSize: 12,
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        chapters[i].summary(ar),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        chapters[i].details(ar),
                        style: TextStyle(
                          height: 1.55,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 14),

        // Milestones Timeline
        Text(
          ar ? 'محطات حياته (1954 – 2026)' : 'Life Milestones (1954 – 2026)',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        for (int i = 0; i < milestones.length; i++)
          _MilestoneTile(
            milestone: milestones[i],
            isArabic: ar,
            isLast: i == milestones.length - 1,
          ),
      ],
    );
  }
}

class _MilestoneTile extends StatelessWidget {
  const _MilestoneTile({
    required this.milestone,
    required this.isArabic,
    required this.isLast,
  });

  final LifeMilestone milestone;
  final bool isArabic;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: 28,
            child: Column(
              children: <Widget>[
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Card(
              margin: const EdgeInsets.only(bottom: 10),
              elevation: 0,
              color: colors.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: colors.outlineVariant.withValues(alpha: 0.45),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        milestone.year,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      milestone.title(isArabic),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      milestone.description(isArabic),
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoritesTab extends StatelessWidget {
  const _FavoritesTab({
    required this.isArabic,
    required this.favoriteSongIds,
    required this.onToggleFavorite,
    required this.onSelectSong,
    required this.onPlayQueue,
  });

  final bool isArabic;
  final Set<String> favoriteSongIds;
  final ValueChanged<String> onToggleFavorite;
  final void Function(MounirSong song, MounirAlbum album) onSelectSong;
  final void Function(List<ClipEntry> queue, int index) onPlayQueue;

  @override
  Widget build(BuildContext context) {
    final bool ar = isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final List<ClipEntry> favorites = <ClipEntry>[];
    for (final MounirAlbum album in kMounirAlbums) {
      for (final MounirSong song in album.songs) {
        if (favoriteSongIds.contains(song.id)) {
          favorites.add(ClipEntry(song: song, album: album));
        }
      }
    }

    final List<ClipEntry> playableFavorites =
        favorites.where((ClipEntry c) => c.song.hasClip).toList();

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
                    ? 'اضغط على أيقونة القلب بجانب أي كليب أو أغنية لحفظها هنا.'
                    : 'Tap the heart icon next to any clip or song to save it here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: <Widget>[
        if (playableFavorites.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => onPlayQueue(playableFavorites, 0),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(
                      ar
                          ? 'تشغيل المفضلة (${playableFavorites.length})'
                          : 'Play Favorites (${playableFavorites.length})',
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            itemCount: favorites.length,
            itemBuilder: (BuildContext context, int index) {
              final ClipEntry item = favorites[index];
              final int playableIdx = playableFavorites.indexWhere(
                (ClipEntry c) => c.song.id == item.song.id,
              );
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
                  onTap: () => item.song.hasClip && playableIdx >= 0
                      ? onPlayQueue(playableFavorites, playableIdx)
                      : onSelectSong(item.song, item.album),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 64,
                      height: 40,
                      child: ClipThumbnailImage(
                        url: item.song.thumbnailUrl,
                        compact: true,
                      ),
                    ),
                  ),
                  title: Text(
                    item.song.title(ar),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${item.album.title(ar)} • ${item.displayYear}',
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: ar ? 'إزالة من المفضلة' : 'Remove favorite',
                    onPressed: () => onToggleFavorite(item.song.id),
                    icon: Icon(
                      Icons.favorite_rounded,
                      color: context.palette.favoriteActive,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
