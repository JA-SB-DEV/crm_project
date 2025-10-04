// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opportunity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Opportunity _$OpportunityFromJson(Map<String, dynamic> json) {
  return _Opportunity.fromJson(json);
}

/// @nodoc
mixin _$Opportunity {
  // ID de la tabla en Supabase (UUID)
  String get id =>
      throw _privateConstructorUsedError; // Clave Foránea: ID del Contacto asociado (FK a contacts.id)
  @JsonKey(name: 'contact_id')
  String get contactId => throw _privateConstructorUsedError; // ID del usuario de Supabase al que pertenece esta oportunidad
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  String get title =>
      throw _privateConstructorUsedError; // El valor monetario, Supabase usa "numeric" que mapea a double/num en Dart.
  double get value =>
      throw _privateConstructorUsedError; // Etapa actual de la oportunidad, crucial para la vista Kanban
  OpportunityStage get stage => throw _privateConstructorUsedError;
  @JsonKey(name: 'expected_close_date')
  DateTime get expectedCloseDate => throw _privateConstructorUsedError; // Fecha de creación del registro
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Opportunity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Opportunity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OpportunityCopyWith<Opportunity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OpportunityCopyWith<$Res> {
  factory $OpportunityCopyWith(
    Opportunity value,
    $Res Function(Opportunity) then,
  ) = _$OpportunityCopyWithImpl<$Res, Opportunity>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'contact_id') String contactId,
    @JsonKey(name: 'user_id') String userId,
    String title,
    double value,
    OpportunityStage stage,
    @JsonKey(name: 'expected_close_date') DateTime expectedCloseDate,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$OpportunityCopyWithImpl<$Res, $Val extends Opportunity>
    implements $OpportunityCopyWith<$Res> {
  _$OpportunityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Opportunity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? contactId = null,
    Object? userId = null,
    Object? title = null,
    Object? value = null,
    Object? stage = null,
    Object? expectedCloseDate = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            contactId: null == contactId
                ? _value.contactId
                : contactId // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            stage: null == stage
                ? _value.stage
                : stage // ignore: cast_nullable_to_non_nullable
                      as OpportunityStage,
            expectedCloseDate: null == expectedCloseDate
                ? _value.expectedCloseDate
                : expectedCloseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OpportunityImplCopyWith<$Res>
    implements $OpportunityCopyWith<$Res> {
  factory _$$OpportunityImplCopyWith(
    _$OpportunityImpl value,
    $Res Function(_$OpportunityImpl) then,
  ) = __$$OpportunityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'contact_id') String contactId,
    @JsonKey(name: 'user_id') String userId,
    String title,
    double value,
    OpportunityStage stage,
    @JsonKey(name: 'expected_close_date') DateTime expectedCloseDate,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$OpportunityImplCopyWithImpl<$Res>
    extends _$OpportunityCopyWithImpl<$Res, _$OpportunityImpl>
    implements _$$OpportunityImplCopyWith<$Res> {
  __$$OpportunityImplCopyWithImpl(
    _$OpportunityImpl _value,
    $Res Function(_$OpportunityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Opportunity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? contactId = null,
    Object? userId = null,
    Object? title = null,
    Object? value = null,
    Object? stage = null,
    Object? expectedCloseDate = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$OpportunityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        contactId: null == contactId
            ? _value.contactId
            : contactId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        stage: null == stage
            ? _value.stage
            : stage // ignore: cast_nullable_to_non_nullable
                  as OpportunityStage,
        expectedCloseDate: null == expectedCloseDate
            ? _value.expectedCloseDate
            : expectedCloseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OpportunityImpl implements _Opportunity {
  const _$OpportunityImpl({
    required this.id,
    @JsonKey(name: 'contact_id') required this.contactId,
    @JsonKey(name: 'user_id') required this.userId,
    required this.title,
    required this.value,
    required this.stage,
    @JsonKey(name: 'expected_close_date') required this.expectedCloseDate,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$OpportunityImpl.fromJson(Map<String, dynamic> json) =>
      _$$OpportunityImplFromJson(json);

  // ID de la tabla en Supabase (UUID)
  @override
  final String id;
  // Clave Foránea: ID del Contacto asociado (FK a contacts.id)
  @override
  @JsonKey(name: 'contact_id')
  final String contactId;
  // ID del usuario de Supabase al que pertenece esta oportunidad
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String title;
  // El valor monetario, Supabase usa "numeric" que mapea a double/num en Dart.
  @override
  final double value;
  // Etapa actual de la oportunidad, crucial para la vista Kanban
  @override
  final OpportunityStage stage;
  @override
  @JsonKey(name: 'expected_close_date')
  final DateTime expectedCloseDate;
  // Fecha de creación del registro
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'Opportunity(id: $id, contactId: $contactId, userId: $userId, title: $title, value: $value, stage: $stage, expectedCloseDate: $expectedCloseDate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OpportunityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.contactId, contactId) ||
                other.contactId == contactId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.expectedCloseDate, expectedCloseDate) ||
                other.expectedCloseDate == expectedCloseDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    contactId,
    userId,
    title,
    value,
    stage,
    expectedCloseDate,
    createdAt,
  );

  /// Create a copy of Opportunity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OpportunityImplCopyWith<_$OpportunityImpl> get copyWith =>
      __$$OpportunityImplCopyWithImpl<_$OpportunityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OpportunityImplToJson(this);
  }
}

abstract class _Opportunity implements Opportunity {
  const factory _Opportunity({
    required final String id,
    @JsonKey(name: 'contact_id') required final String contactId,
    @JsonKey(name: 'user_id') required final String userId,
    required final String title,
    required final double value,
    required final OpportunityStage stage,
    @JsonKey(name: 'expected_close_date')
    required final DateTime expectedCloseDate,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$OpportunityImpl;

  factory _Opportunity.fromJson(Map<String, dynamic> json) =
      _$OpportunityImpl.fromJson;

  // ID de la tabla en Supabase (UUID)
  @override
  String get id; // Clave Foránea: ID del Contacto asociado (FK a contacts.id)
  @override
  @JsonKey(name: 'contact_id')
  String get contactId; // ID del usuario de Supabase al que pertenece esta oportunidad
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  String get title; // El valor monetario, Supabase usa "numeric" que mapea a double/num en Dart.
  @override
  double get value; // Etapa actual de la oportunidad, crucial para la vista Kanban
  @override
  OpportunityStage get stage;
  @override
  @JsonKey(name: 'expected_close_date')
  DateTime get expectedCloseDate; // Fecha de creación del registro
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of Opportunity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OpportunityImplCopyWith<_$OpportunityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
