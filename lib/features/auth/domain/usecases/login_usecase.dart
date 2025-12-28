import '../../../../core/resources/data_state.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/login_user_model.dart';
import '../repository/auth_repo.dart';

class LoginUseCase
    implements UseCase<DataState<LoginResponseModel>, LoginParams> {
  final AuthRepository authRepository;

  LoginUseCase(this.authRepository);

  @override
  Future<DataState<LoginResponseModel>> call({LoginParams? params}) {
    return authRepository.login(params!.email, params.password);
  }
}


class LoginParams {
  final String email;
  final String password;

  LoginParams({required this.email, required this.password});
}
