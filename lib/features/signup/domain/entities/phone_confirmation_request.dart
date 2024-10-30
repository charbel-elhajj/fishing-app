class PhoneConfirmationRequest {
  final String dialCode;
  final String phone;
  final String code;

  PhoneConfirmationRequest({
    required this.dialCode,
    required this.phone,
    required this.code,
  });
}
