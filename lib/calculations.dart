import 'dart:math' as math;

double? positive(String text) {
  final value = double.tryParse(text.trim().replaceAll(',', '.'));
  return value != null && value.isFinite && value > 0 && value <= 100000000
      ? value
      : null;
}

int? count(String text) {
  final value = int.tryParse(text.trim());
  return value != null && value > 0 && value <= 100000000 ? value : null;
}

/// Dikdörtgen prizma: (Adet × En × Boy × Yükseklik) / 1_000_000
double concreteVolume(double width, double length, double height, int units) =>
    units * width * length * height / 1000000;

double barArea(double diameter) => math.pi * diameter * diameter / 4;

/// Yuvarlak kolon: π × (çap/2)² × yükseklik × adet (cm → m³)
double roundColumnVolume(double diameter, double height, int units) =>
    barArea(diameter) * height * units / 1000000;

/// Perde: brüt hacim − kapı/pencere boşlukları (boşluklar perde kalınlığında).
/// Kaynak yaklaşımı: TS 500 / Betonarme İşleri GTS — perdelerde boşluklar düşülür.
double? shearWallVolume({
  required double thickness,
  required double length,
  required double height,
  required int units,
  double doorWidth = 0,
  double doorHeight = 0,
  int doorCount = 0,
  double windowWidth = 0,
  double windowHeight = 0,
  int windowCount = 0,
}) {
  if (thickness <= 0 || length <= 0 || height <= 0 || units < 1) return null;
  final gross = thickness * length * height * units;
  final openings =
      thickness *
      (doorWidth * doorHeight * doorCount +
          windowWidth * windowHeight * windowCount) *
      units;
  if (openings < 0 || openings > gross) return null;
  return (gross - openings) / 1000000;
}

/// Şantiyem Metraj.xlsx Donatı Metrajı birim ağırlıkları (kg/m).
const officialSteelMasses = <int, double>{
  8: 0.395,
  10: 0.617,
  12: 0.888,
  14: 1.208,
  16: 1.578,
  18: 1.998,
  20: 2.466,
  22: 2.984,
  24: 3.551,
  26: 4.168,
  28: 4.834,
  30: 5.549,
  32: 6.313,
};

double steelUnitMass(double diameter) =>
    (diameter == diameter.truncate()
        ? officialSteelMasses[diameter.toInt()]
        : null) ??
    barArea(diameter) * 0.00785;

/// Excel: Benzer × Demir Adedi × Demir uzunluğu × birim ağırlık
double steelWeight(
  double diameter,
  double length,
  int units, [
  int similar = 1,
]) => steelUnitMass(diameter) * length * units * similar;

/// Excel Donatı Tahvil Tablosu.
({
  double projectArea,
  double fieldArea,
  double fractionalCount,
  double fieldSpacing,
})
substitution({
  required double lengthMetres,
  required int projectCount,
  required double projectDiameter,
  required double fieldDiameter,
}) {
  final fractionalCount =
      projectDiameter *
      projectDiameter *
      projectCount /
      (fieldDiameter * fieldDiameter);
  return (
    projectArea: barArea(projectDiameter) * projectCount,
    fieldArea: barArea(fieldDiameter) * fractionalCount,
    fractionalCount: fractionalCount,
    fieldSpacing: lengthMetres / fractionalCount * 100,
  );
}

/// ÇŞB / YFK poz 19.100.2505 — 300 kg çimento dozlu harç (1 m³ harç).
/// Kaynak: İnşaat Birim Fiyat Analizleri (webdosya.csb.gov.tr / yfk.csb.gov.tr)
/// Kum 1,00 m³ · Çimento 0,30 ton (300 kg) · Su 0,23 m³ (230 L).
const ministrySandPerMortar = 1.0; // m³
const ministryCementPerMortar = 300.0; // kg
const ministryWaterPerMortarM3 = 0.23; // m³
const ministryWaterPerMortar = ministryWaterPerMortarM3 * 1000; // L

/// Excel duvar kalınlıkları (8,5 / 13,5 → 19×19 cm; 19 → 19×13,5 cm)
/// + girilen derz: tuğla adedi ve harç derzli modülden hesaplanır.
({double area, double bricks, double mortar})? excelWallTakeoff(
  double thickness,
  double length,
  double height,
  int units,
  double joint,
) {
  final faceCm = switch (thickness) {
    8.5 || 13.5 => (19.0, 19.0),
    19 => (19.0, 13.5),
    _ => null,
  };
  if (faceCm == null || joint <= 0) return null;
  final area = length * height * units / 10000;
  final module = (faceCm.$1 + joint) * (faceCm.$2 + joint);
  final bricks = length * height * units / module;
  final brickFraction = faceCm.$1 * faceCm.$2 / module;
  final mortar = area * thickness / 100 * (1 - brickFraction);
  return (area: area, bricks: bricks, mortar: mortar);
}
