import 'package:flutter/material.dart';
import 'package:simple_book_explorer/core/theme/app_text_styles.dart';

class HomeLoading extends StatelessWidget {
  const HomeLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Searching for books...', style: AppTextStyles.body),
        ],
      ),
    );
  }
}
