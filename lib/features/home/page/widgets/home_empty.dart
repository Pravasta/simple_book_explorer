import 'package:flutter/material.dart';

import '../../../../core/helper/assets/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HomeEmpty extends StatelessWidget {
  const HomeEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.svg.svgTrash.svg(
            width: 120,
            height: 120,
            colorFilter: const ColorFilter.mode(
              AppColors.greyColor,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'No Books Found',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.greyColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
