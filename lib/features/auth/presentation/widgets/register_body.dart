import 'package:complaints_app/features/auth/presentation/widgets/row_details_widget.dart';
import 'package:complaints_app/features/auth/presentation/widgets/row_widget.dart';
import 'package:complaints_app/features/auth/presentation/widgets/title_auth_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../config/theme/colors.dart';
import '../../../../config/theme/styles.dart';
import '../../../../core/error/error_codes.dart';
import '../../../../core/utils/functions/spinkit.dart';
import '../../../../core/utils/functions/validator.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/default_textformfield.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../base/presentation/bloc/base_bloc.dart';
import '../bloc/auth_bloc.dart';
import 'app_title.dart';

class RegisterBody extends StatelessWidget {
  RegisterBody({super.key});

  final TextEditingController _firstNameController = TextEditingController();
  final FocusNode _firstNameFocusNode = FocusNode();
  final TextEditingController _lastNameController = TextEditingController();
  final FocusNode _lastNameFocusNode = FocusNode();
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final TextEditingController _cardIdController = TextEditingController();
  final FocusNode _cardIdFocusNode = FocusNode();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _passwordFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).colorScheme;
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.authStatus == AuthStatus.successRegister) {
          BlocProvider.of<BaseBloc>(
            context,
          ).add(const ChangeBottomNavBarIndex(0));
          GoRouter.of(context).go(AppRouter.kHomePage);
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
                SizedBox(height: 20.h),
                TitleAuthWidget(AppLocalizations.of(context)!.register),
                def_TextFromField(
                  textColor: theme.onSurface,
                  labelText: AppLocalizations.of(context)!.first_name,
                  hintStyle: Styles.textStyle12.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  labelStyle: Styles.textStyle14.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  key: const Key('firstName_field'),
                  cursorColor: theme.primary,
                  autValidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.name,
                  controller: _firstNameController,
                  focusNode: _firstNameFocusNode,
                  maxLines: 1,
                  prefixIcon: Icon(
                    Icons.person_outline,
                    color: theme.onSurfaceVariant,
                    size: 26,
                  ),
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_lastNameFocusNode);
                  },
                  maxLength: 100,
                  validator: (value) => Validator.validateEmpty(value, context),
                ),
                SizedBox(height: 20.h),
                def_TextFromField(
                  textColor: theme.onSurface,
                  labelText: AppLocalizations.of(context)!.last_name,
                  hintStyle: Styles.textStyle12.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  labelStyle: Styles.textStyle14.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  key: const Key('lastName_field'),
                  cursorColor: theme.primary,
                  autValidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.name,
                  controller: _lastNameController,
                  focusNode: _lastNameFocusNode,
                  maxLines: 1,
                  prefixIcon: Icon(
                    Icons.person_outline,
                    color: theme.onSurfaceVariant,
                    size: 26,
                  ),
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_emailFocusNode);
                  },
                  maxLength: 100,
                  validator: (value) => Validator.validateEmpty(value, context),
                ),
                SizedBox(height: 20.h),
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
                    FocusScope.of(context).requestFocus(_cardIdFocusNode);
                  },
                  maxLength: 100,
                  validator: (value) => Validator.validateEmail(value, context),
                ),
                SizedBox(height: 20.h),
                def_TextFromField(
                  textColor: theme.onSurface,
                  labelText: AppLocalizations.of(context)!.card_id,
                  hintStyle: Styles.textStyle12.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  labelStyle: Styles.textStyle14.copyWith(
                    color: theme.onSurfaceVariant,
                  ),
                  key: const Key('cardId_field'),
                  cursorColor: theme.primary,
                  autValidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.number,
                  controller: _cardIdController,
                  focusNode: _cardIdFocusNode,
                  maxLines: 1,
                  prefixIcon: Icon(
                    Icons.credit_card_outlined,
                    color: theme.onSurfaceVariant,
                    size: 26,
                  ),
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_passwordFocusNode);
                  },
                  maxLength: 11,
                  validator: (value) =>
                      Validator.validateNationalNumber(value, context),
                ),
                SizedBox(height: 20.h),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return RowDetailsWidget(
                      AppLocalizations.of(context)!.birthday,
                      GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                            initialDate: state.selectedDate ?? DateTime.now(),
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.dark(),
                                child: child ?? const SizedBox.shrink(),
                              );
                            },
                          );
                          if (picked != null) {
                            context.read<AuthBloc>().add(SelectDate(picked));
                          }
                        },
                        child: Row(
                          children: [
                            Text(
                              state.selectedDateString == ""
                                  ? "dd/MM/yyyy"
                                  : state.selectedDateString!,
                              style: Styles.textStyle14.copyWith(
                                color: theme.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Icon(
                              Icons.calendar_month_rounded,
                              size: 30,
                              color: theme.primary,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return def_TextFromField(
                      textColor: theme.onSurface,
                      labelText: AppLocalizations.of(context)!.password,
                      labelStyle: Styles.textStyle14.copyWith(
                        color: theme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                      key: const Key('new_password_field'),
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
                        icon: !state.isPasswordVis!
                            ? Icon(
                                Icons.visibility_outlined,
                                color: theme.onSurfaceVariant,
                                size: 26,
                              )
                            : Icon(
                                Icons.visibility_off_outlined,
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
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return CustomElevatedButton(
                      text: state.isLoadingRegister!
                          ? AppLocalizations.of(context)!.creating_account
                          : AppLocalizations.of(context)!.register,
                      rightIcon: state.isLoadingRegister!
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: spinKitApp(Colors.white),
                            )
                          : const SizedBox(),
                      isDisabled: state.isLoadingRegister!,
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
                            Register(
                              _firstNameController.text.trim(),
                              _lastNameController.text.trim(),
                              _emailController.text.trim(),
                              _cardIdController.text.trim(),
                              state.selectedDateString!,
                              _passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
                RowWidget(
                  text: AppLocalizations.of(context)!.already_a_user,
                  textButton: AppLocalizations.of(context)!.login,
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    GoRouter.of(context).pop();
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
