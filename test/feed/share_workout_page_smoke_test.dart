import 'package:atlas_mobile_pi1/core/theme/app_theme.dart';
import 'package:atlas_mobile_pi1/core/theme/app_theme_id.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/pages/share_workout_page.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/exercise.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout_set.dart';
import 'package:atlas_mobile_pi1/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ShareWorkoutPage renderiza layout Salvar treino', (tester) async {
    final workout = Workout(
      id: 'w1',
      name: 'Upper',
      volume: 400,
      startedAt: DateTime(2026, 11, 11, 12, 0),
      finishedAt: DateTime(2026, 11, 11, 12, 40),
      exercises: [
        Exercise(
          id: 'e1',
          name: 'Bench',
          sets: [
            WorkoutSet(reps: 10, weight: 60),
            WorkoutSet(reps: 8, weight: 70),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppThemes.of(AppThemeId.dark),
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ShareWorkoutPage(workout: workout),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Postar treino'), findsOneWidget);
    expect(find.text('Postar'), findsOneWidget);
    expect(find.text('Upper'), findsOneWidget);
    expect(find.text('Como foi o treino?'), findsOneWidget);
    expect(find.text('Adicionar foto'), findsOneWidget);
    expect(find.text('Descartar treino'), findsOneWidget);
    expect(find.text('Visibilidade'), findsOneWidget);
    expect(find.text('Data'), findsOneWidget);
    expect(find.textContaining('400'), findsOneWidget);
  });
}
