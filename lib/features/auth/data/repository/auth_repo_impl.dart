import 'package:dio/dio.dart';
import '../../../../core/resources/data_state.dart';
import '../../domain/entities/register_user_entity.dart';
import '../../domain/repository/auth_repo.dart';
import '../data_sources/auth_api_service.dart';
import '../models/login_user_model.dart';
import '../models/register_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService _authApiService;

  AuthRepositoryImpl(this._authApiService);

  @override
  Future<DataState<LoginResponseModel>> login(
    String email,
    String password,
  ) async {
    try {
      final httpResponse = await _authApiService.login(email, password);
      return processApiResponse<LoginResponseModel>(
        httpResponse,
        (json) => LoginResponseModel.fromJson(json),
      );
    } on DioException catch (e) {
      return handleDioException<LoginResponseModel>(e);
    }
  }

  @override
  Future<DataState<RegisterUserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String cardId,
    String birthday,
    String password,
  ) async {
    try {
      final httpResponse = await _authApiService.register(
        firstName,
        lastName,
        email,
        cardId,
        birthday,
        password,
      );
      return processApiResponse<RegisterUserEntity>(httpResponse, (
        returnedData,
      ) {
        return RegisterUserModel.fromJson(returnedData);
      });
    } on DioException catch (e) {
      return handleDioException<RegisterUserEntity>(e);
    }
  }
}
