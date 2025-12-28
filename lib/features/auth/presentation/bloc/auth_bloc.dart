import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/resources/data_state.dart';
import '../../data/models/login_user_model.dart';
import '../../domain/entities/login_user_entity.dart';
import '../../domain/entities/register_user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final NetworkInfo _networkInfo;

  AuthBloc(this._loginUseCase, this._registerUseCase, this._networkInfo)
    : super(
        const AuthState().copyWith(
          authStatus: AuthStatus.initial,
          isPasswordVis: false,
          isLoadingLogin: false,
          isLoadingRegister: false,
          selectedDateString: "",
        ),
      ) {
    on<Login>(onLogin);
    on<ChangePasswordView>(onChangePasswordView);
    on<SelectDate>(onSelectDate);
    on<Register>(onRegister);
  }

  Future<void> _handleAuthEvent<T>(
    Emitter<AuthState> emit,
    Future<DataState<T>> Function() useCase,
    AuthStatus loadingStatus,
    AuthStatus successStatus,
    AuthStatus errorStatus, {
    bool isLoadingLogin = false,
    bool isLoadingRegister = false,
    Function(T)? onSuccess,
  }) async {
    emit(
      state.copyWith(authStatus: loadingStatus, isLoadingLogin: isLoadingLogin),
    );
    final isConnected = await _networkInfo.isConnected;
    if (!isConnected) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.noInternetConnection,
          isLoadingLogin: false,
          isLoadingRegister: false,
          error: const ConnectionFailure('No Internet Connection', ""),
        ),
      );
      return;
    }

    try {
      final dataState = await useCase();

      if (dataState is DataSuccess) {
        if (onSuccess != null) onSuccess(dataState.data!);
        emit(
          state.copyWith(
            authStatus: successStatus,
            isLoadingLogin: false,
            isLoadingRegister: false,
            isPasswordVis: false,
          ),
        );
      } else if (dataState is DataFailed) {
        emit(
          state.copyWith(
            authStatus: errorStatus,
            isLoadingLogin: false,
            isLoadingRegister: false,
            error: ServerFailure.fromDioError(dataState.error!),
          ),
        );
      }
    } on DioException catch (e) {
      emit(
        state.copyWith(
          authStatus: errorStatus,
          isLoadingLogin: false,
          isLoadingRegister: false,
          error: ServerFailure.fromDioError(e),
        ),
      );
    }
  }

  Future<void> onLogin(Login event, Emitter<AuthState> emit) async {
    await _handleAuthEvent<LoginResponseModel>(
      emit,
      () => _loginUseCase(
        params: LoginParams(email: event.email, password: event.password),
      ),
      AuthStatus.loadingLogin,
      AuthStatus.successLogin,
      AuthStatus.errorLogin,
      isLoadingLogin: true,
      onSuccess: (data) =>
          emit(state.copyWith(loginUserEntity: data.user, token: data.token)),
    );
  }

  Future<void> onRegister(Register event, Emitter<AuthState> emit) async {
    await _handleAuthEvent<RegisterUserEntity>(
      emit,
      () => _registerUseCase(
        params: RegisterParams(
          firstName: event.firstName,
          lastName: event.lastName,
          email: event.email,
          cardId: event.cardId,
          birthday: event.birthday,
          password: event.password,
        ),
      ),
      AuthStatus.loadingRegister,
      AuthStatus.successRegister,
      AuthStatus.errorRegister,
      isLoadingRegister: true,
      onSuccess: (data) => emit(state.copyWith(registerUserEntity: data)),
    );
  }

  void onChangePasswordView(
    ChangePasswordView event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        authStatus: AuthStatus.changePassword,
        isPasswordVis: !state.isPasswordVis!,
      ),
    );
  }

  void onSelectDate(SelectDate event, Emitter<AuthState> emit) async {
    DateTime value = event.selectedDate;
    String birthDateString = DateFormat('yyyy/MM/dd').format(value);
    emit(
      state.copyWith(
        authStatus: AuthStatus.changeDate,
        selectedDate: value,
        selectedDateString: birthDateString,
      ),
    );
  }
}
