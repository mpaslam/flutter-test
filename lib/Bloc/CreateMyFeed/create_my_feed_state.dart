part of 'create_my_feed_bloc.dart';

abstract class CreateMyFeedState {}

final class CreateMyFeedInitial extends CreateMyFeedState {}

final class CreateMyFeedLoading extends CreateMyFeedState {}

final class CreateMyFeedSuccess extends CreateMyFeedState {
  final String message;
  CreateMyFeedSuccess({required this.message});
}

final class CreateMyFeedError extends CreateMyFeedState {
  final String message;
  CreateMyFeedError({required this.message});
}
