import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../../core/constants/assets.dart';
import '../../core/theme/app_colors.dart';

/// Cached network image with a soft placeholder and a graceful 🌹 fallback.
/// Used for every profile / avatar across the app.
///
/// Platform note: the randomuser.me portrait CDN does **not** send CORS headers,
/// so on Flutter web (CanvasKit) the images cannot be painted directly and would
/// fall back to the placeholder. On web only, we route the URL through the
/// CORS-enabling `wsrv.nl` image proxy so it renders normally (with correct
/// clipping / rotation under the swipe card). On mobile we use the direct API
/// URL with `cached_network_image` (disk-cached, no CORS restriction).
class AppNetworkImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  /// wsrv.nl serves the same image with `Access-Control-Allow-Origin: *`.
  static String _webSafe(String raw) {
    final noScheme = raw.replaceFirst(RegExp(r'^https?://'), '');
    return 'https://wsrv.nl/?url=${Uri.encodeComponent(noScheme)}';
  }

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _fallback();

    if (kIsWeb) {
      return Image.network(
        _webSafe(url),
        width: width,
        height: height,
        fit: fit,
        // If the proxy ever fails, still try to render via an HTML <img> element.
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _placeholder(),
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }

    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 250),
      placeholder: (_, __) => _placeholder(),
      errorWidget: (_, __, ___) => _fallback(),
    );
  }

  Widget _placeholder() => Container(
        width: width,
        height: height,
        color: const Color(0xFFEDE4DB),
      );

  /// When a network portrait can't be loaded, show a real local portrait
  /// (stable per URL) instead of an emoji; the rose is the last resort.
  Widget _fallback() => Image.asset(
        Assets.fallbackPortrait(url),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _rose(),
      );

  Widget _rose() => Container(
        width: width,
        height: height,
        color: AppColors.primarySoft,
        alignment: Alignment.center,
        child: const Text('🌹', style: TextStyle(fontSize: 28)),
      );
}
