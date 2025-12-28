import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/theme/styles.dart';
import '../../l10n/app_localizations.dart';
import '../utils/gen/assets.gen.dart';
import 'custom_image_view.dart';

class NoResultsFound extends StatelessWidget {
  const NoResultsFound({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            CustomImageView(
              imagePath: Assets.images.icons.noResultsFound.path,
              height: 130.h,
              width: 200.h,
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                AppLocalizations.of(context)!.no_results_found,
                style: Styles.textStyle18.copyWith(color: theme.onSurface),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                AppLocalizations.of(context)!.no_results_found_subtitle,
                style: Styles.textStyle12.copyWith(color: theme.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
