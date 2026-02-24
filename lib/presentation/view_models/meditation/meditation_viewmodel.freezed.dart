// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meditation_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MeditationState {
  GeneratedMeditationRecord get meditationRecord =>
      throw _privateConstructorUsedError;

  /// Create a copy of MeditationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeditationStateCopyWith<MeditationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeditationStateCopyWith<$Res> {
  factory $MeditationStateCopyWith(
          MeditationState value, $Res Function(MeditationState) then) =
      _$MeditationStateCopyWithImpl<$Res, MeditationState>;
  @useResult
  $Res call({GeneratedMeditationRecord meditationRecord});
}

/// @nodoc
class _$MeditationStateCopyWithImpl<$Res, $Val extends MeditationState>
    implements $MeditationStateCopyWith<$Res> {
  _$MeditationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeditationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meditationRecord = null,
  }) {
    return _then(_value.copyWith(
      meditationRecord: null == meditationRecord
          ? _value.meditationRecord
          : meditationRecord // ignore: cast_nullable_to_non_nullable
              as GeneratedMeditationRecord,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeditationStateImplCopyWith<$Res>
    implements $MeditationStateCopyWith<$Res> {
  factory _$$MeditationStateImplCopyWith(_$MeditationStateImpl value,
          $Res Function(_$MeditationStateImpl) then) =
      __$$MeditationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GeneratedMeditationRecord meditationRecord});
}

/// @nodoc
class __$$MeditationStateImplCopyWithImpl<$Res>
    extends _$MeditationStateCopyWithImpl<$Res, _$MeditationStateImpl>
    implements _$$MeditationStateImplCopyWith<$Res> {
  __$$MeditationStateImplCopyWithImpl(
      _$MeditationStateImpl _value, $Res Function(_$MeditationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeditationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meditationRecord = null,
  }) {
    return _then(_$MeditationStateImpl(
      meditationRecord: null == meditationRecord
          ? _value.meditationRecord
          : meditationRecord // ignore: cast_nullable_to_non_nullable
              as GeneratedMeditationRecord,
    ));
  }
}

/// @nodoc

class _$MeditationStateImpl implements _MeditationState {
  const _$MeditationStateImpl({required this.meditationRecord});

  @override
  final GeneratedMeditationRecord meditationRecord;

  @override
  String toString() {
    return 'MeditationState(meditationRecord: $meditationRecord)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeditationStateImpl &&
            (identical(other.meditationRecord, meditationRecord) ||
                other.meditationRecord == meditationRecord));
  }

  @override
  int get hashCode => Object.hash(runtimeType, meditationRecord);

  /// Create a copy of MeditationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeditationStateImplCopyWith<_$MeditationStateImpl> get copyWith =>
      __$$MeditationStateImplCopyWithImpl<_$MeditationStateImpl>(
          this, _$identity);
}

abstract class _MeditationState implements MeditationState {
  const factory _MeditationState(
          {required final GeneratedMeditationRecord meditationRecord}) =
      _$MeditationStateImpl;

  @override
  GeneratedMeditationRecord get meditationRecord;

  /// Create a copy of MeditationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeditationStateImplCopyWith<_$MeditationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
