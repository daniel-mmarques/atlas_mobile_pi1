import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/navigation/app_routes.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout.dart';
import 'package:atlas_mobile_pi1/ui/components/slide_to_start_action.dart';
import 'package:atlas_mobile_pi1/ui/widgets/exercise_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WorkoutDetailsPage extends StatelessWidget {
  const WorkoutDetailsPage({super.key, required this.workout});

  final Workout workout;

  @override
  Widget build(BuildContext context) {
    final canStart = workout.finishedAt == null;
    final l10n = context.l10n;
    final exercises = workout.exercises;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(workout.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_outlined),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          if (exercises.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(l10n.workoutsNoExercises),
            )
          else
            ListView.builder(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.sm,
                AppSpacing.sm + 10,
                AppSpacing.sm,
                canStart ? 110 : AppSpacing.lg,
              ),
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: ExerciseCard(
                    index: index,
                    exercise: exercises[index],
                    isEditable: false,
                  ),
                );
              },
            ),
          if (canStart)
            Positioned(
              left: 18,
              right: 18,
              bottom: 0,
              child: SafeArea(
                child: SlideToStartAction(
                  text: l10n.workoutsGetStarted,
                  borderRadius: 50,
                  textStyle: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  sliderButtonIcon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  onSubmit: () => context.push(
                    AppRoutes.workoutTransition(workout.id),
                    extra: workout,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
