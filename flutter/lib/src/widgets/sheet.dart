import 'package:material_ui/material_ui.dart';

import '../horizont_theme.dart';
import '../tokens.g.dart';

/// Height of the row with the grabber, as Material's.
const double _head = HzSpace.s48;

/// A modal sheet with grabber and [HorizontCloseButton] in one row and
/// [builder] below. Open every sheet of an app through here, so all of them
/// look and close the same way; the ground and the corners come from the
/// theme. Swipe, tap beside it and the back gesture close it too.
///
/// The parameters are those of [showModalBottomSheet]. With
/// [isScrollControlled] the sheet may grow over half the screen; pass
/// [useSafeArea] with it, so it stays clear of the status bar, and
/// [useRootNavigator] to lie over the tab bar.
///
/// ```dart
/// final place = await showHorizontSheet<Place>(
///   context: context,
///   builder: (context) => const PlaceList(),
/// );
/// ```
Future<T?> showHorizontSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = false,
  bool useRootNavigator = false,
  BoxConstraints? constraints,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  useRootNavigator: useRootNavigator,
  constraints: constraints,
  // Our own, with the close button beside it.
  showDragHandle: false,
  builder: (sheet) => Stack(
    children: [
      Padding(
        padding: const EdgeInsets.only(top: _head),
        child: Builder(builder: builder),
      ),
      PositionedDirectional(
        top: 0,
        start: 0,
        end: 0,
        height: _head,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: const Alignment(0, -0.5),
              child: Container(
                width: 36,
                height: HzSpace.s4,
                decoration: ShapeDecoration(
                  color: HorizontTheme.of(sheet).colors.lineStrong,
                  shape: const StadiumBorder(),
                ),
              ),
            ),
            PositionedDirectional(
              end: HzSpace.s8,
              child: HorizontCloseButton(
                onPressed: () => Navigator.of(sheet).maybePop(),
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);

/// Closes a sheet or a floating panel: a cross on a tinted circle, 44 to tap
/// on touch. The words are the platform's (`MaterialLocalizations`).
class HorizontCloseButton extends StatelessWidget {
  /// Creates the button.
  const HorizontCloseButton({required this.onPressed, super.key});

  /// Diameter of the circle on touch; the target around it is 44.
  static const double _circle = 30;

  /// Closes; null disables it.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = HorizontTheme.of(context);
    final c = theme.colors;
    return IconButton(
      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      icon: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: c.accentText.withValues(alpha: HzLifted.tintAlpha),
        ),
        child: SizedBox.square(
          dimension: theme.density == HorizontDensity.pointer
              ? HzSize.controlDesktop
              : _circle,
          child: Icon(
            HorizontSymbols.close,
            size: HzIconSize.row,
            color: onPressed == null ? c.textFaint : c.accentText,
          ),
        ),
      ),
    );
  }
}
