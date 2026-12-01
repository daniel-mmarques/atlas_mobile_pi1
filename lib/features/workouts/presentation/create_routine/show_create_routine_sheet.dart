import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/workouts/data/templates_repository.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/create_routine_controller.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/steps/edit_name_step.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/steps/preset_name_step.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/steps/routine_builder_step.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/steps/schedule_step.dart';
import 'package:atlas_mobile_pi1/features/workouts/presentation/create_routine/widgets/create_routine_chrome.dart';
import 'package:atlas_mobile_pi1/ui/components/atlas_sheet.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> showCreateRoutineSheet(BuildContext context) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.routineSignInRequired)),
    );
    return Future.value();
  }

  final templatesRepo = context.read<TemplatesRepository>();

  return _openRoutinePage(
    context,
    CreateRoutineController(
      templatesRepository: templatesRepo,
      userId: userId,
    ),
  );
}

/// Abre a tela de detalhamento de uma rotina já salva (com Start no topo).
Future<void> showRoutineDetailSheet(
  BuildContext context,
  WorkoutTemplate template,
) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.routineSignInRequired)),
    );
    return Future.value();
  }

  final templatesRepo = context.read<TemplatesRepository>();

  return _openRoutinePage(
    context,
    CreateRoutineController(
      templatesRepository: templatesRepo,
      userId: userId,
      existing: template,
    ),
  );
}

Future<void> _openRoutinePage(
  BuildContext context,
  CreateRoutineController controller,
) {
  return Navigator.of(context, rootNavigator: true).push<void>(
    MaterialPageRoute(
      builder: (_) => ChangeNotifierProvider<CreateRoutineController>.value(
        value: controller,
        child: const Scaffold(
          body: SafeArea(child: CreateRoutineSheet()),
        ),
      ),
    ),
  ).whenComplete(controller.dispose);
}

class CreateRoutineSheet extends StatelessWidget {
  const CreateRoutineSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final step = context.select<CreateRoutineController, CreateRoutineStep>(
      (c) => c.step,
    );
    final progress =
        context.select<CreateRoutineController, double>((c) => c.progress);
    final controller = context.read<CreateRoutineController>();

    return Column(
      children: [
        if (step != CreateRoutineStep.builder)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sheetPaddingH,
            ),
            child: CreateRoutineHeader(
              progress: progress,
              onNav: step == CreateRoutineStep.preset
                  ? () => Navigator.of(context).maybePop()
                  : controller.goBack,
            ),
          ),
        Expanded(
          child: AtlasSheetContentTransition(
            child: KeyedSubtree(
              key: ValueKey(step),
              child: switch (step) {
                CreateRoutineStep.preset => const PresetNameStep(),
                CreateRoutineStep.name => const EditNameStep(),
                CreateRoutineStep.schedule => const ScheduleStep(),
                CreateRoutineStep.builder => RoutineBuilderStep(
                    onClosed: () => Navigator.of(context).pop(),
                  ),
              },
            ),
          ),
        ),
      ],
    );
  }
}
