import 'package:flutter/widgets.dart';
import 'package:kun_ui_tokens/kun_ui_tokens.dart';

import '../config/config.dart';
import '../foundation/design.dart';
import '../foundation/link_menu.dart';
import '../foundation/motion.dart';
import '../foundation/variant_style.dart';
import '../theme/theme.dart';
import 'button.dart';
import 'pressable.dart';

/// One destination of an app shell's navigation, implementing the web
/// `KunNavItem` contract.
///
/// Inline, a full-width [KunButton]: [KunUIVariant.flat] in [color] when
/// [current], [KunUIVariant.light] and [KunUIColor.neutral] otherwise.
/// [stacked], the current item is marked by a pill in [color] behind its
/// icon alone, its label in [color]; the others are muted. KunUI does not
/// read the route; the app decides which item is [current]. The containers
/// — a rail, a sidebar, a bottom bar — are the app's.
class KunNavItem extends StatelessWidget {
  /// Creates a navigation item.
  const KunNavItem({
    super.key,
    required this.label,
    this.icon,
    this.href,
    this.onPressed,
    this.current = false,
    this.stacked = false,
    this.color = KunUIColor.primary,
    this.disabled = false,
  });

  /// The destination's name, shown under or beside the icon.
  final String label;

  /// The destination's icon (web `icon` prop and `#icon` slot).
  ///
  /// A bare [Icon] without its own size takes 20px when [stacked] and 16px
  /// otherwise. Wrap it in a [KunBadge] to show an unread count.
  final Widget? icon;

  /// Where the item goes. A non-empty value is handed to
  /// [KunUIConfig.navigate] through [KunUIConfigScope]. Without it the
  /// item is a button and [onPressed] is the action.
  final String? href;

  /// Called on a press (web event `click`), before navigation when [href]
  /// is non-empty.
  ///
  /// A null callback does not gray the item out; [disabled] does.
  final VoidCallback? onPressed;

  /// Marks the page the user is on: the item turns `flat` in [color], and
  /// says so to assistive technology (`selected`, the web's
  /// `aria-current="page"`). KunUI does not read the route; the app
  /// decides which item is current.
  final bool current;

  /// Icon over label, as a rail or a bottom bar draws a destination. Off,
  /// the icon sits beside the label, as a sidebar row draws it.
  final bool stacked;

  /// Colour of the current item. Every other item stays neutral.
  final KunUIColor color;

  /// Blocks clicks and navigation and dims the item.
  final bool disabled;

  void _handlePressed(BuildContext context) {
    onPressed?.call();
    final String? href = this.href;
    if (href != null && href.isNotEmpty) {
      KunUIConfigScope.of(context).navigateTo(context, href);
    }
  }

  Widget? _themedIcon(double size) {
    final Widget? icon = this.icon;
    if (icon == null) {
      return null;
    }
    return _NavItemIcon(size: size, child: icon);
  }

  Widget _stacked(BuildContext context) {
    final KunThemeData theme = KunTheme.of(context);
    final KunColorScheme scheme = theme.colors;
    final KunVariantStyle marked = KunVariantStyle.resolve(
      scheme: scheme,
      brightness: theme.brightness,
      variant: KunUIVariant.flat,
      color: color,
    );
    final Widget? leading = _themedIcon(KunSpacing.unit * 5);
    return KunPressable(
      onTap: () => _handlePressed(context),
      disabled: disabled,
      rounded: KunUIRounded.lg,
      builder: (BuildContext context, KunPressableState state) {
        final Color tint = current
            ? marked.foreground
            : state.hovered || state.pressed
                ? scheme.foreground
                : scheme.foregroundMuted;
        final Color pill = current
            ? marked.background
            : scheme.neutral.solid.withValues(
                alpha: state.hovered || state.pressed ? 0.2 : 0,
              );
        return Opacity(
          opacity: disabled ? 0.5 : 1,
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: KunSpacing.unit * 0.5,
              children: [
                if (leading != null)
                  AnimatedContainer(
                    duration: kunMotion(context, KunDurations.base),
                    curve: KunEasing.standard,
                    padding: const EdgeInsets.symmetric(
                      horizontal: KunSpacing.unit * 4.5,
                      vertical: KunSpacing.unit * 1.25,
                    ),
                    decoration: BoxDecoration(
                      color: pill,
                      borderRadius: BorderRadius.circular(KunRadius.full),
                    ),
                    child: DefaultTextStyle.merge(
                      style: TextStyle(color: tint),
                      child: leading,
                    ),
                  ),
                DefaultTextStyle.merge(
                  style: KunText.xs.copyWith(
                    color: tint,
                    fontWeight: current
                        ? KunFontWeights.semibold
                        : KunFontWeights.normal,
                  ),
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  child: Text(label),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _inlineBody() {
    final Widget? leading = _themedIcon(KunSpacing.unit * 4);
    // KunButton centres its content, so the web's justify-start is a
    // full-width child whose Row starts at the button's padding.
    return SizedBox(
      width: double.infinity,
      child: Row(
        spacing: KunSpacing.unit * 2,
        children: [
          if (leading != null) leading,
          Flexible(child: Text(label)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? href = this.href;
    final Widget item = stacked
        ? _stacked(context)
        : KunButton(
            fullWidth: true,
            variant: current ? KunUIVariant.flat : KunUIVariant.light,
            color: current ? color : KunUIColor.neutral,
            disabled: disabled,
            onPressed: () => _handlePressed(context),
            child: _inlineBody(),
          );
    Widget body = item;
    if (href != null && href.isNotEmpty) {
      final Uri? url = kunLinkUri(href);
      body = KunLinkMenuHost(
        url: url,
        enabled: !disabled,
        child: Builder(
          builder: (BuildContext context) {
            final KunLinkMenuHostState host = KunLinkMenuHost.of(context);
            // Not host.isActive: this Builder is the host's unchanged child
            // and does not rebuild with it, so a linkMenu set after mount
            // never reached the semantics action.
            final bool active =
                !disabled && url != null && kunLinkMenuClaims(context, url);
            return Semantics(
              onLongPress: active ? host.openFromLongPressAtCenter : null,
              child: item,
            );
          },
        ),
      );
    }
    return MergeSemantics(
      child: Semantics(
        selected: current ? true : null,
        child: body,
      ),
    );
  }
}

class _NavItemIcon extends StatelessWidget {
  const _NavItemIcon({required this.size, required this.child});

  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IconTheme.merge(
      data: IconThemeData(
        size: size,
        color: DefaultTextStyle.of(context).style.color,
      ),
      child: child,
    );
  }
}
