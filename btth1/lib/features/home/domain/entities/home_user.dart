import 'package:equatable/equatable.dart';

class HomeUser {
  const HomeUser({
    required this.email,
    this.displayName,
  });

  final String email;
  final String? displayName;
}
