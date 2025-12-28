part of 'home_bloc.dart';

enum HomeStatus {
  initial,
  loadingFetchData,
  successFetchData,
  errorFetchData,
  noInternetConnection,
}

class HomeState extends Equatable {
  final HomeStatus? homeStatus;
  final String? token;
  final Failure? error;
  final bool? isLoadingFetchData;


  const HomeState({
    this.homeStatus,
    this.token,
    this.error,
    this.isLoadingFetchData,
  });

  HomeState copyWith({
    HomeStatus? homeStatus,
    String? token,
    Failure? error,
    bool? isLoadingFetchData,

  }) => HomeState(
    homeStatus: homeStatus ?? this.homeStatus,
    token: token ?? this.token,
    error: error ?? this.error,
    isLoadingFetchData: isLoadingFetchData ?? this.isLoadingFetchData,
  );

  @override
  List<Object?> get props => [
    homeStatus,
    token,
    error,
    isLoadingFetchData
  ];
}
