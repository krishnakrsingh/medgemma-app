// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_database.dart';

// ignore_for_file: type=lint
class $PatientProfilesTable extends PatientProfiles
    with TableInfo<$PatientProfilesTable, PatientProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emergencyContactMeta = const VerificationMeta(
    'emergencyContact',
  );
  @override
  late final GeneratedColumn<String> emergencyContact = GeneratedColumn<String>(
    'emergency_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('HEAD'),
  );
  static const VerificationMeta _fhirPatientJsonMeta = const VerificationMeta(
    'fhirPatientJson',
  );
  @override
  late final GeneratedColumn<String> fhirPatientJson = GeneratedColumn<String>(
    'fhir_patient_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    patientId,
    fullName,
    dateOfBirth,
    sex,
    bloodGroup,
    emergencyContact,
    role,
    fhirPatientJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patient_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PatientProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('emergency_contact')) {
      context.handle(
        _emergencyContactMeta,
        emergencyContact.isAcceptableOrUnknown(
          data['emergency_contact']!,
          _emergencyContactMeta,
        ),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('fhir_patient_json')) {
      context.handle(
        _fhirPatientJsonMeta,
        fhirPatientJson.isAcceptableOrUnknown(
          data['fhir_patient_json']!,
          _fhirPatientJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {patientId};
  @override
  PatientProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PatientProfile(
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      ),
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      ),
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      ),
      emergencyContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      fhirPatientJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fhir_patient_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PatientProfilesTable createAlias(String alias) {
    return $PatientProfilesTable(attachedDatabase, alias);
  }
}

class PatientProfile extends DataClass implements Insertable<PatientProfile> {
  final String patientId;
  final String fullName;
  final DateTime? dateOfBirth;
  final String? sex;
  final String? bloodGroup;
  final String? emergencyContact;
  final String role;
  final String fhirPatientJson;
  final DateTime createdAt;
  const PatientProfile({
    required this.patientId,
    required this.fullName,
    this.dateOfBirth,
    this.sex,
    this.bloodGroup,
    this.emergencyContact,
    required this.role,
    required this.fhirPatientJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['patient_id'] = Variable<String>(patientId);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>(sex);
    }
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || emergencyContact != null) {
      map['emergency_contact'] = Variable<String>(emergencyContact);
    }
    map['role'] = Variable<String>(role);
    map['fhir_patient_json'] = Variable<String>(fhirPatientJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PatientProfilesCompanion toCompanion(bool nullToAbsent) {
    return PatientProfilesCompanion(
      patientId: Value(patientId),
      fullName: Value(fullName),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      emergencyContact: emergencyContact == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContact),
      role: Value(role),
      fhirPatientJson: Value(fhirPatientJson),
      createdAt: Value(createdAt),
    );
  }

  factory PatientProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PatientProfile(
      patientId: serializer.fromJson<String>(json['patientId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      sex: serializer.fromJson<String?>(json['sex']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      emergencyContact: serializer.fromJson<String?>(json['emergencyContact']),
      role: serializer.fromJson<String>(json['role']),
      fhirPatientJson: serializer.fromJson<String>(json['fhirPatientJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'patientId': serializer.toJson<String>(patientId),
      'fullName': serializer.toJson<String>(fullName),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'sex': serializer.toJson<String?>(sex),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'emergencyContact': serializer.toJson<String?>(emergencyContact),
      'role': serializer.toJson<String>(role),
      'fhirPatientJson': serializer.toJson<String>(fhirPatientJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PatientProfile copyWith({
    String? patientId,
    String? fullName,
    Value<DateTime?> dateOfBirth = const Value.absent(),
    Value<String?> sex = const Value.absent(),
    Value<String?> bloodGroup = const Value.absent(),
    Value<String?> emergencyContact = const Value.absent(),
    String? role,
    String? fhirPatientJson,
    DateTime? createdAt,
  }) => PatientProfile(
    patientId: patientId ?? this.patientId,
    fullName: fullName ?? this.fullName,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    sex: sex.present ? sex.value : this.sex,
    bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
    emergencyContact: emergencyContact.present
        ? emergencyContact.value
        : this.emergencyContact,
    role: role ?? this.role,
    fhirPatientJson: fhirPatientJson ?? this.fhirPatientJson,
    createdAt: createdAt ?? this.createdAt,
  );
  PatientProfile copyWithCompanion(PatientProfilesCompanion data) {
    return PatientProfile(
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      sex: data.sex.present ? data.sex.value : this.sex,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      emergencyContact: data.emergencyContact.present
          ? data.emergencyContact.value
          : this.emergencyContact,
      role: data.role.present ? data.role.value : this.role,
      fhirPatientJson: data.fhirPatientJson.present
          ? data.fhirPatientJson.value
          : this.fhirPatientJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfile(')
          ..write('patientId: $patientId, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('sex: $sex, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('role: $role, ')
          ..write('fhirPatientJson: $fhirPatientJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    patientId,
    fullName,
    dateOfBirth,
    sex,
    bloodGroup,
    emergencyContact,
    role,
    fhirPatientJson,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PatientProfile &&
          other.patientId == this.patientId &&
          other.fullName == this.fullName &&
          other.dateOfBirth == this.dateOfBirth &&
          other.sex == this.sex &&
          other.bloodGroup == this.bloodGroup &&
          other.emergencyContact == this.emergencyContact &&
          other.role == this.role &&
          other.fhirPatientJson == this.fhirPatientJson &&
          other.createdAt == this.createdAt);
}

class PatientProfilesCompanion extends UpdateCompanion<PatientProfile> {
  final Value<String> patientId;
  final Value<String> fullName;
  final Value<DateTime?> dateOfBirth;
  final Value<String?> sex;
  final Value<String?> bloodGroup;
  final Value<String?> emergencyContact;
  final Value<String> role;
  final Value<String> fhirPatientJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PatientProfilesCompanion({
    this.patientId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.sex = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.role = const Value.absent(),
    this.fhirPatientJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientProfilesCompanion.insert({
    required String patientId,
    required String fullName,
    this.dateOfBirth = const Value.absent(),
    this.sex = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.role = const Value.absent(),
    this.fhirPatientJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : patientId = Value(patientId),
       fullName = Value(fullName);
  static Insertable<PatientProfile> custom({
    Expression<String>? patientId,
    Expression<String>? fullName,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? sex,
    Expression<String>? bloodGroup,
    Expression<String>? emergencyContact,
    Expression<String>? role,
    Expression<String>? fhirPatientJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (patientId != null) 'patient_id': patientId,
      if (fullName != null) 'full_name': fullName,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (sex != null) 'sex': sex,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (emergencyContact != null) 'emergency_contact': emergencyContact,
      if (role != null) 'role': role,
      if (fhirPatientJson != null) 'fhir_patient_json': fhirPatientJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientProfilesCompanion copyWith({
    Value<String>? patientId,
    Value<String>? fullName,
    Value<DateTime?>? dateOfBirth,
    Value<String?>? sex,
    Value<String?>? bloodGroup,
    Value<String?>? emergencyContact,
    Value<String>? role,
    Value<String>? fhirPatientJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PatientProfilesCompanion(
      patientId: patientId ?? this.patientId,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      sex: sex ?? this.sex,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      role: role ?? this.role,
      fhirPatientJson: fhirPatientJson ?? this.fhirPatientJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (emergencyContact.present) {
      map['emergency_contact'] = Variable<String>(emergencyContact.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (fhirPatientJson.present) {
      map['fhir_patient_json'] = Variable<String>(fhirPatientJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfilesCompanion(')
          ..write('patientId: $patientId, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('sex: $sex, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('role: $role, ')
          ..write('fhirPatientJson: $fhirPatientJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SourceArtifactsTable extends SourceArtifacts
    with TableInfo<$SourceArtifactsTable, SourceArtifact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourceArtifactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _artifactIdMeta = const VerificationMeta(
    'artifactId',
  );
  @override
  late final GeneratedColumn<String> artifactId = GeneratedColumn<String>(
    'artifact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patient_profiles (patient_id)',
    ),
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _encryptedFilePathMeta = const VerificationMeta(
    'encryptedFilePath',
  );
  @override
  late final GeneratedColumn<String> encryptedFilePath =
      GeneratedColumn<String>(
        'encrypted_file_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sha256HashMeta = const VerificationMeta(
    'sha256Hash',
  );
  @override
  late final GeneratedColumn<String> sha256Hash = GeneratedColumn<String>(
    'sha256_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _ingestionStatusMeta = const VerificationMeta(
    'ingestionStatus',
  );
  @override
  late final GeneratedColumn<String> ingestionStatus = GeneratedColumn<String>(
    'ingestion_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Health record'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    artifactId,
    patientId,
    mediaType,
    encryptedFilePath,
    sha256Hash,
    capturedAt,
    ingestionStatus,
    errorMessage,
    title,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'source_artifacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SourceArtifact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('artifact_id')) {
      context.handle(
        _artifactIdMeta,
        artifactId.isAcceptableOrUnknown(data['artifact_id']!, _artifactIdMeta),
      );
    } else if (isInserting) {
      context.missing(_artifactIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('encrypted_file_path')) {
      context.handle(
        _encryptedFilePathMeta,
        encryptedFilePath.isAcceptableOrUnknown(
          data['encrypted_file_path']!,
          _encryptedFilePathMeta,
        ),
      );
    }
    if (data.containsKey('sha256_hash')) {
      context.handle(
        _sha256HashMeta,
        sha256Hash.isAcceptableOrUnknown(data['sha256_hash']!, _sha256HashMeta),
      );
    } else if (isInserting) {
      context.missing(_sha256HashMeta);
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    }
    if (data.containsKey('ingestion_status')) {
      context.handle(
        _ingestionStatusMeta,
        ingestionStatus.isAcceptableOrUnknown(
          data['ingestion_status']!,
          _ingestionStatusMeta,
        ),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {artifactId};
  @override
  SourceArtifact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SourceArtifact(
      artifactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artifact_id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      encryptedFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}encrypted_file_path'],
      ),
      sha256Hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256_hash'],
      )!,
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
      ingestionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingestion_status'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
    );
  }

  @override
  $SourceArtifactsTable createAlias(String alias) {
    return $SourceArtifactsTable(attachedDatabase, alias);
  }
}

class SourceArtifact extends DataClass implements Insertable<SourceArtifact> {
  final String artifactId;
  final String patientId;
  final String mediaType;
  final String? encryptedFilePath;
  final String sha256Hash;
  final DateTime capturedAt;
  final String ingestionStatus;
  final String? errorMessage;
  final String title;
  const SourceArtifact({
    required this.artifactId,
    required this.patientId,
    required this.mediaType,
    this.encryptedFilePath,
    required this.sha256Hash,
    required this.capturedAt,
    required this.ingestionStatus,
    this.errorMessage,
    required this.title,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['artifact_id'] = Variable<String>(artifactId);
    map['patient_id'] = Variable<String>(patientId);
    map['media_type'] = Variable<String>(mediaType);
    if (!nullToAbsent || encryptedFilePath != null) {
      map['encrypted_file_path'] = Variable<String>(encryptedFilePath);
    }
    map['sha256_hash'] = Variable<String>(sha256Hash);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    map['ingestion_status'] = Variable<String>(ingestionStatus);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['title'] = Variable<String>(title);
    return map;
  }

  SourceArtifactsCompanion toCompanion(bool nullToAbsent) {
    return SourceArtifactsCompanion(
      artifactId: Value(artifactId),
      patientId: Value(patientId),
      mediaType: Value(mediaType),
      encryptedFilePath: encryptedFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(encryptedFilePath),
      sha256Hash: Value(sha256Hash),
      capturedAt: Value(capturedAt),
      ingestionStatus: Value(ingestionStatus),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      title: Value(title),
    );
  }

  factory SourceArtifact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SourceArtifact(
      artifactId: serializer.fromJson<String>(json['artifactId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      encryptedFilePath: serializer.fromJson<String?>(
        json['encryptedFilePath'],
      ),
      sha256Hash: serializer.fromJson<String>(json['sha256Hash']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      ingestionStatus: serializer.fromJson<String>(json['ingestionStatus']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      title: serializer.fromJson<String>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'artifactId': serializer.toJson<String>(artifactId),
      'patientId': serializer.toJson<String>(patientId),
      'mediaType': serializer.toJson<String>(mediaType),
      'encryptedFilePath': serializer.toJson<String?>(encryptedFilePath),
      'sha256Hash': serializer.toJson<String>(sha256Hash),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'ingestionStatus': serializer.toJson<String>(ingestionStatus),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'title': serializer.toJson<String>(title),
    };
  }

  SourceArtifact copyWith({
    String? artifactId,
    String? patientId,
    String? mediaType,
    Value<String?> encryptedFilePath = const Value.absent(),
    String? sha256Hash,
    DateTime? capturedAt,
    String? ingestionStatus,
    Value<String?> errorMessage = const Value.absent(),
    String? title,
  }) => SourceArtifact(
    artifactId: artifactId ?? this.artifactId,
    patientId: patientId ?? this.patientId,
    mediaType: mediaType ?? this.mediaType,
    encryptedFilePath: encryptedFilePath.present
        ? encryptedFilePath.value
        : this.encryptedFilePath,
    sha256Hash: sha256Hash ?? this.sha256Hash,
    capturedAt: capturedAt ?? this.capturedAt,
    ingestionStatus: ingestionStatus ?? this.ingestionStatus,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    title: title ?? this.title,
  );
  SourceArtifact copyWithCompanion(SourceArtifactsCompanion data) {
    return SourceArtifact(
      artifactId: data.artifactId.present
          ? data.artifactId.value
          : this.artifactId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      encryptedFilePath: data.encryptedFilePath.present
          ? data.encryptedFilePath.value
          : this.encryptedFilePath,
      sha256Hash: data.sha256Hash.present
          ? data.sha256Hash.value
          : this.sha256Hash,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
      ingestionStatus: data.ingestionStatus.present
          ? data.ingestionStatus.value
          : this.ingestionStatus,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SourceArtifact(')
          ..write('artifactId: $artifactId, ')
          ..write('patientId: $patientId, ')
          ..write('mediaType: $mediaType, ')
          ..write('encryptedFilePath: $encryptedFilePath, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('ingestionStatus: $ingestionStatus, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    artifactId,
    patientId,
    mediaType,
    encryptedFilePath,
    sha256Hash,
    capturedAt,
    ingestionStatus,
    errorMessage,
    title,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SourceArtifact &&
          other.artifactId == this.artifactId &&
          other.patientId == this.patientId &&
          other.mediaType == this.mediaType &&
          other.encryptedFilePath == this.encryptedFilePath &&
          other.sha256Hash == this.sha256Hash &&
          other.capturedAt == this.capturedAt &&
          other.ingestionStatus == this.ingestionStatus &&
          other.errorMessage == this.errorMessage &&
          other.title == this.title);
}

class SourceArtifactsCompanion extends UpdateCompanion<SourceArtifact> {
  final Value<String> artifactId;
  final Value<String> patientId;
  final Value<String> mediaType;
  final Value<String?> encryptedFilePath;
  final Value<String> sha256Hash;
  final Value<DateTime> capturedAt;
  final Value<String> ingestionStatus;
  final Value<String?> errorMessage;
  final Value<String> title;
  final Value<int> rowid;
  const SourceArtifactsCompanion({
    this.artifactId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.encryptedFilePath = const Value.absent(),
    this.sha256Hash = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.ingestionStatus = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.title = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SourceArtifactsCompanion.insert({
    required String artifactId,
    required String patientId,
    required String mediaType,
    this.encryptedFilePath = const Value.absent(),
    required String sha256Hash,
    this.capturedAt = const Value.absent(),
    this.ingestionStatus = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.title = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : artifactId = Value(artifactId),
       patientId = Value(patientId),
       mediaType = Value(mediaType),
       sha256Hash = Value(sha256Hash);
  static Insertable<SourceArtifact> custom({
    Expression<String>? artifactId,
    Expression<String>? patientId,
    Expression<String>? mediaType,
    Expression<String>? encryptedFilePath,
    Expression<String>? sha256Hash,
    Expression<DateTime>? capturedAt,
    Expression<String>? ingestionStatus,
    Expression<String>? errorMessage,
    Expression<String>? title,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (artifactId != null) 'artifact_id': artifactId,
      if (patientId != null) 'patient_id': patientId,
      if (mediaType != null) 'media_type': mediaType,
      if (encryptedFilePath != null) 'encrypted_file_path': encryptedFilePath,
      if (sha256Hash != null) 'sha256_hash': sha256Hash,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (ingestionStatus != null) 'ingestion_status': ingestionStatus,
      if (errorMessage != null) 'error_message': errorMessage,
      if (title != null) 'title': title,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SourceArtifactsCompanion copyWith({
    Value<String>? artifactId,
    Value<String>? patientId,
    Value<String>? mediaType,
    Value<String?>? encryptedFilePath,
    Value<String>? sha256Hash,
    Value<DateTime>? capturedAt,
    Value<String>? ingestionStatus,
    Value<String?>? errorMessage,
    Value<String>? title,
    Value<int>? rowid,
  }) {
    return SourceArtifactsCompanion(
      artifactId: artifactId ?? this.artifactId,
      patientId: patientId ?? this.patientId,
      mediaType: mediaType ?? this.mediaType,
      encryptedFilePath: encryptedFilePath ?? this.encryptedFilePath,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      capturedAt: capturedAt ?? this.capturedAt,
      ingestionStatus: ingestionStatus ?? this.ingestionStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      title: title ?? this.title,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (artifactId.present) {
      map['artifact_id'] = Variable<String>(artifactId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (encryptedFilePath.present) {
      map['encrypted_file_path'] = Variable<String>(encryptedFilePath.value);
    }
    if (sha256Hash.present) {
      map['sha256_hash'] = Variable<String>(sha256Hash.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (ingestionStatus.present) {
      map['ingestion_status'] = Variable<String>(ingestionStatus.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourceArtifactsCompanion(')
          ..write('artifactId: $artifactId, ')
          ..write('patientId: $patientId, ')
          ..write('mediaType: $mediaType, ')
          ..write('encryptedFilePath: $encryptedFilePath, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('ingestionStatus: $ingestionStatus, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('title: $title, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FhirResourcesTable extends FhirResources
    with TableInfo<$FhirResourcesTable, FhirResource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FhirResourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _resourceIdMeta = const VerificationMeta(
    'resourceId',
  );
  @override
  late final GeneratedColumn<String> resourceId = GeneratedColumn<String>(
    'resource_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patient_profiles (patient_id)',
    ),
  );
  static const VerificationMeta _sourceArtifactIdMeta = const VerificationMeta(
    'sourceArtifactId',
  );
  @override
  late final GeneratedColumn<String> sourceArtifactId = GeneratedColumn<String>(
    'source_artifact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES source_artifacts (artifact_id)',
    ),
  );
  static const VerificationMeta _resourceTypeMeta = const VerificationMeta(
    'resourceType',
  );
  @override
  late final GeneratedColumn<String> resourceType = GeneratedColumn<String>(
    'resource_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveDateMeta = const VerificationMeta(
    'effectiveDate',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveDate =
      GeneratedColumn<DateTime>(
        'effective_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _codeSystemMeta = const VerificationMeta(
    'codeSystem',
  );
  @override
  late final GeneratedColumn<String> codeSystem = GeneratedColumn<String>(
    'code_system',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codeValueMeta = const VerificationMeta(
    'codeValue',
  );
  @override
  late final GeneratedColumn<String> codeValue = GeneratedColumn<String>(
    'code_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numericValueMeta = const VerificationMeta(
    'numericValue',
  );
  @override
  late final GeneratedColumn<double> numericValue = GeneratedColumn<double>(
    'numeric_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceLowMeta = const VerificationMeta(
    'referenceLow',
  );
  @override
  late final GeneratedColumn<double> referenceLow = GeneratedColumn<double>(
    'reference_low',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceHighMeta = const VerificationMeta(
    'referenceHigh',
  );
  @override
  late final GeneratedColumn<double> referenceHigh = GeneratedColumn<double>(
    'reference_high',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusFlagMeta = const VerificationMeta(
    'statusFlag',
  );
  @override
  late final GeneratedColumn<String> statusFlag = GeneratedColumn<String>(
    'status_flag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('NORMAL'),
  );
  static const VerificationMeta _fhirJsonMeta = const VerificationMeta(
    'fhirJson',
  );
  @override
  late final GeneratedColumn<String> fhirJson = GeneratedColumn<String>(
    'fhir_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    resourceId,
    patientId,
    sourceArtifactId,
    resourceType,
    effectiveDate,
    codeSystem,
    codeValue,
    displayName,
    numericValue,
    unit,
    referenceLow,
    referenceHigh,
    statusFlag,
    fhirJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fhir_resources';
  @override
  VerificationContext validateIntegrity(
    Insertable<FhirResource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('resource_id')) {
      context.handle(
        _resourceIdMeta,
        resourceId.isAcceptableOrUnknown(data['resource_id']!, _resourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resourceIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('source_artifact_id')) {
      context.handle(
        _sourceArtifactIdMeta,
        sourceArtifactId.isAcceptableOrUnknown(
          data['source_artifact_id']!,
          _sourceArtifactIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceArtifactIdMeta);
    }
    if (data.containsKey('resource_type')) {
      context.handle(
        _resourceTypeMeta,
        resourceType.isAcceptableOrUnknown(
          data['resource_type']!,
          _resourceTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resourceTypeMeta);
    }
    if (data.containsKey('effective_date')) {
      context.handle(
        _effectiveDateMeta,
        effectiveDate.isAcceptableOrUnknown(
          data['effective_date']!,
          _effectiveDateMeta,
        ),
      );
    }
    if (data.containsKey('code_system')) {
      context.handle(
        _codeSystemMeta,
        codeSystem.isAcceptableOrUnknown(data['code_system']!, _codeSystemMeta),
      );
    }
    if (data.containsKey('code_value')) {
      context.handle(
        _codeValueMeta,
        codeValue.isAcceptableOrUnknown(data['code_value']!, _codeValueMeta),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('numeric_value')) {
      context.handle(
        _numericValueMeta,
        numericValue.isAcceptableOrUnknown(
          data['numeric_value']!,
          _numericValueMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('reference_low')) {
      context.handle(
        _referenceLowMeta,
        referenceLow.isAcceptableOrUnknown(
          data['reference_low']!,
          _referenceLowMeta,
        ),
      );
    }
    if (data.containsKey('reference_high')) {
      context.handle(
        _referenceHighMeta,
        referenceHigh.isAcceptableOrUnknown(
          data['reference_high']!,
          _referenceHighMeta,
        ),
      );
    }
    if (data.containsKey('status_flag')) {
      context.handle(
        _statusFlagMeta,
        statusFlag.isAcceptableOrUnknown(data['status_flag']!, _statusFlagMeta),
      );
    }
    if (data.containsKey('fhir_json')) {
      context.handle(
        _fhirJsonMeta,
        fhirJson.isAcceptableOrUnknown(data['fhir_json']!, _fhirJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {resourceId};
  @override
  FhirResource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FhirResource(
      resourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resource_id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      sourceArtifactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_artifact_id'],
      )!,
      resourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resource_type'],
      )!,
      effectiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_date'],
      ),
      codeSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code_system'],
      ),
      codeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code_value'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      numericValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}numeric_value'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      referenceLow: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reference_low'],
      ),
      referenceHigh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reference_high'],
      ),
      statusFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_flag'],
      )!,
      fhirJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fhir_json'],
      )!,
    );
  }

  @override
  $FhirResourcesTable createAlias(String alias) {
    return $FhirResourcesTable(attachedDatabase, alias);
  }
}

class FhirResource extends DataClass implements Insertable<FhirResource> {
  final String resourceId;
  final String patientId;
  final String sourceArtifactId;
  final String resourceType;
  final DateTime? effectiveDate;
  final String? codeSystem;
  final String? codeValue;
  final String displayName;
  final double? numericValue;
  final String? unit;
  final double? referenceLow;
  final double? referenceHigh;
  final String statusFlag;
  final String fhirJson;
  const FhirResource({
    required this.resourceId,
    required this.patientId,
    required this.sourceArtifactId,
    required this.resourceType,
    this.effectiveDate,
    this.codeSystem,
    this.codeValue,
    required this.displayName,
    this.numericValue,
    this.unit,
    this.referenceLow,
    this.referenceHigh,
    required this.statusFlag,
    required this.fhirJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['resource_id'] = Variable<String>(resourceId);
    map['patient_id'] = Variable<String>(patientId);
    map['source_artifact_id'] = Variable<String>(sourceArtifactId);
    map['resource_type'] = Variable<String>(resourceType);
    if (!nullToAbsent || effectiveDate != null) {
      map['effective_date'] = Variable<DateTime>(effectiveDate);
    }
    if (!nullToAbsent || codeSystem != null) {
      map['code_system'] = Variable<String>(codeSystem);
    }
    if (!nullToAbsent || codeValue != null) {
      map['code_value'] = Variable<String>(codeValue);
    }
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || numericValue != null) {
      map['numeric_value'] = Variable<double>(numericValue);
    }
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    if (!nullToAbsent || referenceLow != null) {
      map['reference_low'] = Variable<double>(referenceLow);
    }
    if (!nullToAbsent || referenceHigh != null) {
      map['reference_high'] = Variable<double>(referenceHigh);
    }
    map['status_flag'] = Variable<String>(statusFlag);
    map['fhir_json'] = Variable<String>(fhirJson);
    return map;
  }

  FhirResourcesCompanion toCompanion(bool nullToAbsent) {
    return FhirResourcesCompanion(
      resourceId: Value(resourceId),
      patientId: Value(patientId),
      sourceArtifactId: Value(sourceArtifactId),
      resourceType: Value(resourceType),
      effectiveDate: effectiveDate == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveDate),
      codeSystem: codeSystem == null && nullToAbsent
          ? const Value.absent()
          : Value(codeSystem),
      codeValue: codeValue == null && nullToAbsent
          ? const Value.absent()
          : Value(codeValue),
      displayName: Value(displayName),
      numericValue: numericValue == null && nullToAbsent
          ? const Value.absent()
          : Value(numericValue),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      referenceLow: referenceLow == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceLow),
      referenceHigh: referenceHigh == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceHigh),
      statusFlag: Value(statusFlag),
      fhirJson: Value(fhirJson),
    );
  }

  factory FhirResource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FhirResource(
      resourceId: serializer.fromJson<String>(json['resourceId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      sourceArtifactId: serializer.fromJson<String>(json['sourceArtifactId']),
      resourceType: serializer.fromJson<String>(json['resourceType']),
      effectiveDate: serializer.fromJson<DateTime?>(json['effectiveDate']),
      codeSystem: serializer.fromJson<String?>(json['codeSystem']),
      codeValue: serializer.fromJson<String?>(json['codeValue']),
      displayName: serializer.fromJson<String>(json['displayName']),
      numericValue: serializer.fromJson<double?>(json['numericValue']),
      unit: serializer.fromJson<String?>(json['unit']),
      referenceLow: serializer.fromJson<double?>(json['referenceLow']),
      referenceHigh: serializer.fromJson<double?>(json['referenceHigh']),
      statusFlag: serializer.fromJson<String>(json['statusFlag']),
      fhirJson: serializer.fromJson<String>(json['fhirJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'resourceId': serializer.toJson<String>(resourceId),
      'patientId': serializer.toJson<String>(patientId),
      'sourceArtifactId': serializer.toJson<String>(sourceArtifactId),
      'resourceType': serializer.toJson<String>(resourceType),
      'effectiveDate': serializer.toJson<DateTime?>(effectiveDate),
      'codeSystem': serializer.toJson<String?>(codeSystem),
      'codeValue': serializer.toJson<String?>(codeValue),
      'displayName': serializer.toJson<String>(displayName),
      'numericValue': serializer.toJson<double?>(numericValue),
      'unit': serializer.toJson<String?>(unit),
      'referenceLow': serializer.toJson<double?>(referenceLow),
      'referenceHigh': serializer.toJson<double?>(referenceHigh),
      'statusFlag': serializer.toJson<String>(statusFlag),
      'fhirJson': serializer.toJson<String>(fhirJson),
    };
  }

  FhirResource copyWith({
    String? resourceId,
    String? patientId,
    String? sourceArtifactId,
    String? resourceType,
    Value<DateTime?> effectiveDate = const Value.absent(),
    Value<String?> codeSystem = const Value.absent(),
    Value<String?> codeValue = const Value.absent(),
    String? displayName,
    Value<double?> numericValue = const Value.absent(),
    Value<String?> unit = const Value.absent(),
    Value<double?> referenceLow = const Value.absent(),
    Value<double?> referenceHigh = const Value.absent(),
    String? statusFlag,
    String? fhirJson,
  }) => FhirResource(
    resourceId: resourceId ?? this.resourceId,
    patientId: patientId ?? this.patientId,
    sourceArtifactId: sourceArtifactId ?? this.sourceArtifactId,
    resourceType: resourceType ?? this.resourceType,
    effectiveDate: effectiveDate.present
        ? effectiveDate.value
        : this.effectiveDate,
    codeSystem: codeSystem.present ? codeSystem.value : this.codeSystem,
    codeValue: codeValue.present ? codeValue.value : this.codeValue,
    displayName: displayName ?? this.displayName,
    numericValue: numericValue.present ? numericValue.value : this.numericValue,
    unit: unit.present ? unit.value : this.unit,
    referenceLow: referenceLow.present ? referenceLow.value : this.referenceLow,
    referenceHigh: referenceHigh.present
        ? referenceHigh.value
        : this.referenceHigh,
    statusFlag: statusFlag ?? this.statusFlag,
    fhirJson: fhirJson ?? this.fhirJson,
  );
  FhirResource copyWithCompanion(FhirResourcesCompanion data) {
    return FhirResource(
      resourceId: data.resourceId.present
          ? data.resourceId.value
          : this.resourceId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      sourceArtifactId: data.sourceArtifactId.present
          ? data.sourceArtifactId.value
          : this.sourceArtifactId,
      resourceType: data.resourceType.present
          ? data.resourceType.value
          : this.resourceType,
      effectiveDate: data.effectiveDate.present
          ? data.effectiveDate.value
          : this.effectiveDate,
      codeSystem: data.codeSystem.present
          ? data.codeSystem.value
          : this.codeSystem,
      codeValue: data.codeValue.present ? data.codeValue.value : this.codeValue,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      numericValue: data.numericValue.present
          ? data.numericValue.value
          : this.numericValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      referenceLow: data.referenceLow.present
          ? data.referenceLow.value
          : this.referenceLow,
      referenceHigh: data.referenceHigh.present
          ? data.referenceHigh.value
          : this.referenceHigh,
      statusFlag: data.statusFlag.present
          ? data.statusFlag.value
          : this.statusFlag,
      fhirJson: data.fhirJson.present ? data.fhirJson.value : this.fhirJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FhirResource(')
          ..write('resourceId: $resourceId, ')
          ..write('patientId: $patientId, ')
          ..write('sourceArtifactId: $sourceArtifactId, ')
          ..write('resourceType: $resourceType, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('codeSystem: $codeSystem, ')
          ..write('codeValue: $codeValue, ')
          ..write('displayName: $displayName, ')
          ..write('numericValue: $numericValue, ')
          ..write('unit: $unit, ')
          ..write('referenceLow: $referenceLow, ')
          ..write('referenceHigh: $referenceHigh, ')
          ..write('statusFlag: $statusFlag, ')
          ..write('fhirJson: $fhirJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    resourceId,
    patientId,
    sourceArtifactId,
    resourceType,
    effectiveDate,
    codeSystem,
    codeValue,
    displayName,
    numericValue,
    unit,
    referenceLow,
    referenceHigh,
    statusFlag,
    fhirJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FhirResource &&
          other.resourceId == this.resourceId &&
          other.patientId == this.patientId &&
          other.sourceArtifactId == this.sourceArtifactId &&
          other.resourceType == this.resourceType &&
          other.effectiveDate == this.effectiveDate &&
          other.codeSystem == this.codeSystem &&
          other.codeValue == this.codeValue &&
          other.displayName == this.displayName &&
          other.numericValue == this.numericValue &&
          other.unit == this.unit &&
          other.referenceLow == this.referenceLow &&
          other.referenceHigh == this.referenceHigh &&
          other.statusFlag == this.statusFlag &&
          other.fhirJson == this.fhirJson);
}

class FhirResourcesCompanion extends UpdateCompanion<FhirResource> {
  final Value<String> resourceId;
  final Value<String> patientId;
  final Value<String> sourceArtifactId;
  final Value<String> resourceType;
  final Value<DateTime?> effectiveDate;
  final Value<String?> codeSystem;
  final Value<String?> codeValue;
  final Value<String> displayName;
  final Value<double?> numericValue;
  final Value<String?> unit;
  final Value<double?> referenceLow;
  final Value<double?> referenceHigh;
  final Value<String> statusFlag;
  final Value<String> fhirJson;
  final Value<int> rowid;
  const FhirResourcesCompanion({
    this.resourceId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.sourceArtifactId = const Value.absent(),
    this.resourceType = const Value.absent(),
    this.effectiveDate = const Value.absent(),
    this.codeSystem = const Value.absent(),
    this.codeValue = const Value.absent(),
    this.displayName = const Value.absent(),
    this.numericValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.referenceLow = const Value.absent(),
    this.referenceHigh = const Value.absent(),
    this.statusFlag = const Value.absent(),
    this.fhirJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FhirResourcesCompanion.insert({
    required String resourceId,
    required String patientId,
    required String sourceArtifactId,
    required String resourceType,
    this.effectiveDate = const Value.absent(),
    this.codeSystem = const Value.absent(),
    this.codeValue = const Value.absent(),
    required String displayName,
    this.numericValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.referenceLow = const Value.absent(),
    this.referenceHigh = const Value.absent(),
    this.statusFlag = const Value.absent(),
    this.fhirJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : resourceId = Value(resourceId),
       patientId = Value(patientId),
       sourceArtifactId = Value(sourceArtifactId),
       resourceType = Value(resourceType),
       displayName = Value(displayName);
  static Insertable<FhirResource> custom({
    Expression<String>? resourceId,
    Expression<String>? patientId,
    Expression<String>? sourceArtifactId,
    Expression<String>? resourceType,
    Expression<DateTime>? effectiveDate,
    Expression<String>? codeSystem,
    Expression<String>? codeValue,
    Expression<String>? displayName,
    Expression<double>? numericValue,
    Expression<String>? unit,
    Expression<double>? referenceLow,
    Expression<double>? referenceHigh,
    Expression<String>? statusFlag,
    Expression<String>? fhirJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (resourceId != null) 'resource_id': resourceId,
      if (patientId != null) 'patient_id': patientId,
      if (sourceArtifactId != null) 'source_artifact_id': sourceArtifactId,
      if (resourceType != null) 'resource_type': resourceType,
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (codeSystem != null) 'code_system': codeSystem,
      if (codeValue != null) 'code_value': codeValue,
      if (displayName != null) 'display_name': displayName,
      if (numericValue != null) 'numeric_value': numericValue,
      if (unit != null) 'unit': unit,
      if (referenceLow != null) 'reference_low': referenceLow,
      if (referenceHigh != null) 'reference_high': referenceHigh,
      if (statusFlag != null) 'status_flag': statusFlag,
      if (fhirJson != null) 'fhir_json': fhirJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FhirResourcesCompanion copyWith({
    Value<String>? resourceId,
    Value<String>? patientId,
    Value<String>? sourceArtifactId,
    Value<String>? resourceType,
    Value<DateTime?>? effectiveDate,
    Value<String?>? codeSystem,
    Value<String?>? codeValue,
    Value<String>? displayName,
    Value<double?>? numericValue,
    Value<String?>? unit,
    Value<double?>? referenceLow,
    Value<double?>? referenceHigh,
    Value<String>? statusFlag,
    Value<String>? fhirJson,
    Value<int>? rowid,
  }) {
    return FhirResourcesCompanion(
      resourceId: resourceId ?? this.resourceId,
      patientId: patientId ?? this.patientId,
      sourceArtifactId: sourceArtifactId ?? this.sourceArtifactId,
      resourceType: resourceType ?? this.resourceType,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      codeSystem: codeSystem ?? this.codeSystem,
      codeValue: codeValue ?? this.codeValue,
      displayName: displayName ?? this.displayName,
      numericValue: numericValue ?? this.numericValue,
      unit: unit ?? this.unit,
      referenceLow: referenceLow ?? this.referenceLow,
      referenceHigh: referenceHigh ?? this.referenceHigh,
      statusFlag: statusFlag ?? this.statusFlag,
      fhirJson: fhirJson ?? this.fhirJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (resourceId.present) {
      map['resource_id'] = Variable<String>(resourceId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (sourceArtifactId.present) {
      map['source_artifact_id'] = Variable<String>(sourceArtifactId.value);
    }
    if (resourceType.present) {
      map['resource_type'] = Variable<String>(resourceType.value);
    }
    if (effectiveDate.present) {
      map['effective_date'] = Variable<DateTime>(effectiveDate.value);
    }
    if (codeSystem.present) {
      map['code_system'] = Variable<String>(codeSystem.value);
    }
    if (codeValue.present) {
      map['code_value'] = Variable<String>(codeValue.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (numericValue.present) {
      map['numeric_value'] = Variable<double>(numericValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (referenceLow.present) {
      map['reference_low'] = Variable<double>(referenceLow.value);
    }
    if (referenceHigh.present) {
      map['reference_high'] = Variable<double>(referenceHigh.value);
    }
    if (statusFlag.present) {
      map['status_flag'] = Variable<String>(statusFlag.value);
    }
    if (fhirJson.present) {
      map['fhir_json'] = Variable<String>(fhirJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FhirResourcesCompanion(')
          ..write('resourceId: $resourceId, ')
          ..write('patientId: $patientId, ')
          ..write('sourceArtifactId: $sourceArtifactId, ')
          ..write('resourceType: $resourceType, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('codeSystem: $codeSystem, ')
          ..write('codeValue: $codeValue, ')
          ..write('displayName: $displayName, ')
          ..write('numericValue: $numericValue, ')
          ..write('unit: $unit, ')
          ..write('referenceLow: $referenceLow, ')
          ..write('referenceHigh: $referenceHigh, ')
          ..write('statusFlag: $statusFlag, ')
          ..write('fhirJson: $fhirJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatSessionsTable extends ChatSessions
    with TableInfo<$ChatSessionsTable, ChatSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patient_profiles (patient_id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('New conversation'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    patientId,
    title,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  ChatSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatSession(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChatSessionsTable createAlias(String alias) {
    return $ChatSessionsTable(attachedDatabase, alias);
  }
}

class ChatSession extends DataClass implements Insertable<ChatSession> {
  final String sessionId;
  final String patientId;
  final String title;
  final DateTime createdAt;
  const ChatSession({
    required this.sessionId,
    required this.patientId,
    required this.title,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['patient_id'] = Variable<String>(patientId);
    map['title'] = Variable<String>(title);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ChatSessionsCompanion toCompanion(bool nullToAbsent) {
    return ChatSessionsCompanion(
      sessionId: Value(sessionId),
      patientId: Value(patientId),
      title: Value(title),
      createdAt: Value(createdAt),
    );
  }

  factory ChatSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatSession(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      title: serializer.fromJson<String>(json['title']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'patientId': serializer.toJson<String>(patientId),
      'title': serializer.toJson<String>(title),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ChatSession copyWith({
    String? sessionId,
    String? patientId,
    String? title,
    DateTime? createdAt,
  }) => ChatSession(
    sessionId: sessionId ?? this.sessionId,
    patientId: patientId ?? this.patientId,
    title: title ?? this.title,
    createdAt: createdAt ?? this.createdAt,
  );
  ChatSession copyWithCompanion(ChatSessionsCompanion data) {
    return ChatSession(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      title: data.title.present ? data.title.value : this.title,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatSession(')
          ..write('sessionId: $sessionId, ')
          ..write('patientId: $patientId, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sessionId, patientId, title, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatSession &&
          other.sessionId == this.sessionId &&
          other.patientId == this.patientId &&
          other.title == this.title &&
          other.createdAt == this.createdAt);
}

class ChatSessionsCompanion extends UpdateCompanion<ChatSession> {
  final Value<String> sessionId;
  final Value<String> patientId;
  final Value<String> title;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ChatSessionsCompanion({
    this.sessionId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatSessionsCompanion.insert({
    required String sessionId,
    required String patientId,
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       patientId = Value(patientId);
  static Insertable<ChatSession> custom({
    Expression<String>? sessionId,
    Expression<String>? patientId,
    Expression<String>? title,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (patientId != null) 'patient_id': patientId,
      if (title != null) 'title': title,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatSessionsCompanion copyWith({
    Value<String>? sessionId,
    Value<String>? patientId,
    Value<String>? title,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ChatSessionsCompanion(
      sessionId: sessionId ?? this.sessionId,
      patientId: patientId ?? this.patientId,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatSessionsCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('patientId: $patientId, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatMessagesTable extends ChatMessages
    with TableInfo<$ChatMessagesTable, ChatMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chat_sessions (session_id)',
    ),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deepThinkMeta = const VerificationMeta(
    'deepThink',
  );
  @override
  late final GeneratedColumn<bool> deepThink = GeneratedColumn<bool>(
    'deep_think',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deep_think" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _citationsJsonMeta = const VerificationMeta(
    'citationsJson',
  );
  @override
  late final GeneratedColumn<String> citationsJson = GeneratedColumn<String>(
    'citations_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _toolCallsJsonMeta = const VerificationMeta(
    'toolCallsJson',
  );
  @override
  late final GeneratedColumn<String> toolCallsJson = GeneratedColumn<String>(
    'tool_calls_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    messageId,
    sessionId,
    role,
    body,
    deepThink,
    citationsJson,
    toolCallsJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('deep_think')) {
      context.handle(
        _deepThinkMeta,
        deepThink.isAcceptableOrUnknown(data['deep_think']!, _deepThinkMeta),
      );
    }
    if (data.containsKey('citations_json')) {
      context.handle(
        _citationsJsonMeta,
        citationsJson.isAcceptableOrUnknown(
          data['citations_json']!,
          _citationsJsonMeta,
        ),
      );
    }
    if (data.containsKey('tool_calls_json')) {
      context.handle(
        _toolCallsJsonMeta,
        toolCallsJson.isAcceptableOrUnknown(
          data['tool_calls_json']!,
          _toolCallsJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId};
  @override
  ChatMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMessage(
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      deepThink: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deep_think'],
      )!,
      citationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citations_json'],
      )!,
      toolCallsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tool_calls_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChatMessagesTable createAlias(String alias) {
    return $ChatMessagesTable(attachedDatabase, alias);
  }
}

class ChatMessage extends DataClass implements Insertable<ChatMessage> {
  final String messageId;
  final String sessionId;
  final String role;
  final String body;
  final bool deepThink;
  final String citationsJson;
  final String toolCallsJson;
  final DateTime createdAt;
  const ChatMessage({
    required this.messageId,
    required this.sessionId,
    required this.role,
    required this.body,
    required this.deepThink,
    required this.citationsJson,
    required this.toolCallsJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['message_id'] = Variable<String>(messageId);
    map['session_id'] = Variable<String>(sessionId);
    map['role'] = Variable<String>(role);
    map['body'] = Variable<String>(body);
    map['deep_think'] = Variable<bool>(deepThink);
    map['citations_json'] = Variable<String>(citationsJson);
    map['tool_calls_json'] = Variable<String>(toolCallsJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ChatMessagesCompanion toCompanion(bool nullToAbsent) {
    return ChatMessagesCompanion(
      messageId: Value(messageId),
      sessionId: Value(sessionId),
      role: Value(role),
      body: Value(body),
      deepThink: Value(deepThink),
      citationsJson: Value(citationsJson),
      toolCallsJson: Value(toolCallsJson),
      createdAt: Value(createdAt),
    );
  }

  factory ChatMessage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMessage(
      messageId: serializer.fromJson<String>(json['messageId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      role: serializer.fromJson<String>(json['role']),
      body: serializer.fromJson<String>(json['body']),
      deepThink: serializer.fromJson<bool>(json['deepThink']),
      citationsJson: serializer.fromJson<String>(json['citationsJson']),
      toolCallsJson: serializer.fromJson<String>(json['toolCallsJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'messageId': serializer.toJson<String>(messageId),
      'sessionId': serializer.toJson<String>(sessionId),
      'role': serializer.toJson<String>(role),
      'body': serializer.toJson<String>(body),
      'deepThink': serializer.toJson<bool>(deepThink),
      'citationsJson': serializer.toJson<String>(citationsJson),
      'toolCallsJson': serializer.toJson<String>(toolCallsJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ChatMessage copyWith({
    String? messageId,
    String? sessionId,
    String? role,
    String? body,
    bool? deepThink,
    String? citationsJson,
    String? toolCallsJson,
    DateTime? createdAt,
  }) => ChatMessage(
    messageId: messageId ?? this.messageId,
    sessionId: sessionId ?? this.sessionId,
    role: role ?? this.role,
    body: body ?? this.body,
    deepThink: deepThink ?? this.deepThink,
    citationsJson: citationsJson ?? this.citationsJson,
    toolCallsJson: toolCallsJson ?? this.toolCallsJson,
    createdAt: createdAt ?? this.createdAt,
  );
  ChatMessage copyWithCompanion(ChatMessagesCompanion data) {
    return ChatMessage(
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      role: data.role.present ? data.role.value : this.role,
      body: data.body.present ? data.body.value : this.body,
      deepThink: data.deepThink.present ? data.deepThink.value : this.deepThink,
      citationsJson: data.citationsJson.present
          ? data.citationsJson.value
          : this.citationsJson,
      toolCallsJson: data.toolCallsJson.present
          ? data.toolCallsJson.value
          : this.toolCallsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessage(')
          ..write('messageId: $messageId, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('body: $body, ')
          ..write('deepThink: $deepThink, ')
          ..write('citationsJson: $citationsJson, ')
          ..write('toolCallsJson: $toolCallsJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    messageId,
    sessionId,
    role,
    body,
    deepThink,
    citationsJson,
    toolCallsJson,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMessage &&
          other.messageId == this.messageId &&
          other.sessionId == this.sessionId &&
          other.role == this.role &&
          other.body == this.body &&
          other.deepThink == this.deepThink &&
          other.citationsJson == this.citationsJson &&
          other.toolCallsJson == this.toolCallsJson &&
          other.createdAt == this.createdAt);
}

class ChatMessagesCompanion extends UpdateCompanion<ChatMessage> {
  final Value<String> messageId;
  final Value<String> sessionId;
  final Value<String> role;
  final Value<String> body;
  final Value<bool> deepThink;
  final Value<String> citationsJson;
  final Value<String> toolCallsJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ChatMessagesCompanion({
    this.messageId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.role = const Value.absent(),
    this.body = const Value.absent(),
    this.deepThink = const Value.absent(),
    this.citationsJson = const Value.absent(),
    this.toolCallsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatMessagesCompanion.insert({
    required String messageId,
    required String sessionId,
    required String role,
    required String body,
    this.deepThink = const Value.absent(),
    this.citationsJson = const Value.absent(),
    this.toolCallsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : messageId = Value(messageId),
       sessionId = Value(sessionId),
       role = Value(role),
       body = Value(body);
  static Insertable<ChatMessage> custom({
    Expression<String>? messageId,
    Expression<String>? sessionId,
    Expression<String>? role,
    Expression<String>? body,
    Expression<bool>? deepThink,
    Expression<String>? citationsJson,
    Expression<String>? toolCallsJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (messageId != null) 'message_id': messageId,
      if (sessionId != null) 'session_id': sessionId,
      if (role != null) 'role': role,
      if (body != null) 'body': body,
      if (deepThink != null) 'deep_think': deepThink,
      if (citationsJson != null) 'citations_json': citationsJson,
      if (toolCallsJson != null) 'tool_calls_json': toolCallsJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatMessagesCompanion copyWith({
    Value<String>? messageId,
    Value<String>? sessionId,
    Value<String>? role,
    Value<String>? body,
    Value<bool>? deepThink,
    Value<String>? citationsJson,
    Value<String>? toolCallsJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ChatMessagesCompanion(
      messageId: messageId ?? this.messageId,
      sessionId: sessionId ?? this.sessionId,
      role: role ?? this.role,
      body: body ?? this.body,
      deepThink: deepThink ?? this.deepThink,
      citationsJson: citationsJson ?? this.citationsJson,
      toolCallsJson: toolCallsJson ?? this.toolCallsJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (deepThink.present) {
      map['deep_think'] = Variable<bool>(deepThink.value);
    }
    if (citationsJson.present) {
      map['citations_json'] = Variable<String>(citationsJson.value);
    }
    if (toolCallsJson.present) {
      map['tool_calls_json'] = Variable<String>(toolCallsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesCompanion(')
          ..write('messageId: $messageId, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('body: $body, ')
          ..write('deepThink: $deepThink, ')
          ..write('citationsJson: $citationsJson, ')
          ..write('toolCallsJson: $toolCallsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$VaultDatabase extends GeneratedDatabase {
  _$VaultDatabase(QueryExecutor e) : super(e);
  $VaultDatabaseManager get managers => $VaultDatabaseManager(this);
  late final $PatientProfilesTable patientProfiles = $PatientProfilesTable(
    this,
  );
  late final $SourceArtifactsTable sourceArtifacts = $SourceArtifactsTable(
    this,
  );
  late final $FhirResourcesTable fhirResources = $FhirResourcesTable(this);
  late final $ChatSessionsTable chatSessions = $ChatSessionsTable(this);
  late final $ChatMessagesTable chatMessages = $ChatMessagesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    patientProfiles,
    sourceArtifacts,
    fhirResources,
    chatSessions,
    chatMessages,
  ];
}

typedef $$PatientProfilesTableCreateCompanionBuilder =
    PatientProfilesCompanion Function({
      required String patientId,
      required String fullName,
      Value<DateTime?> dateOfBirth,
      Value<String?> sex,
      Value<String?> bloodGroup,
      Value<String?> emergencyContact,
      Value<String> role,
      Value<String> fhirPatientJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$PatientProfilesTableUpdateCompanionBuilder =
    PatientProfilesCompanion Function({
      Value<String> patientId,
      Value<String> fullName,
      Value<DateTime?> dateOfBirth,
      Value<String?> sex,
      Value<String?> bloodGroup,
      Value<String?> emergencyContact,
      Value<String> role,
      Value<String> fhirPatientJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PatientProfilesTableReferences
    extends
        BaseReferences<_$VaultDatabase, $PatientProfilesTable, PatientProfile> {
  $$PatientProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SourceArtifactsTable, List<SourceArtifact>>
  _sourceArtifactsRefsTable(_$VaultDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sourceArtifacts,
        aliasName: $_aliasNameGenerator(
          db.patientProfiles.patientId,
          db.sourceArtifacts.patientId,
        ),
      );

  $$SourceArtifactsTableProcessedTableManager get sourceArtifactsRefs {
    final manager =
        $$SourceArtifactsTableTableManager($_db, $_db.sourceArtifacts).filter(
          (f) => f.patientId.patientId.sqlEquals(
            $_itemColumn<String>('patient_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _sourceArtifactsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FhirResourcesTable, List<FhirResource>>
  _fhirResourcesRefsTable(_$VaultDatabase db) => MultiTypedResultKey.fromTable(
    db.fhirResources,
    aliasName: $_aliasNameGenerator(
      db.patientProfiles.patientId,
      db.fhirResources.patientId,
    ),
  );

  $$FhirResourcesTableProcessedTableManager get fhirResourcesRefs {
    final manager = $$FhirResourcesTableTableManager($_db, $_db.fhirResources)
        .filter(
          (f) => f.patientId.patientId.sqlEquals(
            $_itemColumn<String>('patient_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_fhirResourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChatSessionsTable, List<ChatSession>>
  _chatSessionsRefsTable(_$VaultDatabase db) => MultiTypedResultKey.fromTable(
    db.chatSessions,
    aliasName: $_aliasNameGenerator(
      db.patientProfiles.patientId,
      db.chatSessions.patientId,
    ),
  );

  $$ChatSessionsTableProcessedTableManager get chatSessionsRefs {
    final manager = $$ChatSessionsTableTableManager($_db, $_db.chatSessions)
        .filter(
          (f) => f.patientId.patientId.sqlEquals(
            $_itemColumn<String>('patient_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_chatSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PatientProfilesTableFilterComposer
    extends Composer<_$VaultDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get patientId => $composableBuilder(
    column: $table.patientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fhirPatientJson => $composableBuilder(
    column: $table.fhirPatientJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sourceArtifactsRefs(
    Expression<bool> Function($$SourceArtifactsTableFilterComposer f) f,
  ) {
    final $$SourceArtifactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.sourceArtifacts,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceArtifactsTableFilterComposer(
            $db: $db,
            $table: $db.sourceArtifacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fhirResourcesRefs(
    Expression<bool> Function($$FhirResourcesTableFilterComposer f) f,
  ) {
    final $$FhirResourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.fhirResources,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FhirResourcesTableFilterComposer(
            $db: $db,
            $table: $db.fhirResources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chatSessionsRefs(
    Expression<bool> Function($$ChatSessionsTableFilterComposer f) f,
  ) {
    final $$ChatSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.chatSessions,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatSessionsTableFilterComposer(
            $db: $db,
            $table: $db.chatSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientProfilesTableOrderingComposer
    extends Composer<_$VaultDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get patientId => $composableBuilder(
    column: $table.patientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fhirPatientJson => $composableBuilder(
    column: $table.fhirPatientJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientProfilesTableAnnotationComposer
    extends Composer<_$VaultDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get fhirPatientJson => $composableBuilder(
    column: $table.fhirPatientJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> sourceArtifactsRefs<T extends Object>(
    Expression<T> Function($$SourceArtifactsTableAnnotationComposer a) f,
  ) {
    final $$SourceArtifactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.sourceArtifacts,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceArtifactsTableAnnotationComposer(
            $db: $db,
            $table: $db.sourceArtifacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fhirResourcesRefs<T extends Object>(
    Expression<T> Function($$FhirResourcesTableAnnotationComposer a) f,
  ) {
    final $$FhirResourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.fhirResources,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FhirResourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.fhirResources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chatSessionsRefs<T extends Object>(
    Expression<T> Function($$ChatSessionsTableAnnotationComposer a) f,
  ) {
    final $$ChatSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.chatSessions,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.chatSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientProfilesTableTableManager
    extends
        RootTableManager<
          _$VaultDatabase,
          $PatientProfilesTable,
          PatientProfile,
          $$PatientProfilesTableFilterComposer,
          $$PatientProfilesTableOrderingComposer,
          $$PatientProfilesTableAnnotationComposer,
          $$PatientProfilesTableCreateCompanionBuilder,
          $$PatientProfilesTableUpdateCompanionBuilder,
          (PatientProfile, $$PatientProfilesTableReferences),
          PatientProfile,
          PrefetchHooks Function({
            bool sourceArtifactsRefs,
            bool fhirResourcesRefs,
            bool chatSessionsRefs,
          })
        > {
  $$PatientProfilesTableTableManager(
    _$VaultDatabase db,
    $PatientProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> patientId = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> fhirPatientJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientProfilesCompanion(
                patientId: patientId,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                sex: sex,
                bloodGroup: bloodGroup,
                emergencyContact: emergencyContact,
                role: role,
                fhirPatientJson: fhirPatientJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String patientId,
                required String fullName,
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> fhirPatientJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientProfilesCompanion.insert(
                patientId: patientId,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                sex: sex,
                bloodGroup: bloodGroup,
                emergencyContact: emergencyContact,
                role: role,
                fhirPatientJson: fhirPatientJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PatientProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sourceArtifactsRefs = false,
                fhirResourcesRefs = false,
                chatSessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sourceArtifactsRefs) db.sourceArtifacts,
                    if (fhirResourcesRefs) db.fhirResources,
                    if (chatSessionsRefs) db.chatSessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sourceArtifactsRefs)
                        await $_getPrefetchedData<
                          PatientProfile,
                          $PatientProfilesTable,
                          SourceArtifact
                        >(
                          currentTable: table,
                          referencedTable: $$PatientProfilesTableReferences
                              ._sourceArtifactsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).sourceArtifactsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.patientId,
                              ),
                          typedResults: items,
                        ),
                      if (fhirResourcesRefs)
                        await $_getPrefetchedData<
                          PatientProfile,
                          $PatientProfilesTable,
                          FhirResource
                        >(
                          currentTable: table,
                          referencedTable: $$PatientProfilesTableReferences
                              ._fhirResourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).fhirResourcesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.patientId,
                              ),
                          typedResults: items,
                        ),
                      if (chatSessionsRefs)
                        await $_getPrefetchedData<
                          PatientProfile,
                          $PatientProfilesTable,
                          ChatSession
                        >(
                          currentTable: table,
                          referencedTable: $$PatientProfilesTableReferences
                              ._chatSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).chatSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.patientId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PatientProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$VaultDatabase,
      $PatientProfilesTable,
      PatientProfile,
      $$PatientProfilesTableFilterComposer,
      $$PatientProfilesTableOrderingComposer,
      $$PatientProfilesTableAnnotationComposer,
      $$PatientProfilesTableCreateCompanionBuilder,
      $$PatientProfilesTableUpdateCompanionBuilder,
      (PatientProfile, $$PatientProfilesTableReferences),
      PatientProfile,
      PrefetchHooks Function({
        bool sourceArtifactsRefs,
        bool fhirResourcesRefs,
        bool chatSessionsRefs,
      })
    >;
typedef $$SourceArtifactsTableCreateCompanionBuilder =
    SourceArtifactsCompanion Function({
      required String artifactId,
      required String patientId,
      required String mediaType,
      Value<String?> encryptedFilePath,
      required String sha256Hash,
      Value<DateTime> capturedAt,
      Value<String> ingestionStatus,
      Value<String?> errorMessage,
      Value<String> title,
      Value<int> rowid,
    });
typedef $$SourceArtifactsTableUpdateCompanionBuilder =
    SourceArtifactsCompanion Function({
      Value<String> artifactId,
      Value<String> patientId,
      Value<String> mediaType,
      Value<String?> encryptedFilePath,
      Value<String> sha256Hash,
      Value<DateTime> capturedAt,
      Value<String> ingestionStatus,
      Value<String?> errorMessage,
      Value<String> title,
      Value<int> rowid,
    });

final class $$SourceArtifactsTableReferences
    extends
        BaseReferences<_$VaultDatabase, $SourceArtifactsTable, SourceArtifact> {
  $$SourceArtifactsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientProfilesTable _patientIdTable(_$VaultDatabase db) =>
      db.patientProfiles.createAlias(
        $_aliasNameGenerator(
          db.sourceArtifacts.patientId,
          db.patientProfiles.patientId,
        ),
      );

  $$PatientProfilesTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientProfilesTableTableManager(
      $_db,
      $_db.patientProfiles,
    ).filter((f) => f.patientId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FhirResourcesTable, List<FhirResource>>
  _fhirResourcesRefsTable(_$VaultDatabase db) => MultiTypedResultKey.fromTable(
    db.fhirResources,
    aliasName: $_aliasNameGenerator(
      db.sourceArtifacts.artifactId,
      db.fhirResources.sourceArtifactId,
    ),
  );

  $$FhirResourcesTableProcessedTableManager get fhirResourcesRefs {
    final manager = $$FhirResourcesTableTableManager($_db, $_db.fhirResources)
        .filter(
          (f) => f.sourceArtifactId.artifactId.sqlEquals(
            $_itemColumn<String>('artifact_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_fhirResourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SourceArtifactsTableFilterComposer
    extends Composer<_$VaultDatabase, $SourceArtifactsTable> {
  $$SourceArtifactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get artifactId => $composableBuilder(
    column: $table.artifactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get encryptedFilePath => $composableBuilder(
    column: $table.encryptedFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ingestionStatus => $composableBuilder(
    column: $table.ingestionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientProfilesTableFilterComposer get patientId {
    final $$PatientProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableFilterComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> fhirResourcesRefs(
    Expression<bool> Function($$FhirResourcesTableFilterComposer f) f,
  ) {
    final $$FhirResourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.artifactId,
      referencedTable: $db.fhirResources,
      getReferencedColumn: (t) => t.sourceArtifactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FhirResourcesTableFilterComposer(
            $db: $db,
            $table: $db.fhirResources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceArtifactsTableOrderingComposer
    extends Composer<_$VaultDatabase, $SourceArtifactsTable> {
  $$SourceArtifactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get artifactId => $composableBuilder(
    column: $table.artifactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get encryptedFilePath => $composableBuilder(
    column: $table.encryptedFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingestionStatus => $composableBuilder(
    column: $table.ingestionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientProfilesTableOrderingComposer get patientId {
    final $$PatientProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SourceArtifactsTableAnnotationComposer
    extends Composer<_$VaultDatabase, $SourceArtifactsTable> {
  $$SourceArtifactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get artifactId => $composableBuilder(
    column: $table.artifactId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get encryptedFilePath => $composableBuilder(
    column: $table.encryptedFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ingestionStatus => $composableBuilder(
    column: $table.ingestionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  $$PatientProfilesTableAnnotationComposer get patientId {
    final $$PatientProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> fhirResourcesRefs<T extends Object>(
    Expression<T> Function($$FhirResourcesTableAnnotationComposer a) f,
  ) {
    final $$FhirResourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.artifactId,
      referencedTable: $db.fhirResources,
      getReferencedColumn: (t) => t.sourceArtifactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FhirResourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.fhirResources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceArtifactsTableTableManager
    extends
        RootTableManager<
          _$VaultDatabase,
          $SourceArtifactsTable,
          SourceArtifact,
          $$SourceArtifactsTableFilterComposer,
          $$SourceArtifactsTableOrderingComposer,
          $$SourceArtifactsTableAnnotationComposer,
          $$SourceArtifactsTableCreateCompanionBuilder,
          $$SourceArtifactsTableUpdateCompanionBuilder,
          (SourceArtifact, $$SourceArtifactsTableReferences),
          SourceArtifact,
          PrefetchHooks Function({bool patientId, bool fhirResourcesRefs})
        > {
  $$SourceArtifactsTableTableManager(
    _$VaultDatabase db,
    $SourceArtifactsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourceArtifactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourceArtifactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourceArtifactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> artifactId = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String?> encryptedFilePath = const Value.absent(),
                Value<String> sha256Hash = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<String> ingestionStatus = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SourceArtifactsCompanion(
                artifactId: artifactId,
                patientId: patientId,
                mediaType: mediaType,
                encryptedFilePath: encryptedFilePath,
                sha256Hash: sha256Hash,
                capturedAt: capturedAt,
                ingestionStatus: ingestionStatus,
                errorMessage: errorMessage,
                title: title,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String artifactId,
                required String patientId,
                required String mediaType,
                Value<String?> encryptedFilePath = const Value.absent(),
                required String sha256Hash,
                Value<DateTime> capturedAt = const Value.absent(),
                Value<String> ingestionStatus = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SourceArtifactsCompanion.insert(
                artifactId: artifactId,
                patientId: patientId,
                mediaType: mediaType,
                encryptedFilePath: encryptedFilePath,
                sha256Hash: sha256Hash,
                capturedAt: capturedAt,
                ingestionStatus: ingestionStatus,
                errorMessage: errorMessage,
                title: title,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SourceArtifactsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, fhirResourcesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (fhirResourcesRefs) db.fhirResources,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$SourceArtifactsTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$SourceArtifactsTableReferences
                                            ._patientIdTable(db)
                                            .patientId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (fhirResourcesRefs)
                        await $_getPrefetchedData<
                          SourceArtifact,
                          $SourceArtifactsTable,
                          FhirResource
                        >(
                          currentTable: table,
                          referencedTable: $$SourceArtifactsTableReferences
                              ._fhirResourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SourceArtifactsTableReferences(
                                db,
                                table,
                                p0,
                              ).fhirResourcesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceArtifactId == item.artifactId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SourceArtifactsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaultDatabase,
      $SourceArtifactsTable,
      SourceArtifact,
      $$SourceArtifactsTableFilterComposer,
      $$SourceArtifactsTableOrderingComposer,
      $$SourceArtifactsTableAnnotationComposer,
      $$SourceArtifactsTableCreateCompanionBuilder,
      $$SourceArtifactsTableUpdateCompanionBuilder,
      (SourceArtifact, $$SourceArtifactsTableReferences),
      SourceArtifact,
      PrefetchHooks Function({bool patientId, bool fhirResourcesRefs})
    >;
typedef $$FhirResourcesTableCreateCompanionBuilder =
    FhirResourcesCompanion Function({
      required String resourceId,
      required String patientId,
      required String sourceArtifactId,
      required String resourceType,
      Value<DateTime?> effectiveDate,
      Value<String?> codeSystem,
      Value<String?> codeValue,
      required String displayName,
      Value<double?> numericValue,
      Value<String?> unit,
      Value<double?> referenceLow,
      Value<double?> referenceHigh,
      Value<String> statusFlag,
      Value<String> fhirJson,
      Value<int> rowid,
    });
typedef $$FhirResourcesTableUpdateCompanionBuilder =
    FhirResourcesCompanion Function({
      Value<String> resourceId,
      Value<String> patientId,
      Value<String> sourceArtifactId,
      Value<String> resourceType,
      Value<DateTime?> effectiveDate,
      Value<String?> codeSystem,
      Value<String?> codeValue,
      Value<String> displayName,
      Value<double?> numericValue,
      Value<String?> unit,
      Value<double?> referenceLow,
      Value<double?> referenceHigh,
      Value<String> statusFlag,
      Value<String> fhirJson,
      Value<int> rowid,
    });

final class $$FhirResourcesTableReferences
    extends BaseReferences<_$VaultDatabase, $FhirResourcesTable, FhirResource> {
  $$FhirResourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientProfilesTable _patientIdTable(_$VaultDatabase db) =>
      db.patientProfiles.createAlias(
        $_aliasNameGenerator(
          db.fhirResources.patientId,
          db.patientProfiles.patientId,
        ),
      );

  $$PatientProfilesTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientProfilesTableTableManager(
      $_db,
      $_db.patientProfiles,
    ).filter((f) => f.patientId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SourceArtifactsTable _sourceArtifactIdTable(_$VaultDatabase db) =>
      db.sourceArtifacts.createAlias(
        $_aliasNameGenerator(
          db.fhirResources.sourceArtifactId,
          db.sourceArtifacts.artifactId,
        ),
      );

  $$SourceArtifactsTableProcessedTableManager get sourceArtifactId {
    final $_column = $_itemColumn<String>('source_artifact_id')!;

    final manager = $$SourceArtifactsTableTableManager(
      $_db,
      $_db.sourceArtifacts,
    ).filter((f) => f.artifactId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceArtifactIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FhirResourcesTableFilterComposer
    extends Composer<_$VaultDatabase, $FhirResourcesTable> {
  $$FhirResourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get resourceId => $composableBuilder(
    column: $table.resourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resourceType => $composableBuilder(
    column: $table.resourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codeSystem => $composableBuilder(
    column: $table.codeSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codeValue => $composableBuilder(
    column: $table.codeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get numericValue => $composableBuilder(
    column: $table.numericValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get referenceLow => $composableBuilder(
    column: $table.referenceLow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get referenceHigh => $composableBuilder(
    column: $table.referenceHigh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusFlag => $composableBuilder(
    column: $table.statusFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fhirJson => $composableBuilder(
    column: $table.fhirJson,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientProfilesTableFilterComposer get patientId {
    final $$PatientProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableFilterComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourceArtifactsTableFilterComposer get sourceArtifactId {
    final $$SourceArtifactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceArtifactId,
      referencedTable: $db.sourceArtifacts,
      getReferencedColumn: (t) => t.artifactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceArtifactsTableFilterComposer(
            $db: $db,
            $table: $db.sourceArtifacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FhirResourcesTableOrderingComposer
    extends Composer<_$VaultDatabase, $FhirResourcesTable> {
  $$FhirResourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get resourceId => $composableBuilder(
    column: $table.resourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resourceType => $composableBuilder(
    column: $table.resourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codeSystem => $composableBuilder(
    column: $table.codeSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codeValue => $composableBuilder(
    column: $table.codeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get numericValue => $composableBuilder(
    column: $table.numericValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get referenceLow => $composableBuilder(
    column: $table.referenceLow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get referenceHigh => $composableBuilder(
    column: $table.referenceHigh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusFlag => $composableBuilder(
    column: $table.statusFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fhirJson => $composableBuilder(
    column: $table.fhirJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientProfilesTableOrderingComposer get patientId {
    final $$PatientProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourceArtifactsTableOrderingComposer get sourceArtifactId {
    final $$SourceArtifactsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceArtifactId,
      referencedTable: $db.sourceArtifacts,
      getReferencedColumn: (t) => t.artifactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceArtifactsTableOrderingComposer(
            $db: $db,
            $table: $db.sourceArtifacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FhirResourcesTableAnnotationComposer
    extends Composer<_$VaultDatabase, $FhirResourcesTable> {
  $$FhirResourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get resourceId => $composableBuilder(
    column: $table.resourceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resourceType => $composableBuilder(
    column: $table.resourceType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codeSystem => $composableBuilder(
    column: $table.codeSystem,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codeValue =>
      $composableBuilder(column: $table.codeValue, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get numericValue => $composableBuilder(
    column: $table.numericValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get referenceLow => $composableBuilder(
    column: $table.referenceLow,
    builder: (column) => column,
  );

  GeneratedColumn<double> get referenceHigh => $composableBuilder(
    column: $table.referenceHigh,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statusFlag => $composableBuilder(
    column: $table.statusFlag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fhirJson =>
      $composableBuilder(column: $table.fhirJson, builder: (column) => column);

  $$PatientProfilesTableAnnotationComposer get patientId {
    final $$PatientProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourceArtifactsTableAnnotationComposer get sourceArtifactId {
    final $$SourceArtifactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceArtifactId,
      referencedTable: $db.sourceArtifacts,
      getReferencedColumn: (t) => t.artifactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceArtifactsTableAnnotationComposer(
            $db: $db,
            $table: $db.sourceArtifacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FhirResourcesTableTableManager
    extends
        RootTableManager<
          _$VaultDatabase,
          $FhirResourcesTable,
          FhirResource,
          $$FhirResourcesTableFilterComposer,
          $$FhirResourcesTableOrderingComposer,
          $$FhirResourcesTableAnnotationComposer,
          $$FhirResourcesTableCreateCompanionBuilder,
          $$FhirResourcesTableUpdateCompanionBuilder,
          (FhirResource, $$FhirResourcesTableReferences),
          FhirResource,
          PrefetchHooks Function({bool patientId, bool sourceArtifactId})
        > {
  $$FhirResourcesTableTableManager(
    _$VaultDatabase db,
    $FhirResourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FhirResourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FhirResourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FhirResourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> resourceId = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> sourceArtifactId = const Value.absent(),
                Value<String> resourceType = const Value.absent(),
                Value<DateTime?> effectiveDate = const Value.absent(),
                Value<String?> codeSystem = const Value.absent(),
                Value<String?> codeValue = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<double?> numericValue = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<double?> referenceLow = const Value.absent(),
                Value<double?> referenceHigh = const Value.absent(),
                Value<String> statusFlag = const Value.absent(),
                Value<String> fhirJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FhirResourcesCompanion(
                resourceId: resourceId,
                patientId: patientId,
                sourceArtifactId: sourceArtifactId,
                resourceType: resourceType,
                effectiveDate: effectiveDate,
                codeSystem: codeSystem,
                codeValue: codeValue,
                displayName: displayName,
                numericValue: numericValue,
                unit: unit,
                referenceLow: referenceLow,
                referenceHigh: referenceHigh,
                statusFlag: statusFlag,
                fhirJson: fhirJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String resourceId,
                required String patientId,
                required String sourceArtifactId,
                required String resourceType,
                Value<DateTime?> effectiveDate = const Value.absent(),
                Value<String?> codeSystem = const Value.absent(),
                Value<String?> codeValue = const Value.absent(),
                required String displayName,
                Value<double?> numericValue = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<double?> referenceLow = const Value.absent(),
                Value<double?> referenceHigh = const Value.absent(),
                Value<String> statusFlag = const Value.absent(),
                Value<String> fhirJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FhirResourcesCompanion.insert(
                resourceId: resourceId,
                patientId: patientId,
                sourceArtifactId: sourceArtifactId,
                resourceType: resourceType,
                effectiveDate: effectiveDate,
                codeSystem: codeSystem,
                codeValue: codeValue,
                displayName: displayName,
                numericValue: numericValue,
                unit: unit,
                referenceLow: referenceLow,
                referenceHigh: referenceHigh,
                statusFlag: statusFlag,
                fhirJson: fhirJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FhirResourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, sourceArtifactId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$FhirResourcesTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$FhirResourcesTableReferences
                                            ._patientIdTable(db)
                                            .patientId,
                                  )
                                  as T;
                        }
                        if (sourceArtifactId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceArtifactId,
                                    referencedTable:
                                        $$FhirResourcesTableReferences
                                            ._sourceArtifactIdTable(db),
                                    referencedColumn:
                                        $$FhirResourcesTableReferences
                                            ._sourceArtifactIdTable(db)
                                            .artifactId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$FhirResourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$VaultDatabase,
      $FhirResourcesTable,
      FhirResource,
      $$FhirResourcesTableFilterComposer,
      $$FhirResourcesTableOrderingComposer,
      $$FhirResourcesTableAnnotationComposer,
      $$FhirResourcesTableCreateCompanionBuilder,
      $$FhirResourcesTableUpdateCompanionBuilder,
      (FhirResource, $$FhirResourcesTableReferences),
      FhirResource,
      PrefetchHooks Function({bool patientId, bool sourceArtifactId})
    >;
typedef $$ChatSessionsTableCreateCompanionBuilder =
    ChatSessionsCompanion Function({
      required String sessionId,
      required String patientId,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ChatSessionsTableUpdateCompanionBuilder =
    ChatSessionsCompanion Function({
      Value<String> sessionId,
      Value<String> patientId,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ChatSessionsTableReferences
    extends BaseReferences<_$VaultDatabase, $ChatSessionsTable, ChatSession> {
  $$ChatSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientProfilesTable _patientIdTable(_$VaultDatabase db) =>
      db.patientProfiles.createAlias(
        $_aliasNameGenerator(
          db.chatSessions.patientId,
          db.patientProfiles.patientId,
        ),
      );

  $$PatientProfilesTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientProfilesTableTableManager(
      $_db,
      $_db.patientProfiles,
    ).filter((f) => f.patientId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ChatMessagesTable, List<ChatMessage>>
  _chatMessagesRefsTable(_$VaultDatabase db) => MultiTypedResultKey.fromTable(
    db.chatMessages,
    aliasName: $_aliasNameGenerator(
      db.chatSessions.sessionId,
      db.chatMessages.sessionId,
    ),
  );

  $$ChatMessagesTableProcessedTableManager get chatMessagesRefs {
    final manager = $$ChatMessagesTableTableManager($_db, $_db.chatMessages)
        .filter(
          (f) => f.sessionId.sessionId.sqlEquals(
            $_itemColumn<String>('session_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_chatMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatSessionsTableFilterComposer
    extends Composer<_$VaultDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientProfilesTableFilterComposer get patientId {
    final $$PatientProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableFilterComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> chatMessagesRefs(
    Expression<bool> Function($$ChatMessagesTableFilterComposer f) f,
  ) {
    final $$ChatMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.chatMessages,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMessagesTableFilterComposer(
            $db: $db,
            $table: $db.chatMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatSessionsTableOrderingComposer
    extends Composer<_$VaultDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientProfilesTableOrderingComposer get patientId {
    final $$PatientProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatSessionsTableAnnotationComposer
    extends Composer<_$VaultDatabase, $ChatSessionsTable> {
  $$ChatSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PatientProfilesTableAnnotationComposer get patientId {
    final $$PatientProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientProfiles,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.patientProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> chatMessagesRefs<T extends Object>(
    Expression<T> Function($$ChatMessagesTableAnnotationComposer a) f,
  ) {
    final $$ChatMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.chatMessages,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.chatMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatSessionsTableTableManager
    extends
        RootTableManager<
          _$VaultDatabase,
          $ChatSessionsTable,
          ChatSession,
          $$ChatSessionsTableFilterComposer,
          $$ChatSessionsTableOrderingComposer,
          $$ChatSessionsTableAnnotationComposer,
          $$ChatSessionsTableCreateCompanionBuilder,
          $$ChatSessionsTableUpdateCompanionBuilder,
          (ChatSession, $$ChatSessionsTableReferences),
          ChatSession,
          PrefetchHooks Function({bool patientId, bool chatMessagesRefs})
        > {
  $$ChatSessionsTableTableManager(_$VaultDatabase db, $ChatSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatSessionsCompanion(
                sessionId: sessionId,
                patientId: patientId,
                title: title,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required String patientId,
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatSessionsCompanion.insert(
                sessionId: sessionId,
                patientId: patientId,
                title: title,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChatSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, chatMessagesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chatMessagesRefs) db.chatMessages,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$ChatSessionsTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$ChatSessionsTableReferences
                                            ._patientIdTable(db)
                                            .patientId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chatMessagesRefs)
                        await $_getPrefetchedData<
                          ChatSession,
                          $ChatSessionsTable,
                          ChatMessage
                        >(
                          currentTable: table,
                          referencedTable: $$ChatSessionsTableReferences
                              ._chatMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).chatMessagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.sessionId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChatSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaultDatabase,
      $ChatSessionsTable,
      ChatSession,
      $$ChatSessionsTableFilterComposer,
      $$ChatSessionsTableOrderingComposer,
      $$ChatSessionsTableAnnotationComposer,
      $$ChatSessionsTableCreateCompanionBuilder,
      $$ChatSessionsTableUpdateCompanionBuilder,
      (ChatSession, $$ChatSessionsTableReferences),
      ChatSession,
      PrefetchHooks Function({bool patientId, bool chatMessagesRefs})
    >;
typedef $$ChatMessagesTableCreateCompanionBuilder =
    ChatMessagesCompanion Function({
      required String messageId,
      required String sessionId,
      required String role,
      required String body,
      Value<bool> deepThink,
      Value<String> citationsJson,
      Value<String> toolCallsJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ChatMessagesTableUpdateCompanionBuilder =
    ChatMessagesCompanion Function({
      Value<String> messageId,
      Value<String> sessionId,
      Value<String> role,
      Value<String> body,
      Value<bool> deepThink,
      Value<String> citationsJson,
      Value<String> toolCallsJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ChatMessagesTableReferences
    extends BaseReferences<_$VaultDatabase, $ChatMessagesTable, ChatMessage> {
  $$ChatMessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatSessionsTable _sessionIdTable(_$VaultDatabase db) =>
      db.chatSessions.createAlias(
        $_aliasNameGenerator(
          db.chatMessages.sessionId,
          db.chatSessions.sessionId,
        ),
      );

  $$ChatSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$ChatSessionsTableTableManager(
      $_db,
      $_db.chatSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChatMessagesTableFilterComposer
    extends Composer<_$VaultDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deepThink => $composableBuilder(
    column: $table.deepThink,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationsJson => $composableBuilder(
    column: $table.citationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toolCallsJson => $composableBuilder(
    column: $table.toolCallsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatSessionsTableFilterComposer get sessionId {
    final $$ChatSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.chatSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatSessionsTableFilterComposer(
            $db: $db,
            $table: $db.chatSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMessagesTableOrderingComposer
    extends Composer<_$VaultDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deepThink => $composableBuilder(
    column: $table.deepThink,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationsJson => $composableBuilder(
    column: $table.citationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toolCallsJson => $composableBuilder(
    column: $table.toolCallsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatSessionsTableOrderingComposer get sessionId {
    final $$ChatSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.chatSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.chatSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMessagesTableAnnotationComposer
    extends Composer<_$VaultDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<bool> get deepThink =>
      $composableBuilder(column: $table.deepThink, builder: (column) => column);

  GeneratedColumn<String> get citationsJson => $composableBuilder(
    column: $table.citationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toolCallsJson => $composableBuilder(
    column: $table.toolCallsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ChatSessionsTableAnnotationComposer get sessionId {
    final $$ChatSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.chatSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.chatSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMessagesTableTableManager
    extends
        RootTableManager<
          _$VaultDatabase,
          $ChatMessagesTable,
          ChatMessage,
          $$ChatMessagesTableFilterComposer,
          $$ChatMessagesTableOrderingComposer,
          $$ChatMessagesTableAnnotationComposer,
          $$ChatMessagesTableCreateCompanionBuilder,
          $$ChatMessagesTableUpdateCompanionBuilder,
          (ChatMessage, $$ChatMessagesTableReferences),
          ChatMessage,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ChatMessagesTableTableManager(_$VaultDatabase db, $ChatMessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> messageId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<bool> deepThink = const Value.absent(),
                Value<String> citationsJson = const Value.absent(),
                Value<String> toolCallsJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesCompanion(
                messageId: messageId,
                sessionId: sessionId,
                role: role,
                body: body,
                deepThink: deepThink,
                citationsJson: citationsJson,
                toolCallsJson: toolCallsJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String messageId,
                required String sessionId,
                required String role,
                required String body,
                Value<bool> deepThink = const Value.absent(),
                Value<String> citationsJson = const Value.absent(),
                Value<String> toolCallsJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesCompanion.insert(
                messageId: messageId,
                sessionId: sessionId,
                role: role,
                body: body,
                deepThink: deepThink,
                citationsJson: citationsJson,
                toolCallsJson: toolCallsJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChatMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ChatMessagesTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ChatMessagesTableReferences
                                    ._sessionIdTable(db)
                                    .sessionId,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChatMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$VaultDatabase,
      $ChatMessagesTable,
      ChatMessage,
      $$ChatMessagesTableFilterComposer,
      $$ChatMessagesTableOrderingComposer,
      $$ChatMessagesTableAnnotationComposer,
      $$ChatMessagesTableCreateCompanionBuilder,
      $$ChatMessagesTableUpdateCompanionBuilder,
      (ChatMessage, $$ChatMessagesTableReferences),
      ChatMessage,
      PrefetchHooks Function({bool sessionId})
    >;

class $VaultDatabaseManager {
  final _$VaultDatabase _db;
  $VaultDatabaseManager(this._db);
  $$PatientProfilesTableTableManager get patientProfiles =>
      $$PatientProfilesTableTableManager(_db, _db.patientProfiles);
  $$SourceArtifactsTableTableManager get sourceArtifacts =>
      $$SourceArtifactsTableTableManager(_db, _db.sourceArtifacts);
  $$FhirResourcesTableTableManager get fhirResources =>
      $$FhirResourcesTableTableManager(_db, _db.fhirResources);
  $$ChatSessionsTableTableManager get chatSessions =>
      $$ChatSessionsTableTableManager(_db, _db.chatSessions);
  $$ChatMessagesTableTableManager get chatMessages =>
      $$ChatMessagesTableTableManager(_db, _db.chatMessages);
}
