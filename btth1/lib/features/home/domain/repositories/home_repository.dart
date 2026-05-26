import 'package:btth1/features/home/domain/entities/home_user.dart';

abstract class HomeRepository {
  HomeUser? getCurrentUser();
  Future<void> logout();
}
