import 'package:complaints_app/features/auth/presentation/widgets/app_title.dart';
import 'package:complaints_app/features/auth/presentation/widgets/row_widget.dart';
import 'package:complaints_app/features/auth/presentation/widgets/title_auth_widget.dart';
import 'package:complaints_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../config/theme/colors.dart';
import '../../../../config/theme/styles.dart';
import '../../../../core/utils/cache_helper.dart';
import '../../../../core/utils/functions/spinkit.dart';
import '../../../../core/utils/functions/validator.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_toast.dart';
import '../../../../core/widgets/default_textformfield.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../base/presentation/bloc/base_bloc.dart';
import '../bloc/auth_bloc.dart';

class LoginBody extends StatelessWidget {
  LoginBody({super.key});

  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _passwordFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state.authStatus == AuthStatus.successLogin) {
          BlocProvider.of<BaseBloc>(
            context,
          ).add(const ChangeBottomNavBarIndex(0));
          GoRouter.of(context).go(AppRouter.kHomePage);
          // token = state.token;
          // firstName = state.loginUserEntity!.firstName;
          // lastName = state.loginUserEntity!.lastName;
          // email =
          //     state.loginUserEntity!.email;
          // cardId =
          //     state.loginUserEntity!.cardId;
          // birthday =
          //     state.loginUserEntity!.birthday;
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.tokenKey,
          //   value: token,
          // );
          // //
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.firstNameKey,
          //   value: firstName,
          // );
          // //
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.lastNameKey,
          //   value: lastName,
          // );
          // //
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.emailKey,
          //   value: email,
          // );
          // //
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.cardIdKey,
          //   value: cardId,
          // );
          // //
          // await SecureStorage.writeSecureData(
          //   key: SecureStorage.birthdayKey,
          //   value: birthday,
          // );
          //
          showToast(
            text: AppLocalizations.of(context)!.successful_login_message,
            state: ToastState.success,
          );
        }
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTitle(),
                SizedBox(height: 70.h),
                TitleAuthWidget(AppLocalizations.of(context)!.login),
                def_TextFromField(
                  textColor: theme.onSurface,
                  labelText: AppLocalizations.of(context)!.email,
                  hintStyle: Styles.textStyle12.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  labelStyle: Styles.textStyle14.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  key: const Key('email_field'),
                  cursorColor: theme.primary,
                  autValidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  focusNode: _emailFocusNode,
                  maxLines: 1,
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: theme.onSurfaceVariant,
                    size: 26,
                  ),
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_passwordFocusNode);
                  },
                  maxLength: 100,
                  validator: (value) => Validator.validateEmail(value, context),
                ),
                SizedBox(height: 20.h),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return def_TextFromField(
                      textColor: theme.onSurface,
                      labelText: AppLocalizations.of(context)!.password,
                      labelStyle: Styles.textStyle14.copyWith(
                        color: theme.onSurfaceVariant,
                      ),
                      key: const Key('login_password_field'),
                      cursorColor: theme.primary,
                      focusNode: _passwordFocusNode,
                      keyboardType: TextInputType.visiblePassword,
                      maxLines: 1,
                      controller: _passwordController,
                      obscureText: !state.isPasswordVis!,
                      autValidateMode: AutovalidateMode.onUserInteraction,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: theme.onSurfaceVariant,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(
                            const ChangePasswordView(),
                          );
                        },
                        icon: state.isPasswordVis!
                            ? Icon(
                                Icons.visibility_off_outlined,
                                color: theme.onSurfaceVariant,
                                size: 26,
                              )
                            : Icon(
                                Icons.visibility_outlined,
                                color: theme.onSurfaceVariant,
                                size: 26,
                              ),
                      ),
                      validator: (value) =>
                          Validator.validatePassword(value, context),
                    );
                  },
                ),
                SizedBox(height: 10.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      // GoRouter.of(context).push(
                      //   "${AppRouter.kLoginPage}/${AppRouter.kForgotPasswordPage}",
                      // );
                    },
                    child: Text(
                      AppLocalizations.of(context)!.forgot_password,
                      style: Styles.textStyle12.copyWith(
                        color: theme.primary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return CustomElevatedButton(
                      text: state.isLoadingLogin!
                          ? AppLocalizations.of(context)!.logging_in
                          : AppLocalizations.of(context)!.login,
                      rightIcon: state.isLoadingLogin!
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: spinKitApp(Colors.white),
                            )
                          : const SizedBox(),
                      isDisabled: state.isLoadingLogin,
                      height: 40.h,
                      buttonTextStyle: Styles.textStyle16.copyWith(
                        color: theme.onPrimary,
                        fontWeight: FontWeight.w400,
                      ),
                      margin: EdgeInsets.symmetric(vertical: 10.h),
                      buttonStyle: ElevatedButton.styleFrom(
                        disabledBackgroundColor: AppColor.primaryLight,
                        backgroundColor: theme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        shadowColor: Colors.white,
                      ),
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(
                            Login(
                              _emailController.text.trim(),
                              _passwordController.text.trim(),
                            ),
                          );
                          // GoRouter.of(context).go(AppRouter.kHomePage);
                        }
                      },
                    );
                  },
                ),
                RowWidget(
                  text: AppLocalizations.of(context)!.do_not_have_an_account,
                  textButton: AppLocalizations.of(context)!.register,
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    GoRouter.of(context).push(AppRouter.kRegisterPage);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
