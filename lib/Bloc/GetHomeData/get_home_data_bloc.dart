import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:machinetestt/Repositary/Api/HomeData/get_home_data_api.dart';
import 'package:machinetestt/Repositary/Model/get_home_data_model.dart';
part 'get_home_data_event.dart';
part 'get_home_data_state.dart';

class GetHomeDataBloc extends Bloc<GetHomeDataEvent, GetHomeDataState> {
  late GetHomeDataModel getHomeDataModel;
  GetHomeDataApi getHomeDataApi = GetHomeDataApi();

  GetHomeDataBloc() : super(GetHomeDataInitial()) {
    on<FetchGetHomeDataEvent>((event, emit) async {
      emit(GetHomeDataLoading());
      try {
        getHomeDataModel = await getHomeDataApi.get();
        emit(GetHomeDataLoaded(getHomeDataModel: getHomeDataModel));
      } catch (e) {
        debugPrint("Errorrrrrrrrrr home daataa: $e");
        emit(GetHomeDataError(message: e.toString()));
      }
    });
  }
}
