/// Email/password pair for sign-in.
class LoginCredentials {
  const LoginCredentials({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  final String email;
  final String password;
  final bool rememberMe;
}
