// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';
import 'package:fish_mate/features/login/domain/entities/email_login_response.dart';

part 'email_login_response_model.g.dart';

@JsonSerializable()
class EmailLoginResponseModel extends EmailLoginResponse {
  factory EmailLoginResponseModel.fromJson(Map<String, dynamic> json) {
    return _$EmailLoginResponseModelFromJson(json);
  }

  EmailLoginResponseModel({required super.token});

  Map<String, dynamic> toJson() => _$EmailLoginResponseModelToJson(this);
}
