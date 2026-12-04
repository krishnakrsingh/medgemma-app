import 'dart:math' as math;

class ClinicalCalculators {
  const ClinicalCalculators._();

  static double bmi({required double weightKg, required double heightCm}) {
    if (weightKg <= 0 || heightCm <= 0) {
      throw ArgumentError('Weight and height must be positive.');
    }
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  static double meanArterialPressure({
    required double systolic,
    required double diastolic,
  }) {
    if (systolic <= 0 || diastolic <= 0 || systolic < diastolic) {
      throw ArgumentError('Enter a valid blood pressure.');
    }
    return (systolic + 2 * diastolic) / 3;
  }

  static double egfr2021({
    required double creatinineMgDl,
    required int age,
    required bool female,
  }) {
    if (creatinineMgDl <= 0 || age <= 0) {
      throw ArgumentError('Creatinine and age must be positive.');
    }
    final k = female ? 0.7 : 0.9;
    final alpha = female ? -0.241 : -0.302;
    final ratio = creatinineMgDl / k;
    final sexFactor = female ? 1.012 : 1.0;
    return (142 *
            math.pow(_min(ratio, 1), alpha) *
            math.pow(_max(ratio, 1), -1.2) *
            math.pow(0.9938, age) *
            sexFactor)
        .toDouble();
  }

  static double convertUnit({
    required double value,
    required String from,
    required String to,
  }) {
    final key =
        '${from.toLowerCase().replaceAll(' ', '')}->${to.toLowerCase().replaceAll(' ', '')}';
    final factor = switch (key) {
      'kg->lb' => 2.2046226218,
      'lb->kg' => 1 / 2.2046226218,
      'cm->in' => 1 / 2.54,
      'in->cm' => 2.54,
      'c->f' => null,
      'f->c' => null,
      'mg/dl(glucose)->mmol/l' => 1 / 18.0182,
      'mmol/l(glucose)->mg/dl' => 18.0182,
      _ => null,
    };
    if (key == 'c->f') return value * 9 / 5 + 32;
    if (key == 'f->c') return (value - 32) * 5 / 9;
    if (factor == null) {
      throw ArgumentError('Unsupported or ambiguous unit conversion.');
    }
    return value * factor;
  }

  static double _min(double a, double b) => a < b ? a : b;
  static double _max(double a, double b) => a > b ? a : b;
}
