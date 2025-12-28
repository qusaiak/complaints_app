import 'package:equatable/equatable.dart';

class LoginUserEntity extends Equatable {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? cardId;
  final String? birthday;

  const LoginUserEntity({
    this.firstName,
    this.lastName,
    this.email,
    this.cardId,
    this.birthday,
  });

  @override
  List<Object?> get props =>
      [firstName, lastName, email, cardId, birthday];
}
