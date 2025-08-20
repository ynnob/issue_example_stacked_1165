// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'canvas_data.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CanvasDataCWProxy {
  CanvasData scale(double scale);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CanvasData(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CanvasData(...).copyWith(id: 12, name: "My name")
  /// ```
  CanvasData call({double scale});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCanvasData.copyWith(...)` or call `instanceOfCanvasData.copyWith.fieldName(value)` for a single field.
class _$CanvasDataCWProxyImpl implements _$CanvasDataCWProxy {
  const _$CanvasDataCWProxyImpl(this._value);

  final CanvasData _value;

  @override
  CanvasData scale(double scale) => call(scale: scale);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CanvasData(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CanvasData(...).copyWith(id: 12, name: "My name")
  /// ```
  CanvasData call({Object? scale = const $CopyWithPlaceholder()}) {
    return CanvasData(
      scale: scale == const $CopyWithPlaceholder() || scale == null
          ? _value.scale
          // ignore: cast_nullable_to_non_nullable
          : scale as double,
    );
  }
}

extension $CanvasDataCopyWith on CanvasData {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCanvasData.copyWith(...)` or `instanceOfCanvasData.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CanvasDataCWProxy get copyWith => _$CanvasDataCWProxyImpl(this);
}
