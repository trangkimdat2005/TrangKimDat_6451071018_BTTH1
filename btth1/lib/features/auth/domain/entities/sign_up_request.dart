/// Registration payload.
class SignUpRequest {
  const SignUpRequest({
    required this.fullName,
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  final String fullName;
  final String email;
  final String password;
  final bool rememberMe;
}
