import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/edit_generate_meditation_body.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/generate_breathign_body.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/start_daily_routine_body.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/tasks_daily_routine_body.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/view_models/meditation/meditation_viewmodel.dart';

class DailyRoutineBottomSheet extends HookConsumerWidget {
  const DailyRoutineBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final lastRecord = ref.watch(meditationViewModelProvider).value?.meditationRecord;

    var currentPageIndex = useState<int>(0);
    final currentField = useState<BreathingEditField?>(null);
    var settings = useState<BreathingSettings>(BreathingSettings());

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).pop(),
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.6,
        maxChildSize: 1,
        builder: (context, scrollController) {
          return GestureDetector(
            onTap: (){},
            child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
                ),
                child: Column(
                  children: [
                    if (currentPageIndex.value == 0) StartDailyRoutineBody(
                      changePage: () => currentPageIndex.value = 1,
                    ),
                    if (currentPageIndex.value == 1) TasksDailyRoutineBody(
                        lastMeditation: lastRecord
                    )
                  ],
                )
            ),
          );
        },
      ),
    );
  }
}
