// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DeviceOwnersTable extends DeviceOwners
    with TableInfo<$DeviceOwnersTable, DeviceOwner> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceOwnersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactNumberMeta = const VerificationMeta(
    'contactNumber',
  );
  @override
  late final GeneratedColumn<String> contactNumber = GeneratedColumn<String>(
    'contact_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    displayName,
    contactNumber,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_owners';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceOwner> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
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
    }
    if (data.containsKey('contact_number')) {
      context.handle(
        _contactNumberMeta,
        contactNumber.isAcceptableOrUnknown(
          data['contact_number']!,
          _contactNumberMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeviceOwner map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceOwner(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      contactNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_number'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DeviceOwnersTable createAlias(String alias) {
    return $DeviceOwnersTable(attachedDatabase, alias);
  }
}

class DeviceOwner extends DataClass implements Insertable<DeviceOwner> {
  final String id;
  final String? email;
  final String? displayName;
  final String? contactNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DeviceOwner({
    required this.id,
    this.email,
    this.displayName,
    this.contactNumber,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || contactNumber != null) {
      map['contact_number'] = Variable<String>(contactNumber);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DeviceOwnersCompanion toCompanion(bool nullToAbsent) {
    return DeviceOwnersCompanion(
      id: Value(id),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      contactNumber: contactNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(contactNumber),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DeviceOwner.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceOwner(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String?>(json['email']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      contactNumber: serializer.fromJson<String?>(json['contactNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String?>(email),
      'displayName': serializer.toJson<String?>(displayName),
      'contactNumber': serializer.toJson<String?>(contactNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DeviceOwner copyWith({
    String? id,
    Value<String?> email = const Value.absent(),
    Value<String?> displayName = const Value.absent(),
    Value<String?> contactNumber = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DeviceOwner(
    id: id ?? this.id,
    email: email.present ? email.value : this.email,
    displayName: displayName.present ? displayName.value : this.displayName,
    contactNumber: contactNumber.present
        ? contactNumber.value
        : this.contactNumber,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DeviceOwner copyWithCompanion(DeviceOwnersCompanion data) {
    return DeviceOwner(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      contactNumber: data.contactNumber.present
          ? data.contactNumber.value
          : this.contactNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceOwner(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('displayName: $displayName, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, email, displayName, contactNumber, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceOwner &&
          other.id == this.id &&
          other.email == this.email &&
          other.displayName == this.displayName &&
          other.contactNumber == this.contactNumber &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DeviceOwnersCompanion extends UpdateCompanion<DeviceOwner> {
  final Value<String> id;
  final Value<String?> email;
  final Value<String?> displayName;
  final Value<String?> contactNumber;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DeviceOwnersCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.displayName = const Value.absent(),
    this.contactNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceOwnersCompanion.insert({
    required String id,
    this.email = const Value.absent(),
    this.displayName = const Value.absent(),
    this.contactNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<DeviceOwner> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? displayName,
    Expression<String>? contactNumber,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (displayName != null) 'display_name': displayName,
      if (contactNumber != null) 'contact_number': contactNumber,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceOwnersCompanion copyWith({
    Value<String>? id,
    Value<String?>? email,
    Value<String?>? displayName,
    Value<String?>? contactNumber,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DeviceOwnersCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      contactNumber: contactNumber ?? this.contactNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (contactNumber.present) {
      map['contact_number'] = Variable<String>(contactNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceOwnersCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('displayName: $displayName, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FeedbackSubmissionsTable extends FeedbackSubmissions
    with TableInfo<$FeedbackSubmissionsTable, FeedbackSubmission> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedbackSubmissionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES device_owners (id)',
    ),
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userEmailMeta = const VerificationMeta(
    'userEmail',
  );
  @override
  late final GeneratedColumn<String> userEmail = GeneratedColumn<String>(
    'user_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactNumberMeta = const VerificationMeta(
    'contactNumber',
  );
  @override
  late final GeneratedColumn<String> contactNumber = GeneratedColumn<String>(
    'contact_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bugDescriptionMeta = const VerificationMeta(
    'bugDescription',
  );
  @override
  late final GeneratedColumn<String> bugDescription = GeneratedColumn<String>(
    'bug_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceInfoMeta = const VerificationMeta(
    'deviceInfo',
  );
  @override
  late final GeneratedColumn<String> deviceInfo = GeneratedColumn<String>(
    'device_info',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    userName,
    userEmail,
    contactNumber,
    bugDescription,
    deviceInfo,
    submittedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedback_submissions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackSubmission> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('user_email')) {
      context.handle(
        _userEmailMeta,
        userEmail.isAcceptableOrUnknown(data['user_email']!, _userEmailMeta),
      );
    } else if (isInserting) {
      context.missing(_userEmailMeta);
    }
    if (data.containsKey('contact_number')) {
      context.handle(
        _contactNumberMeta,
        contactNumber.isAcceptableOrUnknown(
          data['contact_number']!,
          _contactNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactNumberMeta);
    }
    if (data.containsKey('bug_description')) {
      context.handle(
        _bugDescriptionMeta,
        bugDescription.isAcceptableOrUnknown(
          data['bug_description']!,
          _bugDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bugDescriptionMeta);
    }
    if (data.containsKey('device_info')) {
      context.handle(
        _deviceInfoMeta,
        deviceInfo.isAcceptableOrUnknown(data['device_info']!, _deviceInfoMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceInfoMeta);
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackSubmission map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackSubmission(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      userEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_email'],
      )!,
      contactNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_number'],
      )!,
      bugDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bug_description'],
      )!,
      deviceInfo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_info'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      )!,
    );
  }

  @override
  $FeedbackSubmissionsTable createAlias(String alias) {
    return $FeedbackSubmissionsTable(attachedDatabase, alias);
  }
}

class FeedbackSubmission extends DataClass
    implements Insertable<FeedbackSubmission> {
  final int id;
  final String ownerId;
  final String userName;
  final String userEmail;
  final String contactNumber;
  final String bugDescription;
  final String deviceInfo;
  final DateTime submittedAt;
  const FeedbackSubmission({
    required this.id,
    required this.ownerId,
    required this.userName,
    required this.userEmail,
    required this.contactNumber,
    required this.bugDescription,
    required this.deviceInfo,
    required this.submittedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_id'] = Variable<String>(ownerId);
    map['user_name'] = Variable<String>(userName);
    map['user_email'] = Variable<String>(userEmail);
    map['contact_number'] = Variable<String>(contactNumber);
    map['bug_description'] = Variable<String>(bugDescription);
    map['device_info'] = Variable<String>(deviceInfo);
    map['submitted_at'] = Variable<DateTime>(submittedAt);
    return map;
  }

  FeedbackSubmissionsCompanion toCompanion(bool nullToAbsent) {
    return FeedbackSubmissionsCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      userName: Value(userName),
      userEmail: Value(userEmail),
      contactNumber: Value(contactNumber),
      bugDescription: Value(bugDescription),
      deviceInfo: Value(deviceInfo),
      submittedAt: Value(submittedAt),
    );
  }

  factory FeedbackSubmission.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackSubmission(
      id: serializer.fromJson<int>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      userName: serializer.fromJson<String>(json['userName']),
      userEmail: serializer.fromJson<String>(json['userEmail']),
      contactNumber: serializer.fromJson<String>(json['contactNumber']),
      bugDescription: serializer.fromJson<String>(json['bugDescription']),
      deviceInfo: serializer.fromJson<String>(json['deviceInfo']),
      submittedAt: serializer.fromJson<DateTime>(json['submittedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'userName': serializer.toJson<String>(userName),
      'userEmail': serializer.toJson<String>(userEmail),
      'contactNumber': serializer.toJson<String>(contactNumber),
      'bugDescription': serializer.toJson<String>(bugDescription),
      'deviceInfo': serializer.toJson<String>(deviceInfo),
      'submittedAt': serializer.toJson<DateTime>(submittedAt),
    };
  }

  FeedbackSubmission copyWith({
    int? id,
    String? ownerId,
    String? userName,
    String? userEmail,
    String? contactNumber,
    String? bugDescription,
    String? deviceInfo,
    DateTime? submittedAt,
  }) => FeedbackSubmission(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    userName: userName ?? this.userName,
    userEmail: userEmail ?? this.userEmail,
    contactNumber: contactNumber ?? this.contactNumber,
    bugDescription: bugDescription ?? this.bugDescription,
    deviceInfo: deviceInfo ?? this.deviceInfo,
    submittedAt: submittedAt ?? this.submittedAt,
  );
  FeedbackSubmission copyWithCompanion(FeedbackSubmissionsCompanion data) {
    return FeedbackSubmission(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      userName: data.userName.present ? data.userName.value : this.userName,
      userEmail: data.userEmail.present ? data.userEmail.value : this.userEmail,
      contactNumber: data.contactNumber.present
          ? data.contactNumber.value
          : this.contactNumber,
      bugDescription: data.bugDescription.present
          ? data.bugDescription.value
          : this.bugDescription,
      deviceInfo: data.deviceInfo.present
          ? data.deviceInfo.value
          : this.deviceInfo,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackSubmission(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('userName: $userName, ')
          ..write('userEmail: $userEmail, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('bugDescription: $bugDescription, ')
          ..write('deviceInfo: $deviceInfo, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerId,
    userName,
    userEmail,
    contactNumber,
    bugDescription,
    deviceInfo,
    submittedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackSubmission &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.userName == this.userName &&
          other.userEmail == this.userEmail &&
          other.contactNumber == this.contactNumber &&
          other.bugDescription == this.bugDescription &&
          other.deviceInfo == this.deviceInfo &&
          other.submittedAt == this.submittedAt);
}

class FeedbackSubmissionsCompanion extends UpdateCompanion<FeedbackSubmission> {
  final Value<int> id;
  final Value<String> ownerId;
  final Value<String> userName;
  final Value<String> userEmail;
  final Value<String> contactNumber;
  final Value<String> bugDescription;
  final Value<String> deviceInfo;
  final Value<DateTime> submittedAt;
  const FeedbackSubmissionsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.userName = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.contactNumber = const Value.absent(),
    this.bugDescription = const Value.absent(),
    this.deviceInfo = const Value.absent(),
    this.submittedAt = const Value.absent(),
  });
  FeedbackSubmissionsCompanion.insert({
    this.id = const Value.absent(),
    required String ownerId,
    required String userName,
    required String userEmail,
    required String contactNumber,
    required String bugDescription,
    required String deviceInfo,
    this.submittedAt = const Value.absent(),
  }) : ownerId = Value(ownerId),
       userName = Value(userName),
       userEmail = Value(userEmail),
       contactNumber = Value(contactNumber),
       bugDescription = Value(bugDescription),
       deviceInfo = Value(deviceInfo);
  static Insertable<FeedbackSubmission> custom({
    Expression<int>? id,
    Expression<String>? ownerId,
    Expression<String>? userName,
    Expression<String>? userEmail,
    Expression<String>? contactNumber,
    Expression<String>? bugDescription,
    Expression<String>? deviceInfo,
    Expression<DateTime>? submittedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (userName != null) 'user_name': userName,
      if (userEmail != null) 'user_email': userEmail,
      if (contactNumber != null) 'contact_number': contactNumber,
      if (bugDescription != null) 'bug_description': bugDescription,
      if (deviceInfo != null) 'device_info': deviceInfo,
      if (submittedAt != null) 'submitted_at': submittedAt,
    });
  }

  FeedbackSubmissionsCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerId,
    Value<String>? userName,
    Value<String>? userEmail,
    Value<String>? contactNumber,
    Value<String>? bugDescription,
    Value<String>? deviceInfo,
    Value<DateTime>? submittedAt,
  }) {
    return FeedbackSubmissionsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      contactNumber: contactNumber ?? this.contactNumber,
      bugDescription: bugDescription ?? this.bugDescription,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (userEmail.present) {
      map['user_email'] = Variable<String>(userEmail.value);
    }
    if (contactNumber.present) {
      map['contact_number'] = Variable<String>(contactNumber.value);
    }
    if (bugDescription.present) {
      map['bug_description'] = Variable<String>(bugDescription.value);
    }
    if (deviceInfo.present) {
      map['device_info'] = Variable<String>(deviceInfo.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackSubmissionsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('userName: $userName, ')
          ..write('userEmail: $userEmail, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('bugDescription: $bugDescription, ')
          ..write('deviceInfo: $deviceInfo, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }
}

class $MediaAttachmentsTable extends MediaAttachments
    with TableInfo<$MediaAttachmentsTable, MediaAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _submissionIdMeta = const VerificationMeta(
    'submissionId',
  );
  @override
  late final GeneratedColumn<int> submissionId = GeneratedColumn<int>(
    'submission_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES feedback_submissions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
    id,
    submissionId,
    fileName,
    localPath,
    mediaType,
    fileSizeBytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('submission_id')) {
      context.handle(
        _submissionIdMeta,
        submissionId.isAcceptableOrUnknown(
          data['submission_id']!,
          _submissionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submissionIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      submissionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}submission_id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaAttachmentsTable createAlias(String alias) {
    return $MediaAttachmentsTable(attachedDatabase, alias);
  }
}

class MediaAttachment extends DataClass implements Insertable<MediaAttachment> {
  final int id;
  final int submissionId;
  final String fileName;
  final String localPath;
  final String mediaType;
  final int fileSizeBytes;
  final DateTime createdAt;
  const MediaAttachment({
    required this.id,
    required this.submissionId,
    required this.fileName,
    required this.localPath,
    required this.mediaType,
    required this.fileSizeBytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['submission_id'] = Variable<int>(submissionId);
    map['file_name'] = Variable<String>(fileName);
    map['local_path'] = Variable<String>(localPath);
    map['media_type'] = Variable<String>(mediaType);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MediaAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return MediaAttachmentsCompanion(
      id: Value(id),
      submissionId: Value(submissionId),
      fileName: Value(fileName),
      localPath: Value(localPath),
      mediaType: Value(mediaType),
      fileSizeBytes: Value(fileSizeBytes),
      createdAt: Value(createdAt),
    );
  }

  factory MediaAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaAttachment(
      id: serializer.fromJson<int>(json['id']),
      submissionId: serializer.fromJson<int>(json['submissionId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      localPath: serializer.fromJson<String>(json['localPath']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'submissionId': serializer.toJson<int>(submissionId),
      'fileName': serializer.toJson<String>(fileName),
      'localPath': serializer.toJson<String>(localPath),
      'mediaType': serializer.toJson<String>(mediaType),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MediaAttachment copyWith({
    int? id,
    int? submissionId,
    String? fileName,
    String? localPath,
    String? mediaType,
    int? fileSizeBytes,
    DateTime? createdAt,
  }) => MediaAttachment(
    id: id ?? this.id,
    submissionId: submissionId ?? this.submissionId,
    fileName: fileName ?? this.fileName,
    localPath: localPath ?? this.localPath,
    mediaType: mediaType ?? this.mediaType,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaAttachment copyWithCompanion(MediaAttachmentsCompanion data) {
    return MediaAttachment(
      id: data.id.present ? data.id.value : this.id,
      submissionId: data.submissionId.present
          ? data.submissionId.value
          : this.submissionId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachment(')
          ..write('id: $id, ')
          ..write('submissionId: $submissionId, ')
          ..write('fileName: $fileName, ')
          ..write('localPath: $localPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    submissionId,
    fileName,
    localPath,
    mediaType,
    fileSizeBytes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaAttachment &&
          other.id == this.id &&
          other.submissionId == this.submissionId &&
          other.fileName == this.fileName &&
          other.localPath == this.localPath &&
          other.mediaType == this.mediaType &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.createdAt == this.createdAt);
}

class MediaAttachmentsCompanion extends UpdateCompanion<MediaAttachment> {
  final Value<int> id;
  final Value<int> submissionId;
  final Value<String> fileName;
  final Value<String> localPath;
  final Value<String> mediaType;
  final Value<int> fileSizeBytes;
  final Value<DateTime> createdAt;
  const MediaAttachmentsCompanion({
    this.id = const Value.absent(),
    this.submissionId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.localPath = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MediaAttachmentsCompanion.insert({
    this.id = const Value.absent(),
    required int submissionId,
    required String fileName,
    required String localPath,
    required String mediaType,
    required int fileSizeBytes,
    this.createdAt = const Value.absent(),
  }) : submissionId = Value(submissionId),
       fileName = Value(fileName),
       localPath = Value(localPath),
       mediaType = Value(mediaType),
       fileSizeBytes = Value(fileSizeBytes);
  static Insertable<MediaAttachment> custom({
    Expression<int>? id,
    Expression<int>? submissionId,
    Expression<String>? fileName,
    Expression<String>? localPath,
    Expression<String>? mediaType,
    Expression<int>? fileSizeBytes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (submissionId != null) 'submission_id': submissionId,
      if (fileName != null) 'file_name': fileName,
      if (localPath != null) 'local_path': localPath,
      if (mediaType != null) 'media_type': mediaType,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MediaAttachmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? submissionId,
    Value<String>? fileName,
    Value<String>? localPath,
    Value<String>? mediaType,
    Value<int>? fileSizeBytes,
    Value<DateTime>? createdAt,
  }) {
    return MediaAttachmentsCompanion(
      id: id ?? this.id,
      submissionId: submissionId ?? this.submissionId,
      fileName: fileName ?? this.fileName,
      localPath: localPath ?? this.localPath,
      mediaType: mediaType ?? this.mediaType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (submissionId.present) {
      map['submission_id'] = Variable<int>(submissionId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('submissionId: $submissionId, ')
          ..write('fileName: $fileName, ')
          ..write('localPath: $localPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DeviceOwnersTable deviceOwners = $DeviceOwnersTable(this);
  late final $FeedbackSubmissionsTable feedbackSubmissions =
      $FeedbackSubmissionsTable(this);
  late final $MediaAttachmentsTable mediaAttachments = $MediaAttachmentsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    deviceOwners,
    feedbackSubmissions,
    mediaAttachments,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'feedback_submissions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media_attachments', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DeviceOwnersTableCreateCompanionBuilder =
    DeviceOwnersCompanion Function({
      required String id,
      Value<String?> email,
      Value<String?> displayName,
      Value<String?> contactNumber,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$DeviceOwnersTableUpdateCompanionBuilder =
    DeviceOwnersCompanion Function({
      Value<String> id,
      Value<String?> email,
      Value<String?> displayName,
      Value<String?> contactNumber,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$DeviceOwnersTableReferences
    extends BaseReferences<_$AppDatabase, $DeviceOwnersTable, DeviceOwner> {
  $$DeviceOwnersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $FeedbackSubmissionsTable,
    List<FeedbackSubmission>
  >
  _feedbackSubmissionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.feedbackSubmissions,
        aliasName: 'device_owners__id__feedback_submissions__owner_id',
      );

  $$FeedbackSubmissionsTableProcessedTableManager get feedbackSubmissionsRefs {
    final manager = $$FeedbackSubmissionsTableTableManager(
      $_db,
      $_db.feedbackSubmissions,
    ).filter((f) => f.ownerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _feedbackSubmissionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DeviceOwnersTableFilterComposer
    extends Composer<_$AppDatabase, $DeviceOwnersTable> {
  $$DeviceOwnersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> feedbackSubmissionsRefs(
    Expression<bool> Function($$FeedbackSubmissionsTableFilterComposer f) f,
  ) {
    final $$FeedbackSubmissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbackSubmissions,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackSubmissionsTableFilterComposer(
            $db: $db,
            $table: $db.feedbackSubmissions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeviceOwnersTableOrderingComposer
    extends Composer<_$AppDatabase, $DeviceOwnersTable> {
  $$DeviceOwnersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceOwnersTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeviceOwnersTable> {
  $$DeviceOwnersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> feedbackSubmissionsRefs<T extends Object>(
    Expression<T> Function($$FeedbackSubmissionsTableAnnotationComposer a) f,
  ) {
    final $$FeedbackSubmissionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.feedbackSubmissions,
          getReferencedColumn: (t) => t.ownerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FeedbackSubmissionsTableAnnotationComposer(
                $db: $db,
                $table: $db.feedbackSubmissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DeviceOwnersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeviceOwnersTable,
          DeviceOwner,
          $$DeviceOwnersTableFilterComposer,
          $$DeviceOwnersTableOrderingComposer,
          $$DeviceOwnersTableAnnotationComposer,
          $$DeviceOwnersTableCreateCompanionBuilder,
          $$DeviceOwnersTableUpdateCompanionBuilder,
          (DeviceOwner, $$DeviceOwnersTableReferences),
          DeviceOwner,
          PrefetchHooks Function({bool feedbackSubmissionsRefs})
        > {
  $$DeviceOwnersTableTableManager(_$AppDatabase db, $DeviceOwnersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceOwnersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceOwnersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceOwnersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> contactNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceOwnersCompanion(
                id: id,
                email: email,
                displayName: displayName,
                contactNumber: contactNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> email = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> contactNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceOwnersCompanion.insert(
                id: id,
                email: email,
                displayName: displayName,
                contactNumber: contactNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeviceOwnersTable, DeviceOwner>(table),
                  $$DeviceOwnersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({feedbackSubmissionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (feedbackSubmissionsRefs) db.feedbackSubmissions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (feedbackSubmissionsRefs)
                    await $_getPrefetchedDataByColumns<
                      DeviceOwner,
                      $DeviceOwnersTable,
                      FeedbackSubmission,
                      $FeedbackSubmissionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$DeviceOwnersTableReferences
                          ._feedbackSubmissionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DeviceOwnersTableReferences(
                            db,
                            table,
                            p0,
                          ).feedbackSubmissionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'owner_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DeviceOwnersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeviceOwnersTable,
      DeviceOwner,
      $$DeviceOwnersTableFilterComposer,
      $$DeviceOwnersTableOrderingComposer,
      $$DeviceOwnersTableAnnotationComposer,
      $$DeviceOwnersTableCreateCompanionBuilder,
      $$DeviceOwnersTableUpdateCompanionBuilder,
      (DeviceOwner, $$DeviceOwnersTableReferences),
      DeviceOwner,
      PrefetchHooks Function({bool feedbackSubmissionsRefs})
    >;
typedef $$FeedbackSubmissionsTableCreateCompanionBuilder =
    FeedbackSubmissionsCompanion Function({
      Value<int> id,
      required String ownerId,
      required String userName,
      required String userEmail,
      required String contactNumber,
      required String bugDescription,
      required String deviceInfo,
      Value<DateTime> submittedAt,
    });
typedef $$FeedbackSubmissionsTableUpdateCompanionBuilder =
    FeedbackSubmissionsCompanion Function({
      Value<int> id,
      Value<String> ownerId,
      Value<String> userName,
      Value<String> userEmail,
      Value<String> contactNumber,
      Value<String> bugDescription,
      Value<String> deviceInfo,
      Value<DateTime> submittedAt,
    });

final class $$FeedbackSubmissionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FeedbackSubmissionsTable,
          FeedbackSubmission
        > {
  $$FeedbackSubmissionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DeviceOwnersTable _ownerIdTable(_$AppDatabase db) => db.deviceOwners
      .createAlias('feedback_submissions__owner_id__device_owners__id');

  $$DeviceOwnersTableProcessedTableManager get ownerId {
    final $_column = $_itemColumn<String>('owner_id')!;

    final manager = $$DeviceOwnersTableTableManager(
      $_db,
      $_db.deviceOwners,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ownerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MediaAttachmentsTable, List<MediaAttachment>>
  _mediaAttachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAttachments,
    aliasName: 'feedback_submissions__id__media_attachments__submission_id',
  );

  $$MediaAttachmentsTableProcessedTableManager get mediaAttachmentsRefs {
    final manager = $$MediaAttachmentsTableTableManager(
      $_db,
      $_db.mediaAttachments,
    ).filter((f) => f.submissionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mediaAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FeedbackSubmissionsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedbackSubmissionsTable> {
  $$FeedbackSubmissionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DeviceOwnersTableFilterComposer get ownerId {
    final $$DeviceOwnersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.deviceOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceOwnersTableFilterComposer(
            $db: $db,
            $table: $db.deviceOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mediaAttachmentsRefs(
    Expression<bool> Function($$MediaAttachmentsTableFilterComposer f) f,
  ) {
    final $$MediaAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.submissionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeedbackSubmissionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedbackSubmissionsTable> {
  $$FeedbackSubmissionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeviceOwnersTableOrderingComposer get ownerId {
    final $$DeviceOwnersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.deviceOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceOwnersTableOrderingComposer(
            $db: $db,
            $table: $db.deviceOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedbackSubmissionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedbackSubmissionsTable> {
  $$FeedbackSubmissionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get userEmail =>
      $composableBuilder(column: $table.userEmail, builder: (column) => column);

  GeneratedColumn<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );

  $$DeviceOwnersTableAnnotationComposer get ownerId {
    final $$DeviceOwnersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.deviceOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceOwnersTableAnnotationComposer(
            $db: $db,
            $table: $db.deviceOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mediaAttachmentsRefs<T extends Object>(
    Expression<T> Function($$MediaAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$MediaAttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.submissionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeedbackSubmissionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedbackSubmissionsTable,
          FeedbackSubmission,
          $$FeedbackSubmissionsTableFilterComposer,
          $$FeedbackSubmissionsTableOrderingComposer,
          $$FeedbackSubmissionsTableAnnotationComposer,
          $$FeedbackSubmissionsTableCreateCompanionBuilder,
          $$FeedbackSubmissionsTableUpdateCompanionBuilder,
          (FeedbackSubmission, $$FeedbackSubmissionsTableReferences),
          FeedbackSubmission,
          PrefetchHooks Function({bool ownerId, bool mediaAttachmentsRefs})
        > {
  $$FeedbackSubmissionsTableTableManager(
    _$AppDatabase db,
    $FeedbackSubmissionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedbackSubmissionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedbackSubmissionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FeedbackSubmissionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String> userEmail = const Value.absent(),
                Value<String> contactNumber = const Value.absent(),
                Value<String> bugDescription = const Value.absent(),
                Value<String> deviceInfo = const Value.absent(),
                Value<DateTime> submittedAt = const Value.absent(),
              }) => FeedbackSubmissionsCompanion(
                id: id,
                ownerId: ownerId,
                userName: userName,
                userEmail: userEmail,
                contactNumber: contactNumber,
                bugDescription: bugDescription,
                deviceInfo: deviceInfo,
                submittedAt: submittedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerId,
                required String userName,
                required String userEmail,
                required String contactNumber,
                required String bugDescription,
                required String deviceInfo,
                Value<DateTime> submittedAt = const Value.absent(),
              }) => FeedbackSubmissionsCompanion.insert(
                id: id,
                ownerId: ownerId,
                userName: userName,
                userEmail: userEmail,
                contactNumber: contactNumber,
                bugDescription: bugDescription,
                deviceInfo: deviceInfo,
                submittedAt: submittedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedbackSubmissionsTable, FeedbackSubmission>(
                    table,
                  ),
                  $$FeedbackSubmissionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({ownerId = false, mediaAttachmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mediaAttachmentsRefs) db.mediaAttachments,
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
                        if (ownerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ownerId,
                            referencedTable:
                                $$FeedbackSubmissionsTableReferences
                                    ._ownerIdTable(db),
                            referencedColumn:
                                $$FeedbackSubmissionsTableReferences
                                    ._ownerIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mediaAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          FeedbackSubmission,
                          $FeedbackSubmissionsTable,
                          MediaAttachment,
                          $MediaAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$FeedbackSubmissionsTableReferences
                              ._mediaAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FeedbackSubmissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'submission_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FeedbackSubmissionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedbackSubmissionsTable,
      FeedbackSubmission,
      $$FeedbackSubmissionsTableFilterComposer,
      $$FeedbackSubmissionsTableOrderingComposer,
      $$FeedbackSubmissionsTableAnnotationComposer,
      $$FeedbackSubmissionsTableCreateCompanionBuilder,
      $$FeedbackSubmissionsTableUpdateCompanionBuilder,
      (FeedbackSubmission, $$FeedbackSubmissionsTableReferences),
      FeedbackSubmission,
      PrefetchHooks Function({bool ownerId, bool mediaAttachmentsRefs})
    >;
typedef $$MediaAttachmentsTableCreateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<int> id,
      required int submissionId,
      required String fileName,
      required String localPath,
      required String mediaType,
      required int fileSizeBytes,
      Value<DateTime> createdAt,
    });
typedef $$MediaAttachmentsTableUpdateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<int> id,
      Value<int> submissionId,
      Value<String> fileName,
      Value<String> localPath,
      Value<String> mediaType,
      Value<int> fileSizeBytes,
      Value<DateTime> createdAt,
    });

final class $$MediaAttachmentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MediaAttachmentsTable, MediaAttachment> {
  $$MediaAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FeedbackSubmissionsTable _submissionIdTable(_$AppDatabase db) =>
      db.feedbackSubmissions.createAlias(
        'media_attachments__submission_id__feedback_submissions__id',
      );

  $$FeedbackSubmissionsTableProcessedTableManager get submissionId {
    final $_column = $_itemColumn<int>('submission_id')!;

    final manager = $$FeedbackSubmissionsTableTableManager(
      $_db,
      $_db.feedbackSubmissions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_submissionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MediaAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FeedbackSubmissionsTableFilterComposer get submissionId {
    final $$FeedbackSubmissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.submissionId,
      referencedTable: $db.feedbackSubmissions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbackSubmissionsTableFilterComposer(
            $db: $db,
            $table: $db.feedbackSubmissions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FeedbackSubmissionsTableOrderingComposer get submissionId {
    final $$FeedbackSubmissionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.submissionId,
          referencedTable: $db.feedbackSubmissions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FeedbackSubmissionsTableOrderingComposer(
                $db: $db,
                $table: $db.feedbackSubmissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MediaAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FeedbackSubmissionsTableAnnotationComposer get submissionId {
    final $$FeedbackSubmissionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.submissionId,
          referencedTable: $db.feedbackSubmissions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FeedbackSubmissionsTableAnnotationComposer(
                $db: $db,
                $table: $db.feedbackSubmissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MediaAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaAttachmentsTable,
          MediaAttachment,
          $$MediaAttachmentsTableFilterComposer,
          $$MediaAttachmentsTableOrderingComposer,
          $$MediaAttachmentsTableAnnotationComposer,
          $$MediaAttachmentsTableCreateCompanionBuilder,
          $$MediaAttachmentsTableUpdateCompanionBuilder,
          (MediaAttachment, $$MediaAttachmentsTableReferences),
          MediaAttachment,
          PrefetchHooks Function({bool submissionId})
        > {
  $$MediaAttachmentsTableTableManager(
    _$AppDatabase db,
    $MediaAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaAttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaAttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> submissionId = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MediaAttachmentsCompanion(
                id: id,
                submissionId: submissionId,
                fileName: fileName,
                localPath: localPath,
                mediaType: mediaType,
                fileSizeBytes: fileSizeBytes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int submissionId,
                required String fileName,
                required String localPath,
                required String mediaType,
                required int fileSizeBytes,
                Value<DateTime> createdAt = const Value.absent(),
              }) => MediaAttachmentsCompanion.insert(
                id: id,
                submissionId: submissionId,
                fileName: fileName,
                localPath: localPath,
                mediaType: mediaType,
                fileSizeBytes: fileSizeBytes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaAttachmentsTable, MediaAttachment>(table),
                  $$MediaAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({submissionId = false}) {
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
                    if (submissionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.submissionId,
                        referencedTable: $$MediaAttachmentsTableReferences
                            ._submissionIdTable(db),
                        referencedColumn: $$MediaAttachmentsTableReferences
                            ._submissionIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MediaAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaAttachmentsTable,
      MediaAttachment,
      $$MediaAttachmentsTableFilterComposer,
      $$MediaAttachmentsTableOrderingComposer,
      $$MediaAttachmentsTableAnnotationComposer,
      $$MediaAttachmentsTableCreateCompanionBuilder,
      $$MediaAttachmentsTableUpdateCompanionBuilder,
      (MediaAttachment, $$MediaAttachmentsTableReferences),
      MediaAttachment,
      PrefetchHooks Function({bool submissionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DeviceOwnersTableTableManager get deviceOwners =>
      $$DeviceOwnersTableTableManager(_db, _db.deviceOwners);
  $$FeedbackSubmissionsTableTableManager get feedbackSubmissions =>
      $$FeedbackSubmissionsTableTableManager(_db, _db.feedbackSubmissions);
  $$MediaAttachmentsTableTableManager get mediaAttachments =>
      $$MediaAttachmentsTableTableManager(_db, _db.mediaAttachments);
}
