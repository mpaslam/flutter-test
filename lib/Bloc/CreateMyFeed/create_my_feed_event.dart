part of 'create_my_feed_bloc.dart';

abstract class CreateMyFeedEvent {}

class FetchCreateMyFeedEvent extends CreateMyFeedEvent {

  final String description;
  final File videoFile;
  final File imageFile;
  final List<int> categoryIds;

  FetchCreateMyFeedEvent({
    required this.description,
    required this.videoFile,
    required this.imageFile,
    required this.categoryIds,
  });

}
