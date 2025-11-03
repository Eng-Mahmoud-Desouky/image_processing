// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ImageEntity {
  /// Unique identifier for the image
  String get id => throw _privateConstructorUsedError;

  /// File path to the image
  String get path => throw _privateConstructorUsedError;

  /// Image width in pixels
  int get width => throw _privateConstructorUsedError;

  /// Image height in pixels
  int get height => throw _privateConstructorUsedError;

  /// File size in bytes
  int get sizeBytes => throw _privateConstructorUsedError;

  /// List of filters that have been applied to this image
  List<String> get appliedFilters => throw _privateConstructorUsedError;

  /// Create a copy of ImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImageEntityCopyWith<ImageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageEntityCopyWith<$Res> {
  factory $ImageEntityCopyWith(
    ImageEntity value,
    $Res Function(ImageEntity) then,
  ) = _$ImageEntityCopyWithImpl<$Res, ImageEntity>;
  @useResult
  $Res call({
    String id,
    String path,
    int width,
    int height,
    int sizeBytes,
    List<String> appliedFilters,
  });
}

/// @nodoc
class _$ImageEntityCopyWithImpl<$Res, $Val extends ImageEntity>
    implements $ImageEntityCopyWith<$Res> {
  _$ImageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? width = null,
    Object? height = null,
    Object? sizeBytes = null,
    Object? appliedFilters = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            width: null == width
                ? _value.width
                : width // ignore: cast_nullable_to_non_nullable
                      as int,
            height: null == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as int,
            sizeBytes: null == sizeBytes
                ? _value.sizeBytes
                : sizeBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            appliedFilters: null == appliedFilters
                ? _value.appliedFilters
                : appliedFilters // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImageEntityImplCopyWith<$Res>
    implements $ImageEntityCopyWith<$Res> {
  factory _$$ImageEntityImplCopyWith(
    _$ImageEntityImpl value,
    $Res Function(_$ImageEntityImpl) then,
  ) = __$$ImageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String path,
    int width,
    int height,
    int sizeBytes,
    List<String> appliedFilters,
  });
}

/// @nodoc
class __$$ImageEntityImplCopyWithImpl<$Res>
    extends _$ImageEntityCopyWithImpl<$Res, _$ImageEntityImpl>
    implements _$$ImageEntityImplCopyWith<$Res> {
  __$$ImageEntityImplCopyWithImpl(
    _$ImageEntityImpl _value,
    $Res Function(_$ImageEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? width = null,
    Object? height = null,
    Object? sizeBytes = null,
    Object? appliedFilters = null,
  }) {
    return _then(
      _$ImageEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        width: null == width
            ? _value.width
            : width // ignore: cast_nullable_to_non_nullable
                  as int,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as int,
        sizeBytes: null == sizeBytes
            ? _value.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        appliedFilters: null == appliedFilters
            ? _value._appliedFilters
            : appliedFilters // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

class _$ImageEntityImpl implements _ImageEntity {
  const _$ImageEntityImpl({
    required this.id,
    required this.path,
    required this.width,
    required this.height,
    required this.sizeBytes,
    final List<String> appliedFilters = const [],
  }) : _appliedFilters = appliedFilters;

  /// Unique identifier for the image
  @override
  final String id;

  /// File path to the image
  @override
  final String path;

  /// Image width in pixels
  @override
  final int width;

  /// Image height in pixels
  @override
  final int height;

  /// File size in bytes
  @override
  final int sizeBytes;

  /// List of filters that have been applied to this image
  final List<String> _appliedFilters;

  /// List of filters that have been applied to this image
  @override
  @JsonKey()
  List<String> get appliedFilters {
    if (_appliedFilters is EqualUnmodifiableListView) return _appliedFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedFilters);
  }

  @override
  String toString() {
    return 'ImageEntity(id: $id, path: $path, width: $width, height: $height, sizeBytes: $sizeBytes, appliedFilters: $appliedFilters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            const DeepCollectionEquality().equals(
              other._appliedFilters,
              _appliedFilters,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    path,
    width,
    height,
    sizeBytes,
    const DeepCollectionEquality().hash(_appliedFilters),
  );

  /// Create a copy of ImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageEntityImplCopyWith<_$ImageEntityImpl> get copyWith =>
      __$$ImageEntityImplCopyWithImpl<_$ImageEntityImpl>(this, _$identity);
}

abstract class _ImageEntity implements ImageEntity {
  const factory _ImageEntity({
    required final String id,
    required final String path,
    required final int width,
    required final int height,
    required final int sizeBytes,
    final List<String> appliedFilters,
  }) = _$ImageEntityImpl;

  /// Unique identifier for the image
  @override
  String get id;

  /// File path to the image
  @override
  String get path;

  /// Image width in pixels
  @override
  int get width;

  /// Image height in pixels
  @override
  int get height;

  /// File size in bytes
  @override
  int get sizeBytes;

  /// List of filters that have been applied to this image
  @override
  List<String> get appliedFilters;

  /// Create a copy of ImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageEntityImplCopyWith<_$ImageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
