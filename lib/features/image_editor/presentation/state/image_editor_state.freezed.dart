// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ImageEditorState {
  /// Current image being edited
  ImageEntity? get currentImage => throw _privateConstructorUsedError;

  /// Original image for comparison
  ImageEntity? get originalImage => throw _privateConstructorUsedError;

  /// Stack of images for undo
  List<ImageEntity> get undoStack => throw _privateConstructorUsedError;

  /// Stack of images for redo
  List<ImageEntity> get redoStack => throw _privateConstructorUsedError;

  /// Whether an operation is in progress
  bool get isProcessing => throw _privateConstructorUsedError;

  /// Error message if any
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Success message if any
  String? get successMessage => throw _privateConstructorUsedError;

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImageEditorStateCopyWith<ImageEditorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageEditorStateCopyWith<$Res> {
  factory $ImageEditorStateCopyWith(
    ImageEditorState value,
    $Res Function(ImageEditorState) then,
  ) = _$ImageEditorStateCopyWithImpl<$Res, ImageEditorState>;
  @useResult
  $Res call({
    ImageEntity? currentImage,
    ImageEntity? originalImage,
    List<ImageEntity> undoStack,
    List<ImageEntity> redoStack,
    bool isProcessing,
    String? errorMessage,
    String? successMessage,
  });

  $ImageEntityCopyWith<$Res>? get currentImage;
  $ImageEntityCopyWith<$Res>? get originalImage;
}

/// @nodoc
class _$ImageEditorStateCopyWithImpl<$Res, $Val extends ImageEditorState>
    implements $ImageEditorStateCopyWith<$Res> {
  _$ImageEditorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentImage = freezed,
    Object? originalImage = freezed,
    Object? undoStack = null,
    Object? redoStack = null,
    Object? isProcessing = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            currentImage: freezed == currentImage
                ? _value.currentImage
                : currentImage // ignore: cast_nullable_to_non_nullable
                      as ImageEntity?,
            originalImage: freezed == originalImage
                ? _value.originalImage
                : originalImage // ignore: cast_nullable_to_non_nullable
                      as ImageEntity?,
            undoStack: null == undoStack
                ? _value.undoStack
                : undoStack // ignore: cast_nullable_to_non_nullable
                      as List<ImageEntity>,
            redoStack: null == redoStack
                ? _value.redoStack
                : redoStack // ignore: cast_nullable_to_non_nullable
                      as List<ImageEntity>,
            isProcessing: null == isProcessing
                ? _value.isProcessing
                : isProcessing // ignore: cast_nullable_to_non_nullable
                      as bool,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            successMessage: freezed == successMessage
                ? _value.successMessage
                : successMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImageEntityCopyWith<$Res>? get currentImage {
    if (_value.currentImage == null) {
      return null;
    }

    return $ImageEntityCopyWith<$Res>(_value.currentImage!, (value) {
      return _then(_value.copyWith(currentImage: value) as $Val);
    });
  }

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImageEntityCopyWith<$Res>? get originalImage {
    if (_value.originalImage == null) {
      return null;
    }

    return $ImageEntityCopyWith<$Res>(_value.originalImage!, (value) {
      return _then(_value.copyWith(originalImage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ImageEditorStateImplCopyWith<$Res>
    implements $ImageEditorStateCopyWith<$Res> {
  factory _$$ImageEditorStateImplCopyWith(
    _$ImageEditorStateImpl value,
    $Res Function(_$ImageEditorStateImpl) then,
  ) = __$$ImageEditorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    ImageEntity? currentImage,
    ImageEntity? originalImage,
    List<ImageEntity> undoStack,
    List<ImageEntity> redoStack,
    bool isProcessing,
    String? errorMessage,
    String? successMessage,
  });

  @override
  $ImageEntityCopyWith<$Res>? get currentImage;
  @override
  $ImageEntityCopyWith<$Res>? get originalImage;
}

/// @nodoc
class __$$ImageEditorStateImplCopyWithImpl<$Res>
    extends _$ImageEditorStateCopyWithImpl<$Res, _$ImageEditorStateImpl>
    implements _$$ImageEditorStateImplCopyWith<$Res> {
  __$$ImageEditorStateImplCopyWithImpl(
    _$ImageEditorStateImpl _value,
    $Res Function(_$ImageEditorStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentImage = freezed,
    Object? originalImage = freezed,
    Object? undoStack = null,
    Object? redoStack = null,
    Object? isProcessing = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(
      _$ImageEditorStateImpl(
        currentImage: freezed == currentImage
            ? _value.currentImage
            : currentImage // ignore: cast_nullable_to_non_nullable
                  as ImageEntity?,
        originalImage: freezed == originalImage
            ? _value.originalImage
            : originalImage // ignore: cast_nullable_to_non_nullable
                  as ImageEntity?,
        undoStack: null == undoStack
            ? _value._undoStack
            : undoStack // ignore: cast_nullable_to_non_nullable
                  as List<ImageEntity>,
        redoStack: null == redoStack
            ? _value._redoStack
            : redoStack // ignore: cast_nullable_to_non_nullable
                  as List<ImageEntity>,
        isProcessing: null == isProcessing
            ? _value.isProcessing
            : isProcessing // ignore: cast_nullable_to_non_nullable
                  as bool,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        successMessage: freezed == successMessage
            ? _value.successMessage
            : successMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ImageEditorStateImpl implements _ImageEditorState {
  const _$ImageEditorStateImpl({
    this.currentImage,
    this.originalImage,
    final List<ImageEntity> undoStack = const [],
    final List<ImageEntity> redoStack = const [],
    this.isProcessing = false,
    this.errorMessage,
    this.successMessage,
  }) : _undoStack = undoStack,
       _redoStack = redoStack;

  /// Current image being edited
  @override
  final ImageEntity? currentImage;

  /// Original image for comparison
  @override
  final ImageEntity? originalImage;

  /// Stack of images for undo
  final List<ImageEntity> _undoStack;

  /// Stack of images for undo
  @override
  @JsonKey()
  List<ImageEntity> get undoStack {
    if (_undoStack is EqualUnmodifiableListView) return _undoStack;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_undoStack);
  }

  /// Stack of images for redo
  final List<ImageEntity> _redoStack;

  /// Stack of images for redo
  @override
  @JsonKey()
  List<ImageEntity> get redoStack {
    if (_redoStack is EqualUnmodifiableListView) return _redoStack;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_redoStack);
  }

  /// Whether an operation is in progress
  @override
  @JsonKey()
  final bool isProcessing;

  /// Error message if any
  @override
  final String? errorMessage;

  /// Success message if any
  @override
  final String? successMessage;

  @override
  String toString() {
    return 'ImageEditorState(currentImage: $currentImage, originalImage: $originalImage, undoStack: $undoStack, redoStack: $redoStack, isProcessing: $isProcessing, errorMessage: $errorMessage, successMessage: $successMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageEditorStateImpl &&
            (identical(other.currentImage, currentImage) ||
                other.currentImage == currentImage) &&
            (identical(other.originalImage, originalImage) ||
                other.originalImage == originalImage) &&
            const DeepCollectionEquality().equals(
              other._undoStack,
              _undoStack,
            ) &&
            const DeepCollectionEquality().equals(
              other._redoStack,
              _redoStack,
            ) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentImage,
    originalImage,
    const DeepCollectionEquality().hash(_undoStack),
    const DeepCollectionEquality().hash(_redoStack),
    isProcessing,
    errorMessage,
    successMessage,
  );

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageEditorStateImplCopyWith<_$ImageEditorStateImpl> get copyWith =>
      __$$ImageEditorStateImplCopyWithImpl<_$ImageEditorStateImpl>(
        this,
        _$identity,
      );
}

abstract class _ImageEditorState implements ImageEditorState {
  const factory _ImageEditorState({
    final ImageEntity? currentImage,
    final ImageEntity? originalImage,
    final List<ImageEntity> undoStack,
    final List<ImageEntity> redoStack,
    final bool isProcessing,
    final String? errorMessage,
    final String? successMessage,
  }) = _$ImageEditorStateImpl;

  /// Current image being edited
  @override
  ImageEntity? get currentImage;

  /// Original image for comparison
  @override
  ImageEntity? get originalImage;

  /// Stack of images for undo
  @override
  List<ImageEntity> get undoStack;

  /// Stack of images for redo
  @override
  List<ImageEntity> get redoStack;

  /// Whether an operation is in progress
  @override
  bool get isProcessing;

  /// Error message if any
  @override
  String? get errorMessage;

  /// Success message if any
  @override
  String? get successMessage;

  /// Create a copy of ImageEditorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageEditorStateImplCopyWith<_$ImageEditorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
