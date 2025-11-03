// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compression_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CompressionOptions {
  /// Quality of compression (0-100)
  int get quality => throw _privateConstructorUsedError;

  /// Target width (null to keep original)
  int? get targetWidth => throw _privateConstructorUsedError;

  /// Target height (null to keep original)
  int? get targetHeight => throw _privateConstructorUsedError;

  /// Create a copy of CompressionOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompressionOptionsCopyWith<CompressionOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompressionOptionsCopyWith<$Res> {
  factory $CompressionOptionsCopyWith(
    CompressionOptions value,
    $Res Function(CompressionOptions) then,
  ) = _$CompressionOptionsCopyWithImpl<$Res, CompressionOptions>;
  @useResult
  $Res call({int quality, int? targetWidth, int? targetHeight});
}

/// @nodoc
class _$CompressionOptionsCopyWithImpl<$Res, $Val extends CompressionOptions>
    implements $CompressionOptionsCopyWith<$Res> {
  _$CompressionOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompressionOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quality = null,
    Object? targetWidth = freezed,
    Object? targetHeight = freezed,
  }) {
    return _then(
      _value.copyWith(
            quality: null == quality
                ? _value.quality
                : quality // ignore: cast_nullable_to_non_nullable
                      as int,
            targetWidth: freezed == targetWidth
                ? _value.targetWidth
                : targetWidth // ignore: cast_nullable_to_non_nullable
                      as int?,
            targetHeight: freezed == targetHeight
                ? _value.targetHeight
                : targetHeight // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CompressionOptionsImplCopyWith<$Res>
    implements $CompressionOptionsCopyWith<$Res> {
  factory _$$CompressionOptionsImplCopyWith(
    _$CompressionOptionsImpl value,
    $Res Function(_$CompressionOptionsImpl) then,
  ) = __$$CompressionOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int quality, int? targetWidth, int? targetHeight});
}

/// @nodoc
class __$$CompressionOptionsImplCopyWithImpl<$Res>
    extends _$CompressionOptionsCopyWithImpl<$Res, _$CompressionOptionsImpl>
    implements _$$CompressionOptionsImplCopyWith<$Res> {
  __$$CompressionOptionsImplCopyWithImpl(
    _$CompressionOptionsImpl _value,
    $Res Function(_$CompressionOptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CompressionOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quality = null,
    Object? targetWidth = freezed,
    Object? targetHeight = freezed,
  }) {
    return _then(
      _$CompressionOptionsImpl(
        quality: null == quality
            ? _value.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as int,
        targetWidth: freezed == targetWidth
            ? _value.targetWidth
            : targetWidth // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetHeight: freezed == targetHeight
            ? _value.targetHeight
            : targetHeight // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$CompressionOptionsImpl implements _CompressionOptions {
  const _$CompressionOptionsImpl({
    this.quality = 85,
    this.targetWidth,
    this.targetHeight,
  });

  /// Quality of compression (0-100)
  @override
  @JsonKey()
  final int quality;

  /// Target width (null to keep original)
  @override
  final int? targetWidth;

  /// Target height (null to keep original)
  @override
  final int? targetHeight;

  @override
  String toString() {
    return 'CompressionOptions(quality: $quality, targetWidth: $targetWidth, targetHeight: $targetHeight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompressionOptionsImpl &&
            (identical(other.quality, quality) || other.quality == quality) &&
            (identical(other.targetWidth, targetWidth) ||
                other.targetWidth == targetWidth) &&
            (identical(other.targetHeight, targetHeight) ||
                other.targetHeight == targetHeight));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, quality, targetWidth, targetHeight);

  /// Create a copy of CompressionOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompressionOptionsImplCopyWith<_$CompressionOptionsImpl> get copyWith =>
      __$$CompressionOptionsImplCopyWithImpl<_$CompressionOptionsImpl>(
        this,
        _$identity,
      );
}

abstract class _CompressionOptions implements CompressionOptions {
  const factory _CompressionOptions({
    final int quality,
    final int? targetWidth,
    final int? targetHeight,
  }) = _$CompressionOptionsImpl;

  /// Quality of compression (0-100)
  @override
  int get quality;

  /// Target width (null to keep original)
  @override
  int? get targetWidth;

  /// Target height (null to keep original)
  @override
  int? get targetHeight;

  /// Create a copy of CompressionOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompressionOptionsImplCopyWith<_$CompressionOptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
