import 'package:material_ui/material_ui.dart';

import '../colors.dart';
import '../horizont_theme.dart';
import '../tokens.g.dart';

/// A rounded rectangle that lifts off the page: a wide soft shadow and a
/// thin one close below, the form of [HorizontStyle.lifted].
///
/// The shadow belongs to the shape instead of a `BoxShadow`, so it works in
/// a `ShapeDecoration` and in the component themes alike. It is drawn only
/// outside the shape: a translucent fill stays clean. A `Material` that
/// clips would cut it off; use [HorizontCard] there.
class HorizontLiftedBorder extends RoundedRectangleBorder {
  /// Creates the shape; [side] is drawn on top of the shadow.
  const HorizontLiftedBorder({super.side, super.borderRadius});

  /// Offset downwards, sigma and opacity of black.
  static const _shadows = [
    (HzLifted.ambientY, HzLifted.ambientSigma, HzLifted.ambientAlpha),
    (HzLifted.contactY, HzLifted.contactSigma, HzLifted.contactAlpha),
  ];

  /// How far the shadow reaches beyond the shape: three sigma and the offset.
  static const _reach = HzLifted.ambientSigma * 3 + HzLifted.ambientY;

  @override
  HorizontLiftedBorder copyWith({
    BorderSide? side,
    BorderRadiusGeometry? borderRadius,
  }) => HorizontLiftedBorder(
    side: side ?? this.side,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  @override
  HorizontLiftedBorder scale(double t) =>
      HorizontLiftedBorder(side: side.scale(t), borderRadius: borderRadius * t);

  // Between two lifted shapes (selection, alarm) the shadow stays during the
  // animation.
  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) =>
      a is HorizontLiftedBorder ? _lerp(a, this, t) : super.lerpFrom(a, t);

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) =>
      b is HorizontLiftedBorder ? _lerp(this, b, t) : super.lerpTo(b, t);

  static HorizontLiftedBorder _lerp(
    HorizontLiftedBorder a,
    HorizontLiftedBorder b,
    double t,
  ) => HorizontLiftedBorder(
    side: BorderSide.lerp(a.side, b.side, t),
    borderRadius: BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t)!,
  );

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final shape = borderRadius.resolve(textDirection).toRRect(rect);
    canvas
      ..save()
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(rect.inflate(_reach))
          ..addRRect(shape),
      );
    for (final (dy, sigma, alpha) in _shadows) {
      canvas.drawRRect(
        shape.shift(Offset(0, dy)),
        Paint()
          ..color = Colors.black.withValues(alpha: alpha)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma),
      );
    }
    canvas.restore();
    super.paint(canvas, rect, textDirection: textDirection);
  }
}

/// The edge of a lifted surface without a meaning of its own: none by day, a
/// hairline at night, where a shadow hardly shows, and a strong one with the
/// system's "increase contrast" ([highContrast]).
BorderSide horizontLiftedEdge(
  HorizontColors colors,
  Brightness brightness, {
  bool highContrast = false,
}) => switch (brightness) {
  _ when highContrast => BorderSide(
    color: colors.lineStrong,
    width: HzLine.hairline,
  ),
  Brightness.dark => BorderSide(color: colors.line, width: HzLine.hairline),
  Brightness.light => BorderSide.none,
};

/// Corner radius of a free-standing card in the style of [theme]: 10, soft
/// 14, lifted 20.
BorderRadius horizontCardRadius(HorizontTheme theme) => BorderRadius.all(
  Radius.circular(switch (theme.style) {
    HorizontStyle.standard => HzRadius.r10,
    HorizontStyle.soft => HzSoft.card,
    HorizontStyle.lifted => HzLifted.card,
  }),
);

/// The shape of a card, tile or floating panel in the style of the theme:
/// outlined, or lifted by a shadow ([HorizontLiftedBorder]). For a
/// `ShapeDecoration`; a card with ink is a [HorizontCard].
///
/// [mark] draws a line that means something (alarm, focus of a diagram),
/// [markWidth] wide. [selected] draws the accent line in the standard style.
/// Soft and lifted cards only take the tint; since that alone is too faint
/// for the system's "increase contrast", a lifted card gets the line there.
RoundedRectangleBorder horizontCardShape(
  BuildContext context, {
  BorderRadius? radius,
  bool selected = false,
  Color? mark,
  double markWidth = HzLine.selection,
}) {
  final theme = HorizontTheme.of(context);
  final c = theme.colors;
  final corners = radius ?? horizontCardRadius(theme);
  final contrast = theme.lifted && MediaQuery.highContrastOf(context);
  final side = switch (theme.style) {
    _ when mark != null => BorderSide(color: mark, width: markWidth),
    _ when selected && (contrast || !theme.soft) => BorderSide(
      color: c.accent,
      width: HzLine.selection,
    ),
    HorizontStyle.standard => BorderSide(
      color: c.lineStrong,
      width: HzLine.hairline,
    ),
    HorizontStyle.soft => BorderSide(color: c.line, width: HzLine.hairline),
    HorizontStyle.lifted => horizontLiftedEdge(
      c,
      theme.brightness,
      highContrast: contrast,
    ),
  };
  return theme.lifted
      ? HorizontLiftedBorder(borderRadius: corners, side: side)
      : RoundedRectangleBorder(borderRadius: corners, side: side);
}

/// A card in the style of the theme ([horizontCardShape]): `surface`, its
/// content and the ink of its rows clipped to the corners, in the lifted
/// style with the shadow around it. Use it instead of `Card`, whose clip
/// would cut the shadow off. Brings no padding.
///
/// Use cards sparingly: a list is one card with hairlines, not a card per
/// row. An ancestor that clips (a `ListView`, a `ClipRect`) cuts the shadow
/// too, so leave room beside and below the card.
///
/// ```dart
/// HorizontCard(
///   child: Column(children: [
///     for (final (i, row) in rows.indexed) ...[if (i > 0) const Divider(), row],
///   ]),
/// )
/// ```
class HorizontCard extends StatelessWidget {
  /// Creates a card around [child].
  const HorizontCard({
    required this.child,
    this.color,
    this.radius,
    this.selected = false,
    this.mark,
    super.key,
  });

  /// The content.
  final Widget child;

  /// The ground; by default `surface`, `accent-tint` when [selected].
  final Color? color;

  /// The corners; by default [horizontCardRadius].
  final BorderRadius? radius;

  /// Whether it is chosen. Say so to screen readers as well, or use
  /// `HorizontSelectableCard`.
  final bool selected;

  /// A line that means something, e.g. `critical` for an alarm.
  final Color? mark;

  @override
  Widget build(BuildContext context) {
    final c = HorizontTheme.of(context).colors;
    final shape = horizontCardShape(
      context,
      radius: radius,
      selected: selected,
      mark: mark,
    );
    final material = Material(
      color: color ?? (selected ? c.accentTint : c.surface),
      shape: RoundedRectangleBorder(
        borderRadius: shape.borderRadius,
        side: shape.side,
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
    if (shape is! HorizontLiftedBorder) return material;
    return DecoratedBox(
      // The shadow alone, outside of what the Material clips.
      decoration: ShapeDecoration(
        shape: HorizontLiftedBorder(borderRadius: shape.borderRadius),
      ),
      child: material,
    );
  }
}
