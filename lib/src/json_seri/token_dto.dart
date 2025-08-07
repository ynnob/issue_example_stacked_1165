import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_dto.g.dart';

@JsonSerializable()
class TokenDto {
  TokenDto(this.key, this.id, this.expirationDate);

  /// Connect the generated [_$TokenDtoFromJson] function to the `fromJson`
  /// factory.
  factory TokenDto.fromJson(Map<String, dynamic> json) =>
      _$TokenDtoFromJson(json);
  final String key;
  String id;
  final DateTime expirationDate;

  /// Connect the generated [_$TokenDtoToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$TokenDtoToJson(this);
}
