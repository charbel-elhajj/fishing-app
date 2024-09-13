// ignore: depend_on_referenced_packages
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reset_password_confirmation_response_model.g.dart';

@JsonSerializable()
class ResetPasswordConfirmationResponseModel extends ResetPasswordConfirmationResponse {
  factory ResetPasswordConfirmationResponseModel.fromJson(Map<String, dynamic> json) {
    return _$ResetPasswordConfirmationResponseModelFromJson(json);
  }

  ResetPasswordConfirmationResponseModel({required super.token});

  Map<String, dynamic> toJson() => _$ResetPasswordConfirmationResponseModelToJson(this);
}
