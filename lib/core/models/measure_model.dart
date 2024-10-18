import 'package:click_and_fish/core/entities/measure.dart';
import 'package:json_annotation/json_annotation.dart';

part 'measure_model.g.dart';

@JsonSerializable()
class MeasureModel extends Measure {
  MeasureModel({required super.value, required super.unit});

  factory MeasureModel.fromJson(Map<String, dynamic> json) {
    return _$MeasureModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MeasureModelToJson(this);
}
