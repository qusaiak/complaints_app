import '../../../../core/resources/data_state.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/register_user_entity.dart';
import '../repository/auth_repo.dart';

class RegisterUseCase
    implements UseCase<DataState<RegisterUserEntity>, RegisterParams> {
  final AuthRepository authRepository;

  RegisterUseCase(this.authRepository);

  @override
  Future<DataState<RegisterUserEntity>> call({RegisterParams? params}) {
    return authRepository.register(
      params!.firstName,
      params.lastName,
      params.email,
      params.cardId,
      params.birthday,
      params.password,
    );
  }
}

class RegisterParams {
  final String firstName;
  final String lastName;
  final String email;
  final String cardId;
  final String birthday;
  final String password;

  RegisterParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.cardId,
    required this.birthday,
    required this.password,
  });
}
