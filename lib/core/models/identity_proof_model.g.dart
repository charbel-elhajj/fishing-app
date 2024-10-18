// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_proof_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdentityProofModel _$IdentityProofModelFromJson(Map json) => IdentityProofModel(
      fullName: json['fullName'] as String,
      idProofType: $enumDecode(_$IdProofTypesEnumMap, json['idProofType']),
    );

Map<String, dynamic> _$IdentityProofModelToJson(IdentityProofModel instance) => <String, dynamic>{
      'fullName': instance.fullName,
      'idProofType': _$IdProofTypesEnumMap[instance.idProofType]!,
    };

const _$IdProofTypesEnumMap = {
  IdProofTypes.passport: 'passport',
  IdProofTypes.idCard: 'idCard',
  IdProofTypes.driversLicense: 'driversLicense',
};
