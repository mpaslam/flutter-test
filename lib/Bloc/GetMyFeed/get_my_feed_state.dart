part of 'get_my_feed_bloc.dart';

abstract class GetMyFeedState {}

final class GetMyFeedInitial extends GetMyFeedState {}

final class GetMyFeedLoading extends GetMyFeedState {}

final class GetMyFeedLoaded extends GetMyFeedState {
  final GetMyFeedModel getMyFeedModel;

  GetMyFeedLoaded({required this.getMyFeedModel});
}

final class GetMyFeedError extends GetMyFeedState {
  final String message; 

  GetMyFeedError({required this.message});
}
