import 'package:click_and_fish/core/entities/bank_information.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bank_information_model.g.dart';

@JsonSerializable()
class BankInformationModel extends BankInformation {
  BankInformationModel({
    required super.accountType,
    required super.accountId,
  });

  factory BankInformationModel.fromJson(Map<String, dynamic> json) {
    return _$BankInformationModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankInformationModelToJson(this);
}
