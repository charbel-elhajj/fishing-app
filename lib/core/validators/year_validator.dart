String? yearValidator(String? value, String errorMessage) {
  if (value == null || value.isEmpty) {
    return errorMessage;
  }

  final year = int.tryParse(value);
  if (year == null) {
    return errorMessage;
  }
  if (year > DateTime.now().year) {
    return errorMessage;
  }

  return null;
}
