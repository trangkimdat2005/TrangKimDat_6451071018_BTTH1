import 'package:btth1/core/usecases/usecase.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class RequestPasswordReset implements UseCase<void, PasswordResetRequest> {
  RequestPasswordReset(this._repository);

  final AuthRepository _repository;

  @override
  Future<void> call(PasswordResetRequest params) =>
      _repository.requestPasswordReset(params);
}
