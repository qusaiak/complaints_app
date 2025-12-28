import '../../domain/entities/login_user_entity.dart';

class LoginUserModel extends LoginUserEntity {
  const LoginUserModel({
    super.firstName,
    super.lastName,
    super.email,
    super.cardId,
    super.birthday,
  });

  factory LoginUserModel.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const LoginUserModel();
    }

    return LoginUserModel(
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      cardId: map['cardId'] ?? '',
      birthday: map['birthday'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName ?? '',
      'lastName': lastName ?? '',
      'email': email ?? '',
      'cardId': cardId ?? '',
      'birthday': birthday ?? '',
    };
  }
}

class LoginResponseModel {
  final LoginUserModel user;
  final String token;

  LoginResponseModel({
    required this.user,
    required this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final dataMap = json['data'] as Map<String, dynamic>? ?? {};
    return LoginResponseModel(
      user: LoginUserModel.fromJson(dataMap),
      token: dataMap['token'] as String? ?? json['token'] as String? ?? '',
    );
  }
}
