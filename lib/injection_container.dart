import 'dart:io';
import 'dart:ui';

import 'package:complaints_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'config/config.dart';
import 'core/network/network_info.dart';
import 'core/utils/bloc_observer.dart';
import 'core/utils/cache_helper.dart';
import 'features/auth/data/data_sources/auth_api_service.dart';
import 'features/auth/data/repository/auth_repo_impl.dart';
import 'features/auth/domain/repository/auth_repo.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/base/presentation/bloc/base_bloc.dart';

final sl = GetIt.instance;

// define main variables

var languageCode;
var locale;
var selectedLanguageValue;

String? token;
String? firstName;
String? lastName;
String? email;
String? cardId;
String? birthday;

Future<void> initializeDependencies() async {
  // Bloc Observer
  Bloc.observer = MyBlocObserver();

  // Secure Storage
  CacheHelper.init();
  SecureStorage.initStorage();

  // Variables getting
  token = await SecureStorage.readSecureData(key: SecureStorage.tokenKey);
  firstName = await SecureStorage.readSecureData(
    key: SecureStorage.firstNameKey,
  );
  lastName = await SecureStorage.readSecureData(key: SecureStorage.lastNameKey);
  email = await SecureStorage.readSecureData(key: SecureStorage.emailKey);
  cardId = await SecureStorage.readSecureData(key: SecureStorage.cardIdKey);
  birthday = await SecureStorage.readSecureData(key: SecureStorage.birthdayKey);
  languageCode = await SecureStorage.readSecureData(
    key: SecureStorage.languageCodeKey,
  );

  //////////////////////////////////////////////////////////////////////////////////////////

  if (languageCode == 'No data found!') {
    String languageSystem = '';
    languageSystem = Platform.localeName.split('_')[0];
    locale = Locale(languageSystem);
    languageCode = languageSystem;
    if (languageCode == "en") {
      selectedLanguageValue = 1;
    } else {
      selectedLanguageValue = 2;
    }
  } else if (languageCode == 'en') {
    locale = const Locale('en');
    selectedLanguageValue = 1;
  } else {
    locale = const Locale('ar');
    selectedLanguageValue = 2;
  }

  // Dio
  Dio dio = Dio(
    BaseOptions(
      baseUrl: Configuration.baseUrl,
      receiveDataWhenStatusError: true,
      headers: {
        'Accept': 'application/json',
        // 'language': languageCode,
      },
      connectTimeout: const Duration(seconds: 25),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ),
  );

  // customization
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
      enabled: kDebugMode,
    ),
  );

  // init dio
  sl.registerSingleton<Dio>(dio);

  // Dependencies (Services)
  sl.registerSingleton<AuthApiService>(AuthApiService(sl()));

  // Repositories
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(sl()));

  // UseCases
  //////////////////////////////////////////////////////////////////////////////
  // Auth
  sl.registerSingleton<LoginUseCase>(LoginUseCase(sl()));
  sl.registerSingleton<RegisterUseCase>(RegisterUseCase(sl()));
  // Network
  sl.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(InternetConnectionChecker.createInstance()),
  );
  //////////////////////////////////////////////////////////////////////////////

  // Bloc
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(sl<LoginUseCase>(), sl<RegisterUseCase>(), sl<NetworkInfo>()),
  );

  sl.registerFactory<BaseBloc>(() => BaseBloc());
}

void configLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.green
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.yellow
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = false
    ..dismissOnTap = false;
}
