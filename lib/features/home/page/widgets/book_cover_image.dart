import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:simple_book_explorer/core/helper/assets/assets.gen.dart';
import 'package:simple_book_explorer/core/theme/app_colors.dart';

class BookCoverImage extends StatelessWidget {
  final String? imageUrl;
  final double width;
  final double height;

  const BookCoverImage({
    super.key,
    this.imageUrl,
    this.width = 56,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: width,
        height: height,
        child: imageUrl == null || imageUrl!.isEmpty
            ? _svgPlaceholder()
            : CachedNetworkImage(
                imageUrl: imageUrl!,
                fit: BoxFit.cover,
                placeholder: (_, _) => _svgPlaceholder(),
                errorWidget: (_, _, _) => _svgPlaceholder(),
              ),
      ),
    );
  }

  Widget _svgPlaceholder() {
    return Container(
      color: AppColors.lightGreyColor,
      alignment: Alignment.center,
      child: SvgPicture.asset(
        Assets.svg.svgBook.path,
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(
          AppColors.greyColor,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
