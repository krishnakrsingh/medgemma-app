import 'package:flutter_edge_ai/flutter_edge_ai.dart';

import '../core/clinical_calculators.dart';
import '../data/vault_database.dart';
import 'sql_sandbox.dart';

class ClinicalAgentTools {
  ClinicalAgentTools(this.database);

  final VaultDatabase database;

  static const definitions = <Tool>[
    Tool(
      name: 'search_clinical_records',
      description:
          'Search the current patient\'s encrypted longitudinal record using FTS5. Use before answering questions about their health records.',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'query': <String, dynamic>{
            'type': 'string',
            'description': 'A short set of clinical terms to search for.',
          },
        },
        'required': <String>['query'],
      },
    ),
    Tool(
      name: 'read_clinical_sql',
      description:
          'Run a read-only, patient-scoped SELECT against fhir_resources, source_artifacts, or patient_profiles. Include patient_id in the selected columns.',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'sql': <String, dynamic>{
            'type': 'string',
            'description': 'One SELECT statement only.',
          },
        },
        'required': <String>['sql'],
      },
    ),
    Tool(
      name: 'calculate_bmi',
      description:
          'Calculate BMI from a patient-provided weight in kg and height in cm. Do not use for diagnosis.',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'weight_kg': <String, dynamic>{'type': 'number'},
          'height_cm': <String, dynamic>{'type': 'number'},
        },
        'required': <String>['weight_kg', 'height_cm'],
      },
    ),
    Tool(
      name: 'calculate_egfr_2021',
      description:
          'Calculate CKD-EPI 2021 eGFR from creatinine in mg/dL, age in years and sex (female or male).',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'creatinine_mg_dl': <String, dynamic>{'type': 'number'},
          'age_years': <String, dynamic>{'type': 'integer'},
          'sex': <String, dynamic>{
            'type': 'string',
            'enum': <String>['female', 'male'],
          },
        },
        'required': <String>['creatinine_mg_dl', 'age_years', 'sex'],
      },
    ),
    Tool(
      name: 'calculate_map',
      description:
          'Calculate mean arterial pressure from systolic and diastolic values in mmHg.',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'systolic_mmhg': <String, dynamic>{'type': 'number'},
          'diastolic_mmhg': <String, dynamic>{'type': 'number'},
        },
        'required': <String>['systolic_mmhg', 'diastolic_mmhg'],
      },
    ),
    Tool(
      name: 'convert_units',
      description:
          'Convert a supported measurement unit: kg/lb, cm/in, or C/F.',
      parameters: <String, dynamic>{
        'type': 'object',
        'properties': <String, dynamic>{
          'value': <String, dynamic>{'type': 'number'},
          'from_unit': <String, dynamic>{'type': 'string'},
          'to_unit': <String, dynamic>{'type': 'string'},
        },
        'required': <String>['value', 'from_unit', 'to_unit'],
      },
    ),
  ];

  Future<Map<String, dynamic>> execute(FunctionCallResponse call) async {
    final patientId = await database.activePatientId();
    switch (call.name) {
      case 'search_clinical_records':
        final rows = await database.search(_string(call.args, 'query'));
        return <String, dynamic>{'records': rows};
      case 'read_clinical_sql':
        final rows = await ReadOnlyClinicalSql(
          database,
        ).query(_string(call.args, 'sql'), patientId);
        return <String, dynamic>{'rows': rows};
      case 'calculate_bmi':
        final result = ClinicalCalculators.bmi(
          weightKg: _number(call.args, 'weight_kg'),
          heightCm: _number(call.args, 'height_cm'),
        );
        return <String, dynamic>{'value': result, 'unit': 'kg/m2'};
      case 'calculate_egfr_2021':
        final sex = _string(call.args, 'sex').toLowerCase();
        if (sex != 'female' && sex != 'male') {
          throw const FormatException('Sex must be female or male.');
        }
        final result = ClinicalCalculators.egfr2021(
          creatinineMgDl: _number(call.args, 'creatinine_mg_dl'),
          age: _integer(call.args, 'age_years'),
          female: sex == 'female',
        );
        return <String, dynamic>{
          'value': result,
          'unit': 'mL/min/1.73m2',
          'method': 'CKD-EPI 2021',
        };
      case 'calculate_map':
        final result = ClinicalCalculators.meanArterialPressure(
          systolic: _number(call.args, 'systolic_mmhg'),
          diastolic: _number(call.args, 'diastolic_mmhg'),
        );
        return <String, dynamic>{'value': result, 'unit': 'mmHg'};
      case 'convert_units':
        final from = _string(call.args, 'from_unit');
        final to = _string(call.args, 'to_unit');
        final result = ClinicalCalculators.convertUnit(
          value: _number(call.args, 'value'),
          from: from,
          to: to,
        );
        return <String, dynamic>{'value': result, 'unit': to};
      default:
        throw UnsupportedError('The model requested an unknown tool.');
    }
  }

  static String _string(Map<String, dynamic> args, String key) {
    final value = args[key];
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Tool argument "$key" must be a non-empty string.');
    }
    return value.trim();
  }

  static double _number(Map<String, dynamic> args, String key) {
    final value = args[key];
    if (value is! num || !value.isFinite) {
      throw FormatException('Tool argument "$key" must be a finite number.');
    }
    return value.toDouble();
  }

  static int _integer(Map<String, dynamic> args, String key) {
    final value = args[key];
    if (value is! int) {
      throw FormatException('Tool argument "$key" must be an integer.');
    }
    return value;
  }
}
