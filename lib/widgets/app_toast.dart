import 'package:flutter/material.dart';

enum AppToastType { success, error, info }

void showAppSnackBar(
  BuildContext context,
  String message, {
  AppToastType? type,
  Duration duration = const Duration(seconds: 2),
}) {
  final lower = message.toLowerCase();
  final resolvedType =
      type ??
      ((lower.contains('gagal') ||
              lower.contains('error') ||
              lower.contains('salah') ||
              lower.contains('tidak valid') ||
              lower.contains('ditolak'))
          ? AppToastType.error
          : AppToastType.success);

  AppToast.show(
    context,
    message: message,
    type: resolvedType,
    duration: duration,
  );
}

class AppToast {
  static OverlayEntry? _activeEntry;

  static void show(
    BuildContext context, {
    required String message,
    AppToastType type = AppToastType.success,
    Duration duration = const Duration(seconds: 2),
  }) {
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    _activeEntry?.remove();
    _activeEntry = null;

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) {
        // Dinaikin biar agak ke atas dari bottom nav + tombol Agenda yang nongol
        final bottomOffset =
            MediaQuery.of(overlayContext).padding.bottom + 108.0;
        return _AppToastItem(
          message: message,
          type: type,
          bottomOffset: bottomOffset,
          duration: duration,
          onDone: () {
            if (_activeEntry == entry) {
              entry.remove();
              _activeEntry = null;
            }
          },
        );
      },
    );

    _activeEntry = entry;
    overlay.insert(entry);
  }
}

class _AppToastItem extends StatefulWidget {
  final String message;
  final AppToastType type;
  final double bottomOffset;
  final Duration duration;
  final VoidCallback onDone;

  const _AppToastItem({
    required this.message,
    required this.type,
    required this.bottomOffset,
    required this.duration,
    required this.onDone,
  });

  @override
  State<_AppToastItem> createState() => _AppToastItemState();
}

class _AppToastItemState extends State<_AppToastItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _controller.forward();
    Future.delayed(widget.duration, () {
      if (!mounted) return;
      _controller.reverse().then((_) {
        if (mounted) widget.onDone();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (bgColor, iconData) = switch (widget.type) {
      AppToastType.success => (
        const Color(0xFF0F766E),
        Icons.check_circle_rounded,
      ),
      AppToastType.error => (const Color(0xFFBE123C), Icons.error_rounded),
      AppToastType.info => (const Color(0xFF1E3A8A), Icons.info_rounded),
    };

    return Positioned(
      left: 24,
      right: 24,
      bottom: widget.bottomOffset,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Material(
            color: Colors.transparent,
            child: SlideTransition(
              position: _slide,
              child: FadeTransition(
                opacity: _fade,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(
                      999,
                    ), // Bentuk pill / bulet rapi
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(iconData, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          widget.message,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
