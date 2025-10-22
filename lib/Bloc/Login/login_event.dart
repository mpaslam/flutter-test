part of 'login_bloc.dart';

abstract class LoginEvent {}

class fetchLoginEvent extends LoginEvent {
  final String phoneNumber;
  final String countryCode;
  fetchLoginEvent({required this.phoneNumber, required this.countryCode,});
}
