import 'package:complaints_app/core/widgets/spinkit.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';


class CustomLoading extends StatelessWidget {
  const CustomLoading({
    super.key,
    required this.loadingState,
    required this.widget,
  });

  final bool loadingState;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return ConditionalBuilder(
      condition: loadingState,
      builder: (context) => spinKitApp(AppColor.primaryLight),
      fallback: (context) => widget,
    );
  }
}
