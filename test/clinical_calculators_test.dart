import 'package:flutter_test/flutter_test.dart';
import 'package:med_vault/core/clinical_calculators.dart';

void main() {
  test('BMI and mean arterial pressure use deterministic formulas', () {
    expect(
      ClinicalCalculators.bmi(weightKg: 70, heightCm: 175),
      closeTo(22.86, 0.01),
    );
    expect(
      ClinicalCalculators.meanArterialPressure(systolic: 120, diastolic: 80),
      closeTo(93.333, 0.01),
    );
  });

  test('unit conversion is deterministic and rejects ambiguous pairs', () {
    expect(
      ClinicalCalculators.convertUnit(value: 70, from: 'kg', to: 'lb'),
      closeTo(154.32, 0.01),
    );
    expect(
      ClinicalCalculators.convertUnit(value: 37, from: 'C', to: 'F'),
      closeTo(98.6, 0.01),
    );
    expect(
      () => ClinicalCalculators.convertUnit(
        value: 1,
        from: 'mg/dL',
        to: 'mmol/L',
      ),
      throwsArgumentError,
    );
  });

  test(
    '2021 CKD-EPI eGFR rejects invalid inputs and returns a plausible result',
    () {
      expect(
        ClinicalCalculators.egfr2021(creatinineMgDl: 1, age: 50, female: false),
        closeTo(90, 8),
      );
      expect(
        () => ClinicalCalculators.egfr2021(
          creatinineMgDl: 0,
          age: 50,
          female: false,
        ),
        throwsArgumentError,
      );
    },
  );
}
