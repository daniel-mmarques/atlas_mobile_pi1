import 'dart:async';

import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout_template.dart';
import 'package:atlas_mobile_pi1/services/templates_service.dart';
import 'package:atlas_mobile_pi1/services/workout_service.dart';

class CalendarBundle {
  const CalendarBundle({
    required this.workouts,
    required this.templates,
  });

  final List<Workout> workouts;
  final List<WorkoutTemplate> templates;
}

/// Combina workouts + templates num único snapshot (evita StreamBuilders aninhados).
Stream<CalendarBundle> watchCalendarBundle({
  required String userId,
  required WorkoutService workoutService,
  required TemplatesService templatesService,
}) {
  late StreamController<CalendarBundle> controller;
  StreamSubscription<List<Workout>>? workoutsSub;
  StreamSubscription<List<WorkoutTemplate>>? templatesSub;
  var workouts = const <Workout>[];
  var templates = const <WorkoutTemplate>[];
  var gotWorkouts = false;
  var gotTemplates = false;

  void emit() {
    if (!gotWorkouts || !gotTemplates) return;
    if (!controller.isClosed) {
      controller.add(CalendarBundle(workouts: workouts, templates: templates));
    }
  }

  controller = StreamController<CalendarBundle>.broadcast(
    onListen: () {
      workoutsSub = workoutService.watchUserWorkoutsMetrics(userId).listen(
        (data) {
          workouts = data;
          gotWorkouts = true;
          emit();
        },
        onError: controller.addError,
      );
      templatesSub = templatesService.watchUserTemplates(userId).listen(
        (data) {
          templates = data;
          gotTemplates = true;
          emit();
        },
        onError: controller.addError,
      );
    },
    onCancel: () {
      workoutsSub?.cancel();
      templatesSub?.cancel();
      workoutsSub = null;
      templatesSub = null;
    },
  );

  return controller.stream;
}
