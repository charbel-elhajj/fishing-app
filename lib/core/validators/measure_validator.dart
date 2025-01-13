String? measureValidator(String? value, String errorMessage) {
  if (value == null || value.isEmpty) {
    return errorMessage;
  }

  final measure = double.tryParse(value);
  if (measure == null) {
    return errorMessage;
  }

  return null;
}
