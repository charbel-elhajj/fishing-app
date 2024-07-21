String? lengthValidator(String? value, int length, String errorMessage) {
  if (value == null || value.isEmpty || value.length != length) {
    return errorMessage;
  }
  return null;
}
