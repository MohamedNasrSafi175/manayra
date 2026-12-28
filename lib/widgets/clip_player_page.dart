import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../data/mounir_data.dart';
import '../theme/app_theme.dart';

class ClipPlayerPage extends StatefulWidget {
  const ClipPlayerPage({
    super.key,
    required this.queue,
    required this.initialIndex,
    required this.isArabic,
    required this.favoriteSongIds,
    required this.onToggleFavorite,
    required this.onClipChanged,
  });

  final List<ClipEntry> queue;
  final int initialIndex;
  final bool isArabic;
  final Set<String> favoriteSongIds;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<ClipEntry> onClipChanged;

  @override
  State<ClipPlayerPage> createState() => _ClipPlayerPageState();
}

class _ClipPlayerPageState extends State<ClipPlayerPage> {
  late int _index;
  bool _useWebWatchMode = false;
  bool _webViewSupported = false;
  bool _isLoading = true;
  WebViewController? _controller;

  ClipEntry get _current => widget.queue[_index];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.queue.length - 1);
    _initWebViewIfSupported();
  }

  void _initWebViewIfSupported() {
    try {
      if (WebViewPlatform.instance == null) {
        _webViewSupported = false;
        return;
      }
      final WebViewController controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.black)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (_) {
              if (mounted) setState(() => _isLoading = true);
            },
            onPageFinished: (_) {
              if (mounted) setState(() => _isLoading = false);
            },
            onWebResourceError: (_) {
              if (mounted) setState(() => _isLoading = false);
            },
          ),
        );
      _controller = controller;
      _webViewSupported = true;
      _loadCurrentClip();
    } catch (_) {
      _webViewSupported = false;
    }
  }

  void _loadCurrentClip() {
    final WebViewController? controller = _controller;
    if (controller == null) return;
    final String? vid = _current.song.youtubeId;
    if (vid == null || vid.isEmpty) return;

    setState(() => _isLoading = true);
    if (_useWebWatchMode) {
      controller.loadRequest(Uri.parse(_current.song.youtubeMobileWatchUrl));
    } else {
      final String html = '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />
  <meta name="referrer" content="strict-origin-when-cross-origin" />
  <style>
    html, body {
      margin: 0;
      padding: 0;
      width: 100%;
      height: 100%;
      background-color: #000;
      overflow: hidden;
    }
    iframe {
      border: 0;
      width: 100%;
      height: 100%;
    }
  </style>
</head>
<body>
  <iframe
    src="https://www.youtube-nocookie.com/embed/$vid?autoplay=1&rel=0&playsinline=1&modestbranding=1"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen"
    allowfullscreen
    referrerpolicy="strict-origin-when-cross-origin">
  </iframe>
</body>
</html>
''';
      controller.loadHtmlString(html, baseUrl: 'https://www.youtube.com');
    }
  }

  void _selectIndex(int newIdx) {
    final int wrapped = (newIdx + widget.queue.length) % widget.queue.length;
    setState(() {
      _index = wrapped;
    });
    widget.onClipChanged(_current);
    _loadCurrentClip();
  }

  Future<void> _openExternal() async {
    final Uri uri = Uri.parse(_current.song.youtubeWatchUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final bool ar = widget.isArabic;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final ClipEntry current = _current;
    final bool isFav = widget.favoriteSongIds.contains(current.song.id);

    return Directionality(
      textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            current.song.title(ar),
            overflow: TextOverflow.ellipsis,
          ),
          actions: <Widget>[
            IconButton(
              tooltip: ar ? 'فتح في يوتيوب' : 'Open in YouTube',
              onPressed: _openExternal,
              icon: const Icon(Icons.open_in_new_rounded),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              // Video player area (16:9)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.black,
                  child: Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      if (_webViewSupported && _controller != null)
                        WebViewWidget(controller: _controller!)
                      else
                        _FallbackThumbPlayer(
                          thumbnailUrl: current.song.thumbnailUrl,
                          onPlayExternal: _openExternal,
                          isArabic: ar,
                        ),
                      if (_webViewSupported && _isLoading)
                        CircularProgressIndicator(
                          color: colors.primary,
                        ),
                    ],
                  ),
                ),
              ),

              // Playback mode switcher + actions
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            current.song.title(ar),
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${current.album.title(ar)} • ${current.displayYear}',
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          if (current.song.channel != null)
                            Text(
                              ar
                                  ? 'القناة: ${current.song.channel}'
                                  : 'Channel: ${current.song.channel}',
                              style: TextStyle(
                                fontSize: 11,
                                color: colors.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: ar
                          ? (isFav ? 'إزالة من المفضلة' : 'إضافة للمفضلة')
                          : (isFav ? 'Remove favorite' : 'Add to favorites'),
                      onPressed: () {
                        setState(() => widget.onToggleFavorite(current.song.id));
                      },
                      icon: Icon(
                        isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFav ? context.palette.favoriteActive : null,
                      ),
                    ),
                    IconButton(
                      tooltip: ar ? 'نسخ اسم الأغنية' : 'Copy title',
                      onPressed: () {
                        final String text = ar
                            ? 'محمد منير - ${current.song.titleAr} (${current.album.titleAr})'
                            : 'Mohamed Mounir - ${current.song.titleEn} (${current.album.titleEn})';
                        Clipboard.setData(ClipboardData(text: text));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ar ? 'تم النسخ: $text' : 'Copied: $text',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy_rounded),
                    ),
                  ],
                ),
              ),

              // Mode toggle + External YouTube launch + Transport
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(ar ? 'مشغّل مدمج' : 'Embedded'),
                      selected: !_useWebWatchMode,
                      onSelected: (_) {
                        setState(() => _useWebWatchMode = false);
                        _loadCurrentClip();
                      },
                    ),
                    ChoiceChip(
                      label: Text(ar ? 'صفحة يوتيوب' : 'YouTube Web'),
                      selected: _useWebWatchMode,
                      onSelected: (_) {
                        setState(() => _useWebWatchMode = true);
                        _loadCurrentClip();
                      },
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _openExternal,
                      icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                      label: Text(ar ? 'تطبيق يوتيوب' : 'YouTube App'),
                    ),
                  ],
                ),
              ),

              // Transport controls
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    IconButton.filledTonal(
                      tooltip: ar ? 'الكليب السابق' : 'Previous clip',
                      onPressed: () => _selectIndex(_index - 1),
                      icon: Icon(
                        ar
                            ? Icons.skip_next_rounded
                            : Icons.skip_previous_rounded,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '${_index + 1} / ${widget.queue.length}',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton.filledTonal(
                      tooltip: ar ? 'الكليب التالي' : 'Next clip',
                      onPressed: () => _selectIndex(_index + 1),
                      icon: Icon(
                        ar
                            ? Icons.skip_previous_rounded
                            : Icons.skip_next_rounded,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 16),

              // Up next queue
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                child: Align(
                  alignment: ar ? Alignment.centerRight : Alignment.centerLeft,
                  child: Text(
                    ar ? 'قائمة الكليبات' : 'Up Next',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                  itemCount: widget.queue.length,
                  itemBuilder: (BuildContext context, int i) {
                    final ClipEntry item = widget.queue[i];
                    final bool active = i == _index;
                    return ListTile(
                      selected: active,
                      selectedTileColor:
                          colors.primaryContainer.withValues(alpha: 0.35),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      onTap: () => _selectIndex(i),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 72,
                          height: 44,
                          child: ClipThumbnailImage(
                            url: item.song.thumbnailUrl,
                            compact: true,
                          ),
                        ),
                      ),
                      title: Text(
                        item.song.title(ar),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight:
                              active ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        '${item.album.title(ar)} • ${item.displayYear}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Icon(
                        active
                            ? Icons.equalizer_rounded
                            : Icons.play_arrow_rounded,
                        color: active ? colors.primary : null,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FallbackThumbPlayer extends StatelessWidget {
  const _FallbackThumbPlayer({
    required this.thumbnailUrl,
    required this.onPlayExternal,
    required this.isArabic,
  });

  final String? thumbnailUrl;
  final VoidCallback onPlayExternal;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ClipThumbnailImage(url: thumbnailUrl),
        Container(color: Colors.black.withValues(alpha: 0.4)),
        Center(
          child: FilledButton.icon(
            onPressed: onPlayExternal,
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(isArabic ? 'تشغيل على يوتيوب' : 'Play on YouTube'),
          ),
        ),
      ],
    );
  }
}

class ClipThumbnailImage extends StatelessWidget {
  const ClipThumbnailImage({
    super.key,
    required this.url,
    this.compact = false,
  });

  final String? url;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final AppPalette palette = context.palette;
    final Widget fallback = Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: palette.heroGradient,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.music_video_rounded,
          size: compact ? 22 : 42,
          color: colors.primary.withValues(alpha: 0.8),
        ),
      ),
    );

    if (url == null || url!.isEmpty) {
      return fallback;
    }

    return Image.network(
      url!,
      fit: BoxFit.cover,
      loadingBuilder: (
        BuildContext context,
        Widget child,
        ImageChunkEvent? progress,
      ) {
        if (progress == null) return child;
        return fallback;
      },
      errorBuilder: (
        BuildContext context,
        Object error,
        StackTrace? stackTrace,
      ) {
        return fallback;
      },
    );
  }
}
