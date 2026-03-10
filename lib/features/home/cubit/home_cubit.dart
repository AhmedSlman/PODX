import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/core/error/failures.dart';
import 'package:podx_flutter/features/home/data/model/home_data_model.dart';
import 'package:podx_flutter/features/home/data/repo/home_repository.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final HomeDataModel data;

  HomeSuccess(this.data);
}

class HomeError extends HomeState {
  final Failure failure;
  HomeError(this.failure);
}

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _repository;

  HomeCubit(this._repository) : super(HomeInitial());

  void loadHomeData() async {
    emit(HomeLoading());
    final result = await _repository.getHomeData();
    result.fold(
      onSuccess: (data) => emit(HomeSuccess(data)),
      onFailure: (failure) => emit(HomeError(failure)),
    );
  }
}
