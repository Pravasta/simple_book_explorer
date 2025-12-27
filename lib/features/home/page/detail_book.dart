import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_book_explorer/core/theme/app_colors.dart';
import 'package:simple_book_explorer/features/home/bloc/book/book_bloc.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_appbar.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_error.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_loading.dart';
import 'package:simple_book_explorer/features/home/page/widgets/home_no_internet.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../data/model/book_detail_model.dart';
import 'utils/book_utils.dart';
import 'utils/fetch_type.dart';
import 'widgets/book_cover_image.dart';
import 'widgets/detail_chip_section.dart';

class BookDetailPage extends StatefulWidget {
  const BookDetailPage({super.key, required this.bookKey});

  final String bookKey;

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<BookBloc>().fetchBookDetail(widget.bookKey);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(type: FetchType.detail),
      body: BlocBuilder<BookBloc, BookState>(
        builder: (context, state) {
          if (state is BookLoading) {
            return HomeLoading();
          }

          if (state is BookError) {
            return HomeError(message: state.message, type: FetchType.detail);
          }

          if (state is BookNoInternet) {
            return HomeNoInternet(type: FetchType.detail);
          }

          if (state is BookDetailLoaded) {
            final detail = state.bookDetail;
            return _BookDetailContent(detail: detail);
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}

class _BookDetailContent extends StatelessWidget {
  final BookDetail detail;

  const _BookDetailContent({required this.detail});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              // Book Cover Image
              BookCoverImage(
                imageUrl: BookUtils.getCoverUrl(
                  detail.coverIds?.isNotEmpty == true
                      ? detail.coverIds!.first
                      : null,
                ),
                width: 100,
                height: 150,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(
                      detail.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.title.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Author : ${detail.authors?.map((a) => a.name ?? 'Unknown').join(', ') ?? 'Unknown Author'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body.copyWith(),
                    ),
                    Text(
                      'First Published: ${detail.firstPublishDate ?? 'N/A'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body.copyWith(),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            'Description:\n${detail.description ?? 'No Description Available.'}',
            style: AppTextStyles.body.copyWith(),
          ),

          const SizedBox(height: 24),

          DetailChipSection(
            title: 'Subjects',
            items: detail.subjects ?? [],
            icon: Icons.bookmark_outline,
            color: AppColors.blackColor,
          ),

          const SizedBox(height: 16),

          DetailChipSection(
            title: 'Places',
            items: detail.subjectsPlaces ?? [],
            icon: Icons.place_outlined,
            color: AppColors.blackColor,
          ),
        ],
      ),
    );
  }
}
