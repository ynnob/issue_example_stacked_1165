// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenDto _$TokenDtoFromJson(Map<String, dynamic> json) => TokenDto(
      json['key'] as String,
      json['id'] as String,
      DateTime.parse(json['expiration_date'] as String),
    );

Map<String, dynamic> _$TokenDtoToJson(TokenDto instance) => <String, dynamic>{
      'key': instance.key,
      'id': instance.id,
      'expiration_date': instance.expirationDate.toIso8601String(),
    };
