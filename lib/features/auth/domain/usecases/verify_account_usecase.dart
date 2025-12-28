// import '../../../../core/resources/data_state.dart';
// import '../../../../core/usecases/usecase.dart';
// import '../repository/auth_repo.dart';
//
// class VerifyAccountUseCase implements UseCase<DataState<void>, VerifyAccountParams> {
//   final AuthRepository authRepository;
//
//   VerifyAccountUseCase(this.authRepository);
//
//   @override
//   Future<DataState<void>> call({VerifyAccountParams? params}) {
//     return authRepository.verifyAccount(params!.gsm, params.verificationCode);
//   }
// }
//
// class VerifyAccountParams {
//   final String gsm;
//   final String verificationCode;
//
//   VerifyAccountParams({required this.gsm, required this.verificationCode});
// }
