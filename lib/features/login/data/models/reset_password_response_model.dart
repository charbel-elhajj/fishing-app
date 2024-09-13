// ignore: depend_on_referenced_packages
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reset_password_response_model.g.dart';

@JsonSerializable()
class ResetPasswordResponseModel extends ResetPasswordResponse {
  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return _$ResetPasswordResponseModelFromJson(json);
  }

  ResetPasswordResponseModel({required super.email, required super.token});

  Map<String, dynamic> toJson() => _$ResetPasswordResponseModelToJson(this);
}
