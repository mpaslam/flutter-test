import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:machinetestt/Repositary/Api/GetMyFeed/get_my_feed_api.dart';
import 'package:machinetestt/Repositary/Model/get_my_feed_model.dart';
part 'get_my_feed_event.dart';
part 'get_my_feed_state.dart';

class GetMyFeedBloc extends Bloc<GetMyFeedEvent, GetMyFeedState> {
  late GetMyFeedModel getMyFeedModel;
  GetMyFeedApi getMyFeedApi = GetMyFeedApi();

  GetMyFeedBloc() : super(GetMyFeedInitial()) {
    on<FetchGetMyFeedEvent>((event, emit) async {
      emit(GetMyFeedLoading());
      try {
        getMyFeedModel = await getMyFeedApi.get();
        emit(GetMyFeedLoaded(getMyFeedModel: getMyFeedModel));
      } catch (e) {
        debugPrint("errorrrrrr myfeeed $e");
        emit(GetMyFeedError(message: e.toString()));
      }
    });
  }
}
