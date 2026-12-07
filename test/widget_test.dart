import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saha_olcu/calculations.dart';
import 'package:saha_olcu/main.dart';

void main() {
  test('matches concrete examples in Santiyem Metraj.xlsx', () {
    expect(
      concreteVolume(100, 100, 325, 1) + concreteVolume(100, 100, 400, 2),
      11.25,
    );
  });

  test('round column and shear wall with openings', () {
    expect(roundColumnVolume(50, 300, 2), closeTo(1.1780972450961724, 1e-9));
    // Perde 25×400×300, 1 adet, bir kapı 100×210 → boşluk düşülür
    final gross = concreteVolume(25, 400, 300, 1);
    final net = shearWallVolume(
      thickness: 25,
      length: 400,
      height: 300,
      units: 1,
      doorWidth: 100,
      doorHeight: 210,
      doorCount: 1,
    )!;
    expect(gross - net, closeTo(25 * 100 * 210 / 1000000, 1e-12));
    expect(
      shearWallVolume(
        thickness: 25,
        length: 100,
        height: 100,
        units: 1,
        doorWidth: 200,
        doorHeight: 200,
        doorCount: 1,
      ),
      isNull,
    );
  });

  test('matches steel and tahvil examples in Santiyem Metraj.xlsx', () {
    expect(steelWeight(26, 2, 2, 1), closeTo(16.672, 1e-9));
    expect(steelUnitMass(8), 0.395);
    expect(steelUnitMass(32), 6.313);
    final example = substitution(
      lengthMetres: 100,
      projectCount: 500,
      projectDiameter: 22,
      fieldDiameter: 24,
    );
    expect(example.fractionalCount, closeTo(420.1388888888889, 1e-8));
    expect(example.fieldSpacing, closeTo(23.80165289256198, 0.0001));
    expect(example.projectArea, closeTo(example.fieldArea, 1e-6));
  });

  test('wall with derz calculates bricks mortar and water', () {
    final wall = excelWallTakeoff(8.5, 500, 325, 1, 1)!;
    expect(wall.area, 16.25);
    expect(wall.bricks, closeTo(406.25, 1e-9));
    expect(wall.mortar, closeTo(0.134671875, 1e-9));
    expect(wall.mortar * ministryWaterPerMortar, closeTo(30.97453125, 1e-9));
    expect(excelWallTakeoff(12, 500, 325, 1, 1), isNull);
  });

  testWidgets('opens all four excel modules', (tester) async {
    await tester.pumpWidget(const SiteApp());
    for (final module in Module.values) {
      await tester.ensureVisible(find.text(module.title));
      await tester.tap(find.text(module.title));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, module.title), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('dikdortgen kolon volume', (tester) async {
    await tester.pumpWidget(const SiteApp());
    await tester.tap(find.text(Module.concrete.title));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    // İlk satır: Dikdörtgen kolon — En Boy Yükseklik Adet
    for (final (index, value) in ['40', '50', '300', '3'].indexed) {
      await tester.ensureVisible(fields.at(index));
      await tester.enterText(fields.at(index), value);
      await tester.pump();
    }
    expect(find.text('1,8 m³'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tuğla uses derz and shows brick count', (tester) async {
    final binding = tester.binding;
    await binding.setSurfaceSize(const Size(400, 1000));
    addTearDown(() => binding.setSurfaceSize(null));
    await tester.pumpWidget(const SiteApp());
    await tester.scrollUntilVisible(
      find.text(Module.wall.title),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text(Module.wall.title));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    for (final (index, value) in ['1', '1', '8.5', '500', '325'].indexed) {
      await tester.ensureVisible(fields.at(index));
      await tester.enterText(fields.at(index), value);
      await tester.pump();
    }
    expect(find.textContaining('406,25'), findsWidgets);
    expect(find.textContaining('Su'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
