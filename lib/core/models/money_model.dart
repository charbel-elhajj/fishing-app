import 'package:click_and_fish/core/entities/money.dart';
import 'package:json_annotation/json_annotation.dart';

part 'money_model.g.dart';

@JsonSerializable()
class MoneyModel extends Money {
  MoneyModel({required super.amount, required super.currency});

  factory MoneyModel.fromJson(Map<String, dynamic> json) {
    return _$MoneyModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MoneyModelToJson(this);
}
