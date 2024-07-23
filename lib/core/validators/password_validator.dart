String? passwordValidator(String? value, String errorMessage) {
  if (value == null || value.length < 8) {
    return errorMessage;
  }

  final hasLetter = value.contains(RegExp(r'[a-zA-Z]'));
  if (!hasLetter) {
    return errorMessage;
  }

  final hasDigit = value.contains(RegExp(r'\d'));
  if (!hasDigit) {
    return errorMessage;
  }

  final hasSpecialCharacter = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  if (!hasSpecialCharacter) {
    return errorMessage;
  }

  return null;
}
