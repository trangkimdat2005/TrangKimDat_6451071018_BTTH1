import 'package:btth1/core/usecases/usecase.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class ResendPasswordResetEmail implements UseCase<void, String> {
  ResendPasswordResetEmail(this._repository);

  final AuthRepository _repository;

  @override
  Future<void> call(String email) =>
      _repository.resendPasswordResetEmail(email);
}
