import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/resources/data_state.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final NetworkInfo _networkInfo;

  HomeBloc(this._networkInfo)
    : super(
        const HomeState().copyWith(
          homeStatus: HomeStatus.initial,
          isLoadingFetchData: false,
        ),
      ) {
    on<FetchData>(onFetchData);
  }

  Future<void> onFetchData(FetchData event, Emitter<HomeState> emit) async {}
}
