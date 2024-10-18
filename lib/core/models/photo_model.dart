import 'package:click_and_fish/core/entities/photo.dart';
import 'package:json_annotation/json_annotation.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class PhotoModel extends Photo {
  PhotoModel({required super.url});

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return _$PhotoModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PhotoModelToJson(this);
}
