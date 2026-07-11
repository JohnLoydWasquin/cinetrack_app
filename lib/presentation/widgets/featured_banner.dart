// lib/presentation/widgets/featured_banner.dart
//
// PURPOSE
// -------
// The large swipeable backdrop carousel at the top of Home, spotlighting
// the top 5 trending movies. Purely presentational — Home passes in the
// already-loaded trending list; this widget doesn't fetch anything itself.

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/core/utils/image_helper.dart';
import 'package:cinetrack/core/widgets/rating_badge.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';

class FeaturedBanner extends StatefulWidget {
  final List<MovieEntity> movies;

  const FeaturedBanner({super.key, required this.movies});

  @override
  State<FeaturedBanner> createState() => _FeaturedBannerState();
}

class _FeaturedBannerState extends State<FeaturedBanner> {
  final PageController _controller = PageController(viewportFraction: 0.9);
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final featured = widget.movies.take(5).toList();
    if (featured.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _controller,
            itemCount: featured.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              final movie = featured[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.movieDetails,
                    arguments: movie.id,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (ImageHelper.hasImage(movie.backdropPath))
                          CachedNetworkImage(
                            imageUrl: ImageHelper.backdrop(movie.backdropPath),
                            fit: BoxFit.cover,
                          )
                        else
                          Container(color: AppTheme.primaryColor),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.75),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                movie.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              RatingBadge(rating: movie.voteAverage),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(featured.length, (index) {
            final isActive = index == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive
                    ? AppTheme.primaryColor
                    : AppTheme.primaryColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
