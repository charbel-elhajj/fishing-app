String? equalityValidator(String? value, String expected, String errorMessage) {
  if (value != expected) {
    return errorMessage;
  }

  return null;
}
