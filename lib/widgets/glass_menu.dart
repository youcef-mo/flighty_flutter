import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// Colors tuned for white-on-glass legibility over the dark globe.
abstract class GlassMenuColors {
  static const label = Colors.white;
  static const secondary = Color(0xB3FFFFFF); // 70% white, for subtitles
  static const destructive = Color(0xFFFF6961);
  static const divider = Color(0x24FFFFFF);
}

/// Shows [children] as a liquid-glass menu that refracts the globe / UI painted
/// behind the route. Dismiss-only.
///
/// When [anchor] (the trigger's global rect) is null the menu is pinned to the
/// bottom of the screen and slides up. When an [anchor] is given the menu drops
/// down from just below it, right-aligned to the anchor.
Future<void> showGlassMenu({
  required BuildContext context,
  required List<Widget> children,
  Rect? anchor,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    _GlassMenuRoute(
      children: children,
      anchor: anchor,
      barrierLabel:
          MaterialLocalizations.of(context).modalBarrierDismissLabel,
    ),
  );
}

/// A faint divider between glass-menu sections.
class GlassMenuDivider extends StatelessWidget {
  const GlassMenuDivider({super.key});

  @override
  Widget build(BuildContext context) => const Divider(
        height: 0.5,
        thickness: 0.5,
        color: GlassMenuColors.divider,
      );
}

/// A tappable (dismiss-only, mock) row inside a glass menu. Supports a leading
/// or trailing icon.
class GlassMenuRow extends StatelessWidget {
  const GlassMenuRow({
    super.key,
    required this.label,
    this.leadingIcon,
    this.trailingIcon,
    this.tint = GlassMenuColors.label,
  });

  final String label;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).maybePop(),
      child: SizedBox(
        height: 48,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18, color: tint),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: tint,
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, size: 18, color: tint),
            ],
          ),
        ),
      ),
    );
  }
}

/// A popup route that pins the glass menu to the bottom of the screen and
/// animates it in with a slide-up (the glass fades itself via `visibility`).
class _GlassMenuRoute extends PopupRoute<void> {
  _GlassMenuRoute({
    required this.children,
    required this.anchor,
    required this.barrierLabel,
  });

  final List<Widget> children;
  final Rect? anchor;

  @override
  final String barrierLabel;

  @override
  Color? get barrierColor => const Color(0x33000000); // light scrim

  @override
  bool get barrierDismissible => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 240);

  /// Slide-in origin: up from below when bottom-pinned, down from above when
  /// dropped from an anchor.
  Offset get _slideBegin =>
      anchor == null ? const Offset(0, 0.12) : const Offset(0, -0.12);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final surface = _GlassMenuSurface(animation: animation, children: children);
    final anchor = this.anchor;

    if (anchor == null) {
      return SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: surface,
          ),
        ),
      );
    }

    // Drop down from below the anchor, right-aligned to it and clamped to the
    // screen.
    const pad = 8.0;
    final screenW = MediaQuery.sizeOf(context).width;
    final left = (anchor.right - _GlassMenuSurface.maxWidth)
        .clamp(pad, screenW - _GlassMenuSurface.maxWidth - pad);
    return Stack(
      children: [
        Positioned(left: left, top: anchor.bottom + 6, child: surface),
      ],
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // Only a Transform-based slide here — no Opacity around the glass, which
    // would force a save-layer and darken the refracted backdrop mid-animation.
    return SlideTransition(
      position: Tween<Offset>(begin: _slideBegin, end: Offset.zero).animate(
        CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        ),
      ),
      child: child,
    );
  }
}

class _GlassMenuSurface extends StatelessWidget {
  const _GlassMenuSurface({required this.animation, required this.children});

  final Animation<double> animation;
  final List<Widget> children;

  static const double maxWidth = 240;

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    // InkWell rows need a Material ancestor; keep it transparent so the glass
    // stays visible.
    final content = Material(
      type: MaterialType.transparency,
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: maxWidth),
      child: AnimatedBuilder(
        animation: fade,
        // `visibility` fades the glass from the package itself — it scales
        // thickness/blur and fades the child inside the layer, so there's no
        // backdrop darkening like an external Opacity would cause.
        builder: (context, child) => LiquidGlass.withOwnLayer(
          shape: const LiquidRoundedSuperellipse(borderRadius: 22),
          glassContainsChild: true,
          settings: LiquidGlassSettings(
            visibility: fade.value,
            thickness: 20,
            blur: 8,
            refractiveIndex: 1.2,
            lightIntensity: 1.2,
            ambientStrength: 0.3,
          ),
          child: child!,
        ),
        child: content,
      ),
    );
  }
}
