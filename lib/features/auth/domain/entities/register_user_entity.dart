import 'package:equatable/equatable.dart';

class RegisterUserEntity extends Equatable {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? cardId;
  final String? birthday;
  final int? id;
  final String? token;

  const RegisterUserEntity({
    this.firstName,
    this.lastName,
    this.email,
    this.cardId,
    this.birthday,
    this.id,
    this.token,
  });

  @override
  List<Object?> get props => [firstName, lastName, email, cardId, birthday, id, token];

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'cardId': cardId,
      'birthday': birthday,
      'id': id,
      'token': token,
    };
  }
}