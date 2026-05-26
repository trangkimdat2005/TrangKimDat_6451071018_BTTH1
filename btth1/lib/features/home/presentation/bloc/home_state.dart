import 'package:equatable/equatable.dart';
import 'package:btth1/features/home/domain/entities/home_user.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded(this.user);

  final HomeUser user;

  @override
  List<Object?> get props => [user];
}

class HomeLogoutSuccess extends HomeState {
  const HomeLogoutSuccess();
}

class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
