import 'package:click_and_fish/core/entities/address_prediction.dart';
import 'package:json_annotation/json_annotation.dart';

part 'address_prediction_model.g.dart';

@JsonSerializable()
class AddressPredictionModel extends AddressPrediction {
  AddressPredictionModel({required super.placeId, required super.description});

  factory AddressPredictionModel.fromJson(Map<String, dynamic> json) {
    return _$AddressPredictionModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AddressPredictionModelToJson(this);
}
