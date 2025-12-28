part of 'auth_bloc.dart';

enum AuthStatus {
  initial,
  loadingLogin,
  successLogin,
  errorLogin,
  loadingRegister,
  successRegister,
  errorRegister,
  changePassword,
  changeDate,
  noInternetConnection,
}

class AuthState extends Equatable {
  final AuthStatus? authStatus;
  final String? token;
  final Failure? error;
  final LoginUserModel? loginUserEntity;
  final RegisterUserEntity? registerUserEntity;
  final bool? isLoadingLogin;
  final bool? isLoadingRegister;
  final bool? isPasswordVis;
  final DateTime? selectedDate;
  final String? selectedDateString;


  const AuthState({
    this.authStatus,
    this.token,
    this.error,
    this.loginUserEntity,
    this.registerUserEntity,
    this.isLoadingLogin,
    this.isLoadingRegister,
    this.isPasswordVis,
    this.selectedDate,
    this.selectedDateString,
  });

  AuthState copyWith({
    AuthStatus? authStatus,
    String? token,
    Failure? error,
    LoginUserModel? loginUserEntity,
    bool? isLoadingLogin,
    bool? isLoadingRegister,
    RegisterUserEntity? registerUserEntity,
    bool? isPasswordVis,
    DateTime? selectedDate,
    String? selectedDateString,

  }) => AuthState(
    authStatus: authStatus ?? this.authStatus,
    token: token ?? this.token,
    error: error ?? this.error,
    loginUserEntity: loginUserEntity ?? this.loginUserEntity,
    registerUserEntity: registerUserEntity ?? this.registerUserEntity,
    isLoadingLogin: isLoadingLogin ?? this.isLoadingLogin,
    isLoadingRegister: isLoadingRegister ?? this.isLoadingRegister,
    isPasswordVis: isPasswordVis ?? this.isPasswordVis,
    selectedDate: selectedDate ?? this.selectedDate,
    selectedDateString: selectedDateString ?? this.selectedDateString,
  );

  @override
  List<Object?> get props => [
    authStatus,
    token,
    error,
    loginUserEntity,
    registerUserEntity,
    isLoadingLogin,
    isLoadingRegister,
    isPasswordVis,
    selectedDate,
    selectedDateString,
  ];
}
