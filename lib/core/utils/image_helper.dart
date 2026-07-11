// lib/core/utils/image_helper.dart
//
// PURPOSE
// -------
// Small convenience layer over ApiConstants' URL builders so widgets
// don't need to think about TMDB image sizing at every call site, and so
// there's one place to change the "no image available" fallback asset.

import 'package:cinetrack/core/constants/api_constants.dart';

class ImageHelper {
  ImageHelper._();

  // Swap these for real bundled assets under assets/images/ once added.
  static const String noPosterAsset = 'assets/images/no_poster.png';
  static const String noBackdropAsset = 'assets/images/no_backdrop.png';
  static const String noAvatarAsset = 'assets/images/no_avatar.png';

  static String poster(String? path, {bool highRes = false}) {
    return ApiConstants.posterUrl(
      path,
      size: highRes
          ? ApiConstants.posterSizeLarge
          : ApiConstants.posterSizeMedium,
    );
  }

  static String backdrop(String? path) => ApiConstants.backdropUrl(path);

  static String profile(String? path) => ApiConstants.profileUrl(path);

  static bool hasImage(String? path) => path != null && path.isNotEmpty;
}
