part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
}

class Login extends AuthEvent {
  final String email;
  final String password;

  const Login(this.email, this.password);

  @override
  List<Object> get props => [email, password];
}

class Register extends AuthEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String cardId;
  final String birthday;
  final String password;

  const Register(
    this.firstName,
    this.lastName,
    this.email,
    this.cardId,
    this.birthday,
    this.password,
  );

  @override
  List<Object> get props => [
    firstName,
    lastName,
    email,
    cardId,
    birthday,
    password,
  ];
}

class ChangePasswordView extends AuthEvent {
  const ChangePasswordView();
  @override
  List<Object> get props => [];
}

class SelectDate extends AuthEvent {
  final DateTime selectedDate;

  const SelectDate(this.selectedDate);

  @override
  List<Object> get props => [selectedDate];
}
