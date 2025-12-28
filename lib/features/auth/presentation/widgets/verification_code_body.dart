// import 'package:complaints_app/features/auth/presentation/widgets/row_widget.dart';
// import 'package:complaints_app/features/auth/presentation/widgets/title_auth_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../config/theme/colors.dart';
// import '../../../../config/theme/styles.dart';
// import '../../../../core/widgets/custom_elevated_button.dart';
// import '../../../../core/widgets/spinkit.dart';
// import '../../../../l10n/app_localizations.dart';
// import 'auth_widgets.dart';
//
// class VerificationCodeBody extends StatelessWidget {
//   const VerificationCodeBody(this.gsm,
//       this._pinCodeController,
//       this._formKey,
//       this._pinCodeFocusNode, {
//         super.key,
//       });
//
//   final String gsm;
//
//   final TextEditingController _pinCodeController;
//
//   final FocusNode _pinCodeFocusNode;
//
//   final GlobalKey<FormState> _formKey;
//
//   @override
//   Widget build(BuildContext context) {
//     var theme = Theme.of(context).colorScheme;
//     return BlocListener<AuthBloc, AuthState>(
//       listener: (context, state) {
//       },
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TitleAuthWidget(AppLocalizations.of(context)!.verify_account),
//                 CustomPinPut(_pinCodeController, _pinCodeFocusNode),
//                 SizedBox(height: 20.h),
//                 BlocBuilder<AuthBloc, AuthState>(
//                   builder: (context, state) {
//                     return CustomElevatedButton(
//                       text:
//                                   state.isVerifyAccountLoading!
//                               ? AppLocalizations.of(context)!.verifying
//                               : AppLocalizations.of(
//                                 context,
//                               )!.verify_account_action,
//                       rightIcon:
//                                   state.isVerifyAccountLoading!
//                               ? Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                 ),
//                                 child: spinKitApp(Colors.white),
//                               )
//                               : const SizedBox(),
//                       isDisabled:
//                           state.isVerifyAccountLoading!,
//                       height: 40.h,
//                       buttonTextStyle: Styles.textStyle16.copyWith(
//                         color: theme.onPrimary,
//                         fontWeight: FontWeight.w400,
//                       ),
//                       margin: EdgeInsets.symmetric(vertical: 10.h),
//                       buttonStyle: ElevatedButton.styleFrom(
//                         disabledBackgroundColor: AppColor.primaryLight,
//                         backgroundColor: theme.primary,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         shadowColor: Colors.white,
//                       ),
//                       onPressed: () {
//                         FocusManager.instance.primaryFocus?.unfocus();
//                         if (_formKey.currentState!.validate()) {
//                         }
//                       },
//                     );
//                   },
//                 ),
//                 BlocBuilder<AuthBloc, AuthState>(
//                   builder: (context, state) {
//                     return !state.isRequestResendVerificationCodeLoading!
//                         ? RowWidget(
//                           text:
//                               AppLocalizations.of(
//                                 context,
//                               )!.did_not_receive_code,
//                           textButton: AppLocalizations.of(context)!.resend_code,
//                           onTap: () {
//                             FocusManager.instance.primaryFocus?.unfocus();
//                             if (_pinCodeController.text.length == 4) {
//                             }
//                           },
//                         )
//                         : spinKitApp(AppColor.primaryLight);
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
