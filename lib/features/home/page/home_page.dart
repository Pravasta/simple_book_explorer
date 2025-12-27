import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_book_explorer/core/routes/app_transition.dart';
import 'package:simple_book_explorer/features/home/bloc/book/book_bloc.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_appbar.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_empty.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_error.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_loading.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_no_internet.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/model/book_item_model.dart';
import 'detail_book.dart';
import 'utils/book_utils.dart';
import 'utils/fetch_type.dart';
import 'widgets/book_cover_image.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(type: FetchType.normal),
      body: RefreshIndicator.adaptive(
        onRefresh: () async {
          context.read<BookBloc>().fetchBooks();
        },
        child: BlocBuilder<BookBloc, BookState>(
          builder: (context, state) {
            if (state is BookLoading) {
              return HomeLoading();
            }

            if (state is BookNoInternet) {
              return HomeNoInternet();
            }

            if (state is BookError) {
              return HomeError(message: state.message);
            }

            if (state is BookLoaded) {
              final books = state.books;

              if (books.isEmpty) {
                return HomeEmpty();
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: 12,
                  children: books
                      .map((book) => _BookItemTile(book: book))
                      .toList(),
                ),
              );
            }

            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _BookItemTile extends StatelessWidget {
  final BookItem book;

  const _BookItemTile({required this.book});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        AppTransition.pushTransition(
          context,
          BookDetailPage(bookKey: book.key),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.lightToscaColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            BookCoverImage(imageUrl: BookUtils.getCoverUrl(book.coverId ?? 0)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Author: ${BookUtils.getAuthor(book.authors)}',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
