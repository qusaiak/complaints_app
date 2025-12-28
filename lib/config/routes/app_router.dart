import 'package:complaints_app/config/routes/route_animation.dart';
import 'package:complaints_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/base/presentation/bloc/base_bloc.dart';
import '../../features/base/presentation/pages/base_page.dart';
import '../../features/home/presentation/pages/home_page.dart';

abstract class AppRouter {
  /////////////////////////////////////////////////////////////////////////////
  // Static paths
  static const kLoginPage = '/login';
  static const kRegisterPage = '/register';

  // Main sections
  static const kHomePage = '/home';

  /////////////////////////////////////////////////////////////////////////////
  // Navigator Keys
  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _rootNavigatorHome = GlobalKey<NavigatorState>(
    debugLabel: 'shellHome',
  );

  /////////////////////////////////////////////////////////////////////////////
  // Router
  static final router = GoRouter(
    initialLocation: AppRouter.kLoginPage,
    navigatorKey: rootNavigatorKey,
    routes: [
      GoRoute(
        path: AppRouter.kLoginPage,
        pageBuilder: (context, state) =>
            slideTransitionHorizontal(const LoginPage()),
      ),

      GoRoute(
        path: AppRouter.kRegisterPage,
        pageBuilder: (context, state) =>
            slideTransitionHorizontal(const RegisterPage()),
      ),

      // Shell for main app
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return BlocProvider<BaseBloc>(
            create: (_) => sl<BaseBloc>(),
            child: BasePage(navigationShell: navigationShell),
          );
        },
        branches: [
          StatefulShellBranch(
            initialLocation: AppRouter.kHomePage,
            navigatorKey: _rootNavigatorHome,
            routes: [
              GoRoute(
                path: AppRouter.kHomePage,
                pageBuilder: (context, state) =>
                    slideTransitionHorizontal(HomePage(key: state.pageKey)),
              ),
            ],
          ),
        ],
      ),
    ],
    // redirect: (context, state) {
    //   debugPrint(state.fullPath);
    //   if (token == 'No data found!') {
    //     return kLoginPage;
    //   }
    //   return null;
    // },
  );
}
