import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:machinetestt/Repositary/Api/Login/login_api.dart';
import 'package:machinetestt/Repositary/Model/login_model.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  late LoginModel loginModel;
  LoginApi loginApi = LoginApi();

  LoginBloc() : super(LoginInitial()) {
    on<fetchLoginEvent>((event, emit) async {
      emit(LoginLoading());
      try {
        loginModel = await loginApi.postuserdata(
          phoneNumber: event.phoneNumber,
          countryCode: event.countryCode,
        );
        emit(LoginLoaded(loginModel));
      } catch (e) {
        debugPrint("Errorrrrr Login: $e");
        emit(LoginError(e.toString()));
      }
    });
  }
}
