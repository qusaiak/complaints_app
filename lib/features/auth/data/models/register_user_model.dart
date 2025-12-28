import '../../domain/entities/register_user_entity.dart';

class RegisterUserModel extends RegisterUserEntity {
  const RegisterUserModel({
    super.firstName,
    super.lastName,
    super.email,
    super.cardId,
    super.birthday,
    super.id,
    super.token,
  });

  factory RegisterUserModel.fromJson(Map<String, dynamic> map) {
    return RegisterUserModel(
      firstName: map['firstName'] ?? "",
      lastName: map['lastName'] ?? "",
      email: map['email'] ?? "",
      cardId: map['cardId'] ?? "",
      birthday: map['birthday'] ?? "",
      id: map['id'] ?? 0,
      token: map['token'] ?? "",
    );
  }

  @override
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
