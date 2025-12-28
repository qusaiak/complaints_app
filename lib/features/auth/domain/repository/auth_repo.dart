import '../../../../core/resources/data_state.dart';
import '../../data/models/login_user_model.dart';
import '../entities/register_user_entity.dart';

abstract class AuthRepository {
  Future<DataState<LoginResponseModel>> login(
      String email,
      String password,
      );

  Future<DataState<RegisterUserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String cardId,
    String birthday,
    String password,
  );
}
