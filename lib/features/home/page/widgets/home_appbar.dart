import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_book_explorer/core/theme/app_text_styles.dart';

import '../../bloc/book/book_bloc.dart';
import '../utils/fetch_type.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.type});

  final FetchType type;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        type == FetchType.normal ? 'Simple Book Explorer' : 'Book Detail',
        style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
      ),
      leading: type == FetchType.detail
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                context.read<BookBloc>().fetchBooks();
                Navigator.of(context).pop();
              },
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
