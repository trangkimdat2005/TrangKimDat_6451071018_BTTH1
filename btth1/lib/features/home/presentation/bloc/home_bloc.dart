import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:btth1/features/home/domain/entities/home_user.dart';
import 'package:btth1/features/home/domain/repositories/home_repository.dart';
import 'package:btth1/features/home/presentation/bloc/home_event.dart';
import 'package:btth1/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required HomeRepository repository}) : _repository = repository, super(const HomeInitial()) {
    on<HomeLoadRequested>(_onLoadRequested);
    on<HomeLogoutRequested>(_onLogoutRequested);
  }

  final HomeRepository _repository;

  Future<void> _onLoadRequested(
    HomeLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final user = _repository.getCurrentUser();
      if (user != null) {
        emit(HomeLoaded(user));
      } else {
        emit(const HomeLogoutSuccess());
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    HomeLogoutRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      await _repository.logout();
      emit(const HomeLogoutSuccess());
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
