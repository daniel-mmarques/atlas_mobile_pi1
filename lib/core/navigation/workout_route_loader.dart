import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/features/workouts/data/workouts_repository.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Loads a [Workout] by id when go_router `extra` is missing (deep link / rematch).
class WorkoutRouteLoader extends StatefulWidget {
  const WorkoutRouteLoader({
    super.key,
    required this.workoutId,
    required this.builder,
  });

  final String workoutId;
  final Widget Function(Workout workout) builder;

  @override
  State<WorkoutRouteLoader> createState() => _WorkoutRouteLoaderState();
}

class _WorkoutRouteLoaderState extends State<WorkoutRouteLoader> {
  late final Future<Workout?> _future;

  @override
  void initState() {
    super.initState();
    _future = context
        .read<WorkoutsRepository>()
        .getWorkout(widget.workoutId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Workout?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final workout = snapshot.data;
        if (workout == null) {
          return Scaffold(
            body: Center(child: Text(context.l10n.workoutsNotFound)),
          );
        }
        return widget.builder(workout);
      },
    );
  }
}
