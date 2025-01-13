import 'package:enum_to_string/enum_to_string.dart';

enum Genders { female, male, none }

enum Levels { beginner, intermediate, advanced, professional }

enum IdProofTypes { passport, idCard, driversLicense }

enum ImageUploadMethod { gallery, camera }

enum FeedbackScope { tripCreation, tripSearch, tripEnd }

String levelToString(Levels level) => EnumToString.convertToString(level);
Levels stringToLevel(String str) => EnumToString.fromString(Levels.values, str)!;
String idProofTypesToString(IdProofTypes proofType) => EnumToString.convertToString(proofType);
IdProofTypes stringToIdProofTypes(String str) => EnumToString.fromString(IdProofTypes.values, str)!;
List<String> levelToStringList(List<Levels> levels) => levels.map(levelToString).toList();
List<Levels> stringToLevelList(List<String> strings) => strings.map(stringToLevel).toList();
List<String>? levelToStringListNullable(List<Levels>? levels) => levels?.map(levelToString).toList();
List<Levels>? stringToLevelListNullable(List<String>? strings) => strings?.map(stringToLevel).toList();
String feedbackScopeToString(FeedbackScope level) => EnumToString.convertToString(level);
FeedbackScope stringToFeedbackScope(String str) => EnumToString.fromString(FeedbackScope.values, str)!;
