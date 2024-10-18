// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'measure_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MeasureModel _$MeasureModelFromJson(Map json) => MeasureModel(
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$MeasureModelToJson(MeasureModel instance) => <String, dynamic>{
      'value': instance.value,
      'unit': instance.unit,
    };
