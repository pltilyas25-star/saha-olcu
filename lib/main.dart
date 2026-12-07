import 'package:material_ui/material_ui.dart';

import 'calculations.dart';

void main() => runApp(const SiteApp());

const ink = Color(0xff18262b);
const paper = Color(0xfff4f3ef);
const lime = Color(0xffd7ef83);

enum Module {
  concrete(
    'Beton metrajı',
    'Kolon, perde, kiriş, döşeme, temel',
    Color(0xffd3ddd9),
    Icons.view_in_ar_rounded,
  ),
  steel(
    'Donatı metrajı',
    'Benzer × Adet × Ø × Boy',
    Color(0xffd4def0),
    Icons.reorder_rounded,
  ),
  exchange(
    'Donatı tahvil tablosu',
    'Proje çapı → saha çapı',
    lime,
    Icons.swap_horiz_rounded,
  ),
  wall(
    'Tuğla duvar metrajı',
    'Derz gir → tuğla, harç, su',
    Color(0xffefd1bd),
    Icons.grid_view_rounded,
  );

  const Module(this.title, this.subtitle, this.color, this.icon);
  final String title, subtitle;
  final Color color;
  final IconData icon;
}

class SiteApp extends StatelessWidget {
  const SiteApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SahaÖlçü',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ink,
        primary: ink,
        surface: paper,
      ),
      scaffoldBackgroundColor: paper,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 13,
        ),
      ),
    ),
    home: const Home(),
  );
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 780),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: ink,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/icon/app_icon.png',
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'SahaÖlçü',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 37,
                        fontWeight: FontWeight.w800,
                        height: 1.05,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Şantiyem Metraj.xlsx formatında',
                      style: TextStyle(color: lime, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, box) {
                  final columns = box.maxWidth >= 320 ? 2 : 1;
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: columns,
                    mainAxisExtent: 220,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      for (final module in Module.values)
                        Material(
                          color: module.color,
                          borderRadius: BorderRadius.circular(24),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => CalculatorPage(module: module),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: CustomPaint(
                                            painter: MaterialIllustration(
                                              module,
                                            ),
                                          ),
                                        ),
                                        const Align(
                                          alignment: Alignment.topRight,
                                          child: Icon(
                                            Icons.arrow_outward_rounded,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    module.title,
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                      height: 1.1,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    module.subtitle,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class MaterialIllustration extends CustomPainter {
  MaterialIllustration(this.module);
  final Module module;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.width / 120).clamp(0.0, size.height / 90);
    canvas.save();
    canvas.translate(
      (size.width - 120 * scale) / 2,
      (size.height - 90 * scale) / 2,
    );
    canvas.scale(scale);
    final paint = Paint()..color = ink;
    switch (module) {
      case Module.concrete:
        void face(List<Offset> points, Color color) {
          paint.color = color;
          final path = Path()..addPolygon(points, true);
          canvas.drawPath(path, paint);
        }
        face(const [
          Offset(15, 31),
          Offset(58, 12),
          Offset(109, 31),
          Offset(66, 52),
        ], const Color(0xffeef3ef));
        face(const [
          Offset(15, 31),
          Offset(66, 52),
          Offset(66, 82),
          Offset(15, 62),
        ], const Color(0xff879e93));
        face(const [
          Offset(66, 52),
          Offset(109, 31),
          Offset(109, 61),
          Offset(66, 82),
        ], const Color(0xff47665b));
        paint.color = const Color(0xff637f74);
        for (var i = 0; i < 12; i++) {
          canvas.drawCircle(
            Offset(22 + i * 3.4, 43 + (i * 7 % 12) + i * 1.35),
            1.5,
            paint,
          );
        }
      case Module.steel:
      case Module.exchange:
        paint.strokeCap = StrokeCap.round;
        final bars = module == Module.steel ? 4 : 2;
        for (var i = 0; i < bars; i++) {
          final x = 18.0 + i * 12;
          final y = 72.0 + (i % 2) * 8;
          paint
            ..color = ink
            ..strokeWidth = 8;
          canvas.drawLine(Offset(x, y), Offset(x + 51, y - 55), paint);
          paint
            ..color = const Color(0xff8496a2)
            ..strokeWidth = 2;
          for (var rib = 1; rib < 8; rib++) {
            final dx = rib * 6.0;
            canvas.drawLine(
              Offset(x + dx - 3, y - dx - 2),
              Offset(x + dx + 3, y - dx + 2),
              paint,
            );
          }
        }
        if (module == Module.exchange) {
          paint
            ..color = ink
            ..strokeWidth = 3;
          canvas.drawLine(const Offset(66, 64), const Offset(106, 64), paint);
          canvas.drawLine(const Offset(97, 55), const Offset(106, 64), paint);
          canvas.drawLine(const Offset(97, 73), const Offset(106, 64), paint);
        }
      case Module.wall:
        for (var row = 0; row < 3; row++) {
          for (var col = 0; col < 3; col++) {
            final x = 6.0 + col * 31 + (row % 2) * 14;
            final y = 17.0 + row * 21;
            paint.color = (row + col).isEven
                ? const Color(0xffad4f34)
                : const Color(0xffcc7252);
            canvas.drawRRect(
              RRect.fromRectAndRadius(
                Rect.fromLTWH(x, y, 28, 17),
                const Radius.circular(3),
              ),
              paint,
            );
            paint.color = const Color(0xffedaa8c);
            canvas.drawRect(Rect.fromLTWH(x + 4, y + 3, 20, 2), paint);
          }
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(MaterialIllustration oldDelegate) =>
      oldDelegate.module != module;
}

class Entry {
  Entry(this.type, this.fields) : values = List.filled(fields.length, '');
  String type;
  final List<String> fields, values;
  bool get started => values.any((value) => value.trim().isNotEmpty);
  double? number(int i) => positive(values[i]);
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.module});
  final Module module;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late final List<Entry> rows;
  final exchange = List.filled(5, '');
  /// Ortak derz aralığı (cm). Varsayılan 1 cm.
  String jointText = '1';
  /// TS 500 / Betonarme İşleri GTS terimleri.
  static const concreteTypes = [
    'Dikdörtgen kolon',
    'Yuvarlak kolon',
    'Perde',
    'Kiriş',
    'Döşeme',
    'Temel',
  ];
  Module get module => widget.module;

  @override
  void initState() {
    super.initState();
    rows = module == Module.concrete
        ? [
            newRow('Dikdörtgen kolon'),
            newRow('Perde'),
            newRow('Döşeme'),
          ]
        : [newRow('')];
  }

  Entry newRow([String type = '']) => Entry(type, switch (module) {
    Module.concrete => switch (type) {
      'Yuvarlak kolon' => ['Çap', 'Yükseklik', 'Adet'],
      'Perde' => [
        'Kalınlık',
        'Uzunluk',
        'Yükseklik',
        'Adet',
        'Kapı en',
        'Kapı h',
        'Kapı adet',
        'Pencere en',
        'Pencere h',
        'Pencere adet',
      ],
      'Döşeme' => ['En', 'Boy', 'Kalınlık', 'Adet'],
      'Kiriş' => ['Genişlik', 'Boy', 'Yükseklik', 'Adet'],
      _ => ['En', 'Boy', 'Yükseklik', 'Adet'], // dikdörtgen kolon / temel
    },
    Module.steel => ['Benzer', 'Demir adedi', 'Çap', 'Demir uzunluğu'],
    Module.wall => ['Adet', 'En', 'Boy', 'Yükseklik'],
    Module.exchange => [],
  });

  String format(num n, [int decimals = 2]) => n
      .toStringAsFixed(decimals)
      .replaceFirst(RegExp(r'\.?0+$'), '')
      .replaceAll('.', ',');

  String rowLabel(int index) => switch (module) {
    Module.concrete => 'Satır ${index + 1}',
    Module.steel => 'Donatı ${index + 1}',
    Module.wall => 'Duvar ${index + 1}',
    Module.exchange => '',
  };

  bool isOpeningField(String field) =>
      field.startsWith('Kapı') || field.startsWith('Pencere');

  String fieldUnit(String field) {
    if (field == 'Adet' ||
        field == 'Benzer' ||
        field == 'Demir adedi' ||
        field == 'Kapı adet' ||
        field == 'Pencere adet') {
      return '';
    }
    if (module == Module.steel && field == 'Çap') return 'mm';
    if (field == 'Demir uzunluğu') return 'm';
    return 'cm';
  }

  Widget input(
    String label,
    String unit,
    String value,
    ValueChanged<String> change, {
    bool integer = false,
    bool optional = false,
  }) => TextFormField(
    initialValue: value,
    keyboardType: TextInputType.numberWithOptions(decimal: !integer),
    autovalidateMode: AutovalidateMode.onUserInteraction,
    validator: (text) {
      if (text == null || text.trim().isEmpty) return null;
      if (optional && integer) {
        final n = int.tryParse(text.trim());
        return n == null || n < 0 || n > 100000000 ? 'Geçersiz' : null;
      }
      if (optional) {
        final n = double.tryParse(text.trim().replaceAll(',', '.'));
        return n == null || !n.isFinite || n < 0 || n > 100000000
            ? 'Geçersiz'
            : null;
      }
      final num? parsed = integer ? count(text) : positive(text);
      return parsed == null || parsed > 100000000 ? 'Geçersiz' : null;
    },
    onChanged: (value) => setState(() => change(value)),
    decoration: InputDecoration(
      labelText: label,
      suffixText: unit,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      floatingLabelStyle: const TextStyle(fontSize: 13),
    ),
  );

  double? optionalDim(String text) {
    if (text.trim().isEmpty) return 0;
    final value = double.tryParse(text.trim().replaceAll(',', '.'));
    return value != null && value.isFinite && value >= 0 && value <= 100000000
        ? value
        : null;
  }

  int? optionalCount(String text) {
    if (text.trim().isEmpty) return 0;
    final value = int.tryParse(text.trim());
    return value != null && value >= 0 && value <= 100000000 ? value : null;
  }

  /// Betonarme eleman hacmi (cm → m³). Perdede kapı/pencere düşülür.
  double? volume(Entry row) {
    switch (row.type) {
      case 'Yuvarlak kolon':
        final d = row.number(0);
        final h = row.number(1);
        final n = count(row.values[2]);
        if (d == null || h == null || n == null) return null;
        return roundColumnVolume(d, h, n);
      case 'Perde':
        final t = row.number(0);
        final l = row.number(1);
        final h = row.number(2);
        final n = count(row.values[3]);
        final doorW = optionalDim(row.values[4]);
        final doorH = optionalDim(row.values[5]);
        final doorN = optionalCount(row.values[6]);
        final winW = optionalDim(row.values[7]);
        final winH = optionalDim(row.values[8]);
        final winN = optionalCount(row.values[9]);
        if (t == null ||
            l == null ||
            h == null ||
            n == null ||
            doorW == null ||
            doorH == null ||
            doorN == null ||
            winW == null ||
            winH == null ||
            winN == null) {
          return null;
        }
        return shearWallVolume(
          thickness: t,
          length: l,
          height: h,
          units: n,
          doorWidth: doorW,
          doorHeight: doorH,
          doorCount: doorN,
          windowWidth: winW,
          windowHeight: winH,
          windowCount: winN,
        );
      default:
        final a = row.number(0);
        final b = row.number(1);
        final c = row.number(2);
        final n = count(row.values[3]);
        if (a == null || b == null || c == null || n == null) return null;
        return concreteVolume(a, b, c, n);
    }
  }

  /// Excel: Benzer × Demir Adedi × Demir uzunluğu × birim ağırlık(Ø)
  double? weight(Entry row) {
    final similar = row.values[0].trim().isEmpty ? 1 : count(row.values[0]);
    final units = count(row.values[1]);
    final diameter = row.number(2);
    final length = row.number(3);
    if (similar == null || units == null || diameter == null || length == null) {
      return null;
    }
    return steelWeight(diameter, length, units, similar);
  }

  double? get jointCm => positive(jointText);

  /// Excel kalınlıkları + girilen derz → alan, tuğla, harç.
  ({double area, double bricks, double mortar})? wall(Entry row) {
    final units = count(row.values[0]);
    final thickness = row.number(1);
    final length = row.number(2);
    final height = row.number(3);
    final joint = jointCm;
    if (units == null ||
        thickness == null ||
        length == null ||
        height == null ||
        joint == null) {
      return null;
    }
    return excelWallTakeoff(thickness, length, height, units, joint);
  }

  String incompleteHint(Entry row) {
    if (module == Module.wall &&
        row.values.every((v) => v.trim().isNotEmpty) &&
        wall(row) == null) {
      if (jointCm == null) return 'Geçerli bir derz aralığı girin';
      return 'En yalnızca 8,5 / 13,5 / 19 cm olabilir';
    }
    if (module == Module.concrete &&
        row.type == 'Perde' &&
        row.values.take(4).every((v) => v.trim().isNotEmpty) &&
        volume(row) == null) {
      return 'Boşluklar perde hacminden büyük olamaz';
    }
    return 'Girdileri tamamlayın';
  }

  String rowResult(Entry row) {
    final result = switch (module) {
      Module.concrete =>
        volume(row) == null ? null : '${format(volume(row)!, 3)} m³',
      Module.steel => weight(row) == null
          ? null
          : '${format(weight(row)!)} kg · Ø${format(row.number(2)!)} · ${format(steelUnitMass(row.number(2)!), 3)} kg/m',
      Module.wall => wall(row) == null
          ? null
          : '${format(wall(row)!.area)} m² · ${format(wall(row)!.bricks, 3)} tuğla',
      Module.exchange => null,
    };
    return result ?? (row.started ? incompleteHint(row) : '—');
  }

  Widget summary(String title, List<String> lines) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: ink,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: lime,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        for (final line in lines)
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Text(
              line,
              style: const TextStyle(color: Colors.white, fontSize: 17),
            ),
          ),
      ],
    ),
  );

  Widget fieldGroup(
    List<(String, String)> fields,
    List<String> state, {
    Set<int> integers = const {},
  }) => LayoutBuilder(
    builder: (context, box) {
      final columns = box.maxWidth >= 540
          ? 3
          : box.maxWidth >= 290
          ? 2
          : 1;
      return Wrap(
        spacing: 10,
        runSpacing: 12,
        children: [
          for (var i = 0; i < fields.length; i++)
            SizedBox(
              width: (box.maxWidth - 10 * (columns - 1)) / columns,
              child: input(
                fields[i].$1,
                fields[i].$2,
                state[i],
                (v) => state[i] = v,
                integer: integers.contains(i),
              ),
            ),
        ],
      );
    },
  );

  Widget help(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(text, style: const TextStyle(height: 1.35)),
  );

  Widget rowCard(Entry row, int index) => Card(
    key: ValueKey((row, row.type)),
    margin: const EdgeInsets.only(bottom: 10),
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: module == Module.concrete
                    ? DropdownButton<String>(
                        isExpanded: true,
                        value: row.type,
                        items: [
                          for (final type in concreteTypes)
                            DropdownMenuItem(value: type, child: Text(type)),
                        ],
                        onChanged: (value) {
                          if (value == null || value == row.type) return;
                          setState(() {
                            final replacement = newRow(value);
                            for (
                              var i = 0;
                              i < replacement.fields.length;
                              i++
                            ) {
                              final oldIndex = row.fields.indexOf(
                                replacement.fields[i],
                              );
                              if (oldIndex >= 0) {
                                replacement.values[i] = row.values[oldIndex];
                              }
                            }
                            rows[index] = replacement;
                          });
                        },
                      )
                    : Text(
                        rowLabel(index),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
              IconButton(
                tooltip: 'Satırı sil',
                icon: const Icon(Icons.close_rounded),
                onPressed: rows.length == 1
                    ? null
                    : () => setState(() => rows.remove(row)),
              ),
            ],
          ),
          if (row.type == 'Perde')
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Kapı/pencere boşlukları opsiyonel; boş bırakılırsa 0 sayılır ve hacimden düşülür.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          LayoutBuilder(
            builder: (context, box) {
              final fields = List.generate(row.fields.length, (i) => i);
              final minW = row.type == 'Perde' ? 78.0 : 86.0;
              final cellWidth =
                  (box.maxWidth - 8 * (fields.length - 1)) / fields.length;
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final i in fields)
                      Padding(
                        padding: EdgeInsets.only(
                          right: i == fields.last ? 0 : 8,
                        ),
                        child: SizedBox(
                          width: cellWidth.clamp(minW, double.infinity),
                          child: input(
                            row.fields[i],
                            fieldUnit(row.fields[i]),
                            row.values[i],
                            (value) => row.values[i] = value,
                            integer:
                                row.fields[i] == 'Adet' ||
                                row.fields[i] == 'Benzer' ||
                                row.fields[i] == 'Demir adedi' ||
                                row.fields[i] == 'Kapı adet' ||
                                row.fields[i] == 'Pencere adet',
                            optional: isOpeningField(row.fields[i]),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 9),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              rowResult(row),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ),
  );

  List<Widget> concreteSummary() {
    final total = rows
        .map(volume)
        .whereType<double>()
        .fold(0.0, (sum, value) => sum + value);
    return [
      summary('Toplam beton metrajı (V)', ['${format(total, 3)} m³']),
    ];
  }

  Widget steelSummary() {
    final totals = <double, double>{};
    for (final row in rows) {
      final kg = weight(row);
      if (kg == null) continue;
      totals.update(
        row.number(2)!,
        (value) => value + kg,
        ifAbsent: () => kg,
      );
    }
    final total = totals.values.fold(0.0, (sum, kg) => sum + kg);
    return summary('Toplam donatı', [
      '${format(total)} kg',
      for (final d in totals.keys.toList()..sort())
        'Ø${format(d)} · ${format(totals[d]!)} kg',
    ]);
  }

  Widget wallSummary() {
    final byThickness = <double, double>{};
    var area = 0.0;
    var bricks = 0.0;
    var mortar = 0.0;
    for (final row in rows) {
      final result = wall(row);
      if (result == null) continue;
      area += result.area;
      bricks += result.bricks;
      mortar += result.mortar;
      byThickness.update(
        row.number(1)!,
        (n) => n + result.bricks,
        ifAbsent: () => result.bricks,
      );
    }
    final sand = mortar * ministrySandPerMortar;
    final cementKg = mortar * ministryCementPerMortar;
    final waterM3 = mortar * ministryWaterPerMortarM3;
    final waterL = mortar * ministryWaterPerMortar;
    return summary('Toplam tuğla ve harç (YFK 19.100.2505)', [
      'Duvar metrajı (A) · ${format(area)} m²',
      'Tuğla · ${format(bricks, 3)} adet · sipariş ${bricks.ceil()}',
      for (final thickness in byThickness.keys.toList()..sort())
        '${format(thickness)} cm · ${format(byThickness[thickness]!, 3)} tuğla',
      'Harç · ${format(mortar, 3)} m³',
      'Kum · ${format(sand, 3)} m³ (1,00 m³ / m³ harç)',
      'Çimento · ${format(cementKg)} kg · ${format(cementKg / 50, 3)} torba · sipariş ${(cementKg / 50).ceil()}',
      'Su · ${format(waterL)} L · ${format(waterM3, 3)} m³ (0,23 m³ / m³ harç)',
    ]);
  }

  List<Widget> exchangeContent() {
    final length = positive(exchange[0]);
    final n = count(exchange[1]);
    final d = positive(exchange[2]);
    final spacing = positive(exchange[3]);
    final replacement = positive(exchange[4]);
    final result =
        length == null || n == null || d == null || replacement == null
        ? null
        : substitution(
            lengthMetres: length,
            projectCount: n,
            projectDiameter: d,
            fieldDiameter: replacement,
          );
    return [
      help(
        'Excel Donatı Tahvil Tablosu: önce proje bilgilerini, sonra sahada kullanılmak istenilen çapı girin.',
      ),
      const Text(
        'Proje bilgileri',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 10),
      fieldGroup(
        const [
          ('Kullanılan mesafe', 'm'),
          ('Adet', ''),
          ('Çap', 'mm'),
          ('Aralık', 'cm'),
        ],
        exchange,
        integers: const {1},
      ),
      const SizedBox(height: 18),
      const Text(
        'Sahada kullanılmak istenilen donatı',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 10),
      input('Çap', 'mm', exchange[4], (v) => exchange[4] = v),
      const SizedBox(height: 15),
      if (result != null)
        summary('Tahvil sonucu', [
          'Proje As · ${format(result.projectArea)} mm²',
          if (spacing != null) 'Proje aralığı · Ø / ${format(spacing)} cm',
          'Saha adedi · ${format(result.fractionalCount, 3)}',
          'Saha aralığı · ${format(result.fieldSpacing, 3)} cm',
          'Saha As′ · ${format(result.fieldArea)} mm²',
        ]),
    ];
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(module.title),
      backgroundColor: module.color,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: Icon(module.icon),
        ),
      ],
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 790),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (module == Module.exchange)
                ...exchangeContent()
              else ...[
                help(switch (module) {
                  Module.concrete =>
                    'TS 500 / Betonarme İşleri GTS terimleri: dikdörtgen kolon, yuvarlak kolon (π·r²·h), perde (kapı/pencere düşülür), kiriş, döşeme, temel. Ölçüler cm; sonuç m³.',
                  Module.steel =>
                    'Excel Donatı Metrajı: Benzer, Demir adedi, Çap (Ø mm) ve Demir uzunluğu (m). Ağırlık = Benzer × Adet × Boy × birim ağırlık.',
                  Module.wall =>
                    'Adet, En (8,5 / 13,5 / 19), Boy, Yükseklik ve derz girin. Tuğla adedi derzli modülden; harç/kum/çimento/su YFK 19.100.2505’e göredir (1 m³ harç → 1 m³ kum, 300 kg çimento, 0,23 m³ su).',
                  Module.exchange => '',
                }),
                if (module == Module.wall) ...[
                  input(
                    'Derz aralığı',
                    'cm',
                    jointText,
                    (value) => jointText = value,
                  ),
                  const SizedBox(height: 14),
                ],
                for (var i = 0; i < rows.length; i++) rowCard(rows[i], i),
                OutlinedButton.icon(
                  onPressed: () => setState(
                    () => rows.add(
                      newRow(
                        module == Module.concrete
                            ? 'Dikdörtgen kolon'
                            : '',
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Satır ekle'),
                ),
                const SizedBox(height: 14),
                if (rows.any(
                  (row) => row.started && rowResult(row) == incompleteHint(row),
                ))
                  const Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Text(
                      'Özete yalnızca tamamlanan satırlar dahil edilir.',
                    ),
                  ),
                if (module == Module.concrete) ...concreteSummary(),
                if (module == Module.steel) steelSummary(),
                if (module == Module.wall) wallSummary(),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
