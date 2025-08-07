// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'canvas_data.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CanvasDataCWProxy {
  CanvasData scale(double scale);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CanvasData(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CanvasData(...).copyWith(id: 12, name: "My name")
  /// ````
  CanvasData call({
    double scale,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCanvasData.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCanvasData.copyWith.fieldName(...)`
class _$CanvasDataCWProxyImpl implements _$CanvasDataCWProxy {
  const _$CanvasDataCWProxyImpl(this._value);

  final CanvasData _value;

  @override
  CanvasData scale(double scale) => this(scale: scale);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CanvasData(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CanvasData(...).copyWith(id: 12, name: "My name")
  /// ````
  CanvasData call({
    Object? scale = const $CopyWithPlaceholder(),
  }) {
    return CanvasData(
      scale: scale == const $CopyWithPlaceholder()
          ? _value.scale
          // ignore: cast_nullable_to_non_nullable
          : scale as double,
    );
  }
}

extension $CanvasDataCopyWith on CanvasData {
  /// Returns a callable class that can be used as follows: `instanceOfCanvasData.copyWith(...)` or like so:`instanceOfCanvasData.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CanvasDataCWProxy get copyWith => _$CanvasDataCWProxyImpl(this);
}
