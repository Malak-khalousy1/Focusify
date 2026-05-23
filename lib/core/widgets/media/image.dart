// ignore_for_file: unused_element_parameter

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

enum ImageType { network, cached }

class AppImage extends StatelessWidget {
  final String path;
  final ImageType type;
  final Widget? loading;
  final Widget? errorWidget;
  final BoxFit? fit;

  const AppImage({
    super.key,
    required this.path,
    this.type = ImageType.cached,
    this.loading,
    this.errorWidget,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case ImageType.network:
        return Image.network(
          path,
          fit: fit,
          errorBuilder: (context, error, stackTrace) =>
              errorWidget ?? _ImageError(),
          loadingBuilder: (context, child, loadingProgress) =>
              loadingProgress != null ? child : loading ?? _ImageLoading(),
        );
      case ImageType.cached:
        return CachedNetworkImage(
          imageUrl: path,
          fit: fit,
          errorWidget: (context, url, error) => errorWidget ?? _ImageError(),
          placeholder: (context, url) => loading ?? _ImageLoading(),
        );
    }
  }
}

class _ImageLoading extends StatelessWidget {
  const _ImageLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}

class _ImageError extends StatelessWidget {
  const _ImageError({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Icon(Icons.error_outline));
  }
}
