import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_book_explorer/core/components/custom_button.dart';
import 'package:simple_book_explorer/core/helper/assets/assets.gen.dart';
import 'package:simple_book_explorer/core/theme/app_colors.dart';
import 'package:simple_book_explorer/core/theme/app_text_styles.dart';

import '../../bloc/book/book_bloc.dart';
import '../utils/fetch_type.dart';

class HomeNoInternet extends StatelessWidget {
  const HomeNoInternet({super.key, this.type = FetchType.normal});

  final FetchType type;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.svg.svgNoInternet.svg(
              width: 120,
              height: 120,
              colorFilter: const ColorFilter.mode(
                AppColors.greyColor,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'No Internet Connection',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.greyColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (type == FetchType.normal) ...[
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  onPressed: () {
                    context.read<BookBloc>().fetchBooks();
                  },
                  title: 'Retry',
                  buttonType: ButtonType.secondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
