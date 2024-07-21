class ResetPasswordConfirmationRequest {
  ResetPasswordConfirmationRequest({
    required this.email,
    required this.token,
    required this.code,
  });

  final String email;
  final String token;
  final String code;
}
