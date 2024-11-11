import 'package:cached_network_image/cached_network_image.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:flutter/material.dart';
import '../shimmer/app_shimmer_effect.dart';

class AppCacheImage extends StatelessWidget {
  const AppCacheImage({
    super.key,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.width = 56,
    this.height = 56,
    this.fit = BoxFit.cover,
    this.onDoubleTap,
    this.errorWidget,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final double width;
  final double height;
  final VoidCallback? onDoubleTap;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap ?? () {},
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColor.grey,
        ),
        child: isNetworkImage
            ? CachedNetworkImage(
                height: height,
                fit: fit,
                color: overlayColor,
                imageUrl: image,
                filterQuality: FilterQuality.high,
                progressIndicatorBuilder: (context, url, progress) =>
                    AppShimerEffect(
                  width: width,
                  height: height,
                  radius: 1,
                ),
                errorListener: (value) => const Icon(Icons.error),
                errorWidget: (_, __, ___) => errorWidget ?? Image.asset(""),
                // const Icon(Icons.error),
              )
            : Image(
                fit: fit,
                image: const AssetImage(AppImages.placeholder),
                color: overlayColor,
                height: height,
              ),
      ),
    );
  }
}
