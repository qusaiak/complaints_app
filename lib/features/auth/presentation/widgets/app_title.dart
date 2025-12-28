import 'package:complaints_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/theme/styles.dart';

class AppTitle extends StatelessWidget {
  const AppTitle({super.key});


  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Center(
          child: Text(
            AppLocalizations.of(context)!.app_title,
            style: Styles.textStyle24.copyWith(color: theme.onSurface),
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
