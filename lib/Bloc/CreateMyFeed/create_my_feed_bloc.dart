import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:machinetestt/Repositary/Api/CreateMyFeed/create_my_feed_api.dart';
part 'create_my_feed_event.dart';
part 'create_my_feed_state.dart';

class CreateMyFeedBloc extends Bloc<CreateMyFeedEvent, CreateMyFeedState> {
  late String message;
  CreateMyFeedApi createMyFeedApi = CreateMyFeedApi();

  CreateMyFeedBloc() : super(CreateMyFeedInitial()) {
    on<FetchCreateMyFeedEvent>((event, emit) async {
      emit(CreateMyFeedLoading());
      try {
        message = await createMyFeedApi.createPost(
          videoFile: event.videoFile,
          imageFile: event.imageFile,
          description: event.description,
          categoryIds: event.categoryIds,
        );
        emit(CreateMyFeedSuccess(message: message));
      } catch (e) {
        debugPrint("errorrrrrrrrrrrrrrrr $e");
        emit(CreateMyFeedError(message: e.toString()));
      }
    });
  }
}
