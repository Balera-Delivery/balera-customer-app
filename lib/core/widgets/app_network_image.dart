import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Network image used for dish and restaurant photos.
///
/// Compared with `Image.network` it:
/// - saves photos on the phone (disk cache), so they appear instantly next time and
///   don't use mobile data again;
/// - supports base64 Data URIs uploaded from the Admin Dashboard;
/// - decodes images at roughly the size they are shown ([decodeWidth] in logical pixels,
///   multiplied by the screen density) instead of full resolution, which saves memory
///   and keeps scrolling smooth.
///
/// Drop-in replacement: same [fit]/[width]/[height]/[errorBuilder] behaviour.
class AppNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit? fit;
  final double? width;
  final double? height;

  /// Approximate display width in logical pixels, used to decode a smaller image.
  final double decodeWidth;

  /// Shown when the image fails to load (defaults to a neutral image icon).
  final WidgetBuilder? errorBuilder;

  const AppNetworkImage(
    this.url, {
    super.key,
    this.fit,
    this.width,
    this.height,
    this.decodeWidth = 220,
    this.errorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final trimmed = url.trim();

    // 1. Support base64 data URIs uploaded directly from the Admin Dashboard
    if (trimmed.startsWith('data:image')) {
      try {
        final commaIdx = trimmed.indexOf(',');
        final base64Str = commaIdx != -1 ? trimmed.substring(commaIdx + 1) : trimmed;
        final bytes = base64Decode(base64Str.trim());
        return Image.memory(
          bytes,
          fit: fit,
          width: width,
          height: height,
          errorBuilder: (context, _, __) =>
              errorBuilder?.call(context) ??
              const Center(child: Icon(Icons.image_outlined, size: 32, color: Color(0xFF93B4F5))),
        );
      } catch (_) {
        return errorBuilder?.call(context) ??
            const Center(child: Icon(Icons.image_outlined, size: 32, color: Color(0xFF93B4F5)));
      }
    }

    // 2. Relative paths (e.g. /balera_partner_cover.svg) cannot be fetched over HTTP
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      return errorBuilder?.call(context) ??
          const Center(child: Icon(Icons.image_outlined, size: 32, color: Color(0xFF93B4F5)));
    }

    // 3. Remote HTTP/HTTPS images with disk caching
    final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 2.0;
    final cacheWidth = (decodeWidth * dpr).round();

    return CachedNetworkImage(
      imageUrl: trimmed,
      fit: fit,
      width: width,
      height: height,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 150),
      placeholder: (context, _) => const SizedBox.expand(),
      errorWidget: (context, _, __) =>
          errorBuilder?.call(context) ??
          const Center(child: Icon(Icons.image_outlined, size: 32, color: Color(0xFF93B4F5))),
    );
  }
}
