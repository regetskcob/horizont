import 'package:flutter/foundation.dart';
import 'package:horizont/horizont.dart';
import 'package:material_ui/material_ui.dart';

import 'showcase.dart';
import 'surfaces.dart';

void main() {
  registerHorizontLicenses();
  runApp(const ExampleApp());
}

/// Switches product, brightness, density, style and screen from the top of
/// the window.
class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  HorizontProduct _product = HorizontProduct.jagdaufseher;
  ThemeMode _mode = ThemeMode.light;
  HorizontDensity _density = HorizontDensity.forPlatform(defaultTargetPlatform);
  HorizontStyle _style = HorizontStyle.soft;
  bool _surfaces = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Horizont',
      debugShowCheckedModeBanner: false,
      themeMode: _mode,
      themeAnimationStyle: AnimationStyle.noAnimation,
      theme: buildHorizontTheme(
        _product,
        Brightness.light,
        density: _density,
        style: _style,
      ),
      darkTheme: buildHorizontTheme(
        _product,
        Brightness.dark,
        density: _density,
        style: _style,
      ),
      home: Builder(
        builder: (context) {
          final c = HorizontTheme.of(context).colors;
          return Column(
            children: [
              Material(
                color: c.sunken,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(HzSpace.s8),
                    child: Wrap(
                      spacing: HzSpace.s8,
                      runSpacing: HzSpace.s8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SegmentedButton<HorizontProduct>(
                          segments: [
                            for (final p in HorizontProduct.values)
                              ButtonSegment(
                                value: p,
                                label: Text(p.displayName),
                              ),
                          ],
                          selected: {_product},
                          showSelectedIcon: false,
                          onSelectionChanged: (s) =>
                              setState(() => _product = s.first),
                        ),
                        SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Hell'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Dunkel'),
                            ),
                          ],
                          selected: {_mode},
                          showSelectedIcon: false,
                          onSelectionChanged: (s) =>
                              setState(() => _mode = s.first),
                        ),
                        SegmentedButton<HorizontDensity>(
                          segments: const [
                            ButtonSegment(
                              value: HorizontDensity.touch,
                              label: Text('Touch'),
                            ),
                            ButtonSegment(
                              value: HorizontDensity.pointer,
                              label: Text('Zeiger'),
                            ),
                          ],
                          selected: {_density},
                          showSelectedIcon: false,
                          onSelectionChanged: (s) =>
                              setState(() => _density = s.first),
                        ),
                        SegmentedButton<HorizontStyle>(
                          segments: const [
                            ButtonSegment(
                              value: HorizontStyle.standard,
                              label: Text('Standard'),
                            ),
                            ButtonSegment(
                              value: HorizontStyle.soft,
                              label: Text('Weich'),
                            ),
                            ButtonSegment(
                              value: HorizontStyle.lifted,
                              label: Text('Gehoben'),
                            ),
                          ],
                          selected: {_style},
                          showSelectedIcon: false,
                          onSelectionChanged: (s) =>
                              setState(() => _style = s.first),
                        ),
                        SegmentedButton<bool>(
                          segments: const [
                            ButtonSegment(
                              value: false,
                              label: Text('Bildschirm'),
                            ),
                            ButtonSegment(value: true, label: Text('Flächen')),
                          ],
                          selected: {_surfaces},
                          showSelectedIcon: false,
                          onSelectionChanged: (s) =>
                              setState(() => _surfaces = s.first),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(child: _surfaces ? const Surfaces() : const Showcase()),
            ],
          );
        },
      ),
    );
  }
}
