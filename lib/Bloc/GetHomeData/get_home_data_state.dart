part of 'get_home_data_bloc.dart';

abstract class GetHomeDataState {}

final class GetHomeDataInitial extends GetHomeDataState {}

final class GetHomeDataLoading extends GetHomeDataState {}

final class GetHomeDataLoaded extends GetHomeDataState {
  final GetHomeDataModel getHomeDataModel;

  GetHomeDataLoaded({required this.getHomeDataModel});
}

final class GetHomeDataError extends GetHomeDataState {
  final String message;
  GetHomeDataError({required this.message});
}
