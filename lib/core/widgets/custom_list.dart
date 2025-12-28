import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../config/constants.dart';
import 'custom_loading.dart';
import 'no_results_found.dart';


class CustomList extends StatelessWidget {
  const CustomList({
    super.key,
    required this.list,
    required this.widget,
    this.scrollController,
    this.paginationLoadingState,
    this.outerLoadingState,
  });

  final List list;
  final Widget widget;
  final ScrollController? scrollController;
  final bool? paginationLoadingState;
  final bool? outerLoadingState;

  @override
  Widget build(BuildContext context) {
    return ConditionalBuilder(
      condition: outerLoadingState!,
      builder:
          (context) => Skeletonizer(
            enabled: outerLoadingState!,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom:
                    Constants.bottomNavigationBarHeight +
                    16,
              ),
              child: widget,
            ),
          ),
      fallback:
          (context) => ConditionalBuilder(
            condition: scrollController != null,
            builder:
                (context) => ConditionalBuilder(
                  condition: list.isNotEmpty,
                  builder:
                      (context) => SingleChildScrollView(
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(
                          bottom:
                              Constants.bottomNavigationBarHeight +
                              16,
                        ),
                        child: Column(
                          children: [
                            widget,
                            CustomLoading(
                              loadingState: paginationLoadingState!,
                              widget: const SizedBox(),
                            ),
                          ],
                        ),
                      ),
                  fallback: (context) => NoResultsFound(),
                ),
            fallback:
                (context) => ConditionalBuilder(
                  condition: list.isNotEmpty,
                  builder:
                      (context) => SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(
                          bottom:
                              Constants.bottomNavigationBarHeight +
                              16,
                        ),
                        child: widget,
                      ),
                  fallback: (context) => NoResultsFound(),
                ),
          ),
    );
  }
}
