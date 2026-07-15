// lib/presentation/widgets/trailer_player_dialog.dart
//
// PURPOSE
// -------
// Modal "Play Trailer" popup (matches TMDB's own trailer modal UX):
// dark backdrop, embedded YouTube iframe player, close button top-right.
// Uses youtube_player_iframe specifically because it works on Flutter
// Web — youtube_player_flutter does not.

import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class TrailerPlayerDialog extends StatefulWidget {
  final String youtubeKey;
  final String movieTitle;

  const TrailerPlayerDialog({
    super.key,
    required this.youtubeKey,
    required this.movieTitle,
  });

  static Future<void> show(
    BuildContext context, {
    required String youtubeKey,
    required String movieTitle,
  }) {
    return showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => TrailerPlayerDialog(
        youtubeKey: youtubeKey,
        movieTitle: movieTitle,
      ),
    );
  }

  @override
  State<TrailerPlayerDialog> createState() => _TrailerPlayerDialogState();
}

class _TrailerPlayerDialogState extends State<TrailerPlayerDialog> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.youtubeKey,
      autoPlay: true,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        strictRelatedVideos: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.movieTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: YoutubePlayer(controller: _controller),
            ),
          ],
        ),
      ),
    );
  }
}
