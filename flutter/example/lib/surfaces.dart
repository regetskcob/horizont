import 'package:horizont/horizont.dart';
import 'package:material_ui/material_ui.dart';

/// Cards, buttons and a sheet: what the styles draw differently.
class Surfaces extends StatefulWidget {
  const Surfaces({super.key});

  @override
  State<Surfaces> createState() => _SurfacesState();
}

class _SurfacesState extends State<Surfaces> {
  int _bin = 0;

  static const _bins = ['Restmüll', 'Altpapier'];

  void _openSheet() => showHorizontSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (context) => const Padding(
      padding: EdgeInsets.fromLTRB(HzSpace.s16, 0, HzSpace.s16, HzSpace.s32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          HorizontSectionHeader(
            'Ortsteile',
            count: 3,
            padding: EdgeInsets.only(bottom: HzSpace.s8),
          ),
          _Rows(['Altkalkar', 'Grieth', 'Wissel']),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const HorizontTitle(kennung: 'Kalkar', title: 'Flächen'),
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(
        HzSpace.s16,
        0,
        HzSpace.s16,
        HzSpace.s32,
      ),
      children: [
        const HorizontSectionHeader(
          'Termine',
          count: 3,
          padding: EdgeInsets.symmetric(vertical: HzSpace.s8),
        ),
        const _Rows(['Wochenmarkt', 'Ratssitzung', 'Martinszug']),
        const HorizontSectionHeader(
          'Abfuhr',
          padding: EdgeInsets.only(top: HzSpace.s24, bottom: HzSpace.s8),
        ),
        for (final (i, bin) in _bins.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: HzSpace.s12),
            child: HorizontSelectableCard(
              selected: i == _bin,
              onTap: () => setState(() => _bin = i),
              padding: const EdgeInsets.all(HzSpace.s16),
              child: SizedBox(width: double.infinity, child: Text(bin)),
            ),
          ),
        const HorizontNotice(
          HorizontStatus.warning,
          child: Text('Die Abfuhr verschiebt sich um einen Tag.'),
        ),
        const SizedBox(height: HzSpace.s16),
        HorizontField(
          label: 'Straße',
          child: TextField(
            style: HorizontTheme.of(context).field,
            decoration: const InputDecoration(hintText: 'Markt 20'),
          ),
        ),
        const SizedBox(height: HzSpace.s16),
        Wrap(
          spacing: HzSpace.s8,
          runSpacing: HzSpace.s8,
          children: [
            FilledButton(onPressed: () {}, child: const Text('Speichern')),
            OutlinedButton(
              onPressed: _openSheet,
              child: const Text('Ortsteil wählen'),
            ),
            const OutlinedButton(onPressed: null, child: Text('Gesperrt')),
          ],
        ),
      ],
    ),
  );
}

class _Rows extends StatelessWidget {
  const _Rows(this.names);

  final List<String> names;

  @override
  Widget build(BuildContext context) => HorizontCard(
    child: Column(
      children: [
        for (final (i, name) in names.indexed) ...[
          if (i > 0) const Divider(),
          ListTile(title: Text(name), onTap: () {}),
        ],
      ],
    ),
  );
}
