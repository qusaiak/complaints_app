import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../config/endpoints.dart';
import '../../../../config/api_url_parameters.dart';
import '../../../../core/utils/base_api/base_model.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio) {
    return _AuthApiService(dio);
  }

  @POST(Endpoints.login)
  Future<HttpResponse<BaseResponseModel>> login(
    @Field(ApiUrlParameters.email) String email,
    @Field(ApiUrlParameters.password) String password,
  );

  @POST(Endpoints.register)
  Future<HttpResponse<BaseResponseModel>> register(
    @Field(ApiUrlParameters.firstName) String firstName,
    @Field(ApiUrlParameters.lastName) String lastName,
    @Field(ApiUrlParameters.email) String email,
    @Field(ApiUrlParameters.cardId) String cardId,
    @Field(ApiUrlParameters.birthday) String birthday,
    @Field(ApiUrlParameters.password) String password,
  );
}
