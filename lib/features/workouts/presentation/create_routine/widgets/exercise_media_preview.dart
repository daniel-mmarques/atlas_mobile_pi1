import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/widgets/exercise_video_player.dart'
    deferred as video;
import 'package:flutter/material.dart';

class ExerciseMediaPreview extends StatelessWidget {
  const ExerciseMediaPreview({
    super.key,
    required this.videoUrl,
    required this.imageUrl,
    this.loading = false,
  });

  final String videoUrl;
  final String imageUrl;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (videoUrl.isNotEmpty) {
      return _DeferredExerciseVideo(url: videoUrl);
    }
    if (imageUrl.isNotEmpty) {
      final width = MediaQuery.sizeOf(context).width;
      final dpr = MediaQuery.devicePixelRatioOf(context);
      return ClipRRect(
        borderRadius: AppRadii.button,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            cacheWidth: (width * dpr).round(),
            cacheHeight: ((width * 9 / 16) * dpr).round(),
            filterQuality: FilterQuality.low,
            errorBuilder: (_, _, _) => _Placeholder(loading: loading),
          ),
        ),
      );
    }
    return _Placeholder(loading: loading);
  }
}

class _DeferredExerciseVideo extends StatefulWidget {
  const _DeferredExerciseVideo({required this.url});

  final String url;

  @override
  State<_DeferredExerciseVideo> createState() => _DeferredExerciseVideoState();
}

class _DeferredExerciseVideoState extends State<_DeferredExerciseVideo> {
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    video.loadLibrary().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const _Placeholder(loading: true);
    return video.ExerciseVideoPlayer(url: widget.url);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.component(context),
        borderRadius: AppRadii.button,
      ),
      child: loading
          ? const CircularProgressIndicator()
          : const Icon(Icons.fitness_center, size: 40),
    );
  }
}
