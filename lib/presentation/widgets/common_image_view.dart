import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class CustomCachedImage extends StatelessWidget {
  final String? imageUrl;
  final double? height;
  final double? width;
  final File? file;
  final double cornerRadius;
  final BoxShadow? boxShadow;
  final Color? backgroundColor;
  final BoxFit fit;
  final Widget? placeholderWidget;
  final Widget? errorWidget;
  final bool isCircle;

  const CustomCachedImage({
    super.key,
    this.imageUrl,
    this.height = 100,
    this.width = 100,
    this.cornerRadius = 8.0,
    this.boxShadow,
    this.backgroundColor = Colors.grey,
    this.fit = BoxFit.cover,
    this.placeholderWidget,
    this.errorWidget,
    this.isCircle = false,
    this.file,
  });

  Widget _defaultShimmerPlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: const Duration(milliseconds: 1500),
      child: Container(color: Colors.grey[300]),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final double finalSize = isCircle ? (width ?? height ?? 50.0) : 0;
    final double finalSize = isCircle
        ? (width != null && height != null
              ? (width! < height! ? width! : height!)
              : (width ?? height ?? 50.0))
        : 0;

    Widget image;
    if (file != null) {
      image = Image.file(file!, fit: fit);
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      image = CachedNetworkImage(
        imageUrl: imageUrl!,
        fit: fit,
        placeholder: (context, url) => placeholderWidget ?? _defaultShimmerPlaceholder(),
        errorWidget: (context, url, error) =>
            errorWidget ?? const Center(child: Icon(Icons.image, size: 40)),
      );
    } else {
      image = errorWidget ?? const Center(child: Icon(Icons.image, size: 40));
    }

    if (isCircle) {
      return Container(
        height: finalSize,
        width: finalSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
          boxShadow: boxShadow != null ? [boxShadow!] : [],
        ),
        clipBehavior: Clip.antiAlias,
        child: ClipOval(
          child: SizedBox(
            height: finalSize,
            width: finalSize,
            child: FittedBox(fit: fit, clipBehavior: Clip.none, child: image),
          ),
        ),
      );
    } else {
      return Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(cornerRadius),
          boxShadow: boxShadow != null ? [boxShadow!] : [],
        ),
        clipBehavior: Clip.antiAlias,
        child: image,
      );
    }
  }
}
