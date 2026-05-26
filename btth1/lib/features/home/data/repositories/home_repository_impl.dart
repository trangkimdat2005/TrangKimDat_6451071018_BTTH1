import 'package:btth1/features/home/domain/entities/home_user.dart';
import 'package:btth1/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._getCurrentFirebaseUser, this._signOut);

  final HomeUser? Function() _getCurrentFirebaseUser;
  final Future<void> Function() _signOut;

  @override
  HomeUser? getCurrentUser() => _getCurrentFirebaseUser();

  @override
  Future<void> logout() => _signOut();
}
