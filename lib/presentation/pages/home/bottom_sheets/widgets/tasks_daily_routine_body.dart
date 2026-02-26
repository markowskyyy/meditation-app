import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/daily_routine.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/providers/routine_providers.dart';

import 'package:meditation_app/presentation/ui_kit/essential/text_container.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/dotted_border_widget.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/relax_text_button_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';



class TasksDailyRoutineBody extends HookConsumerWidget {
  final GeneratedMeditationRecord? lastMeditation;
  const TasksDailyRoutineBody({
    super.key,
    required this.lastMeditation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final record = lastMeditation ?? GeneratedMeditationRecord.empty();
    final routineState = ref.watch(routineProvider);
    final localStorage = ref.read(localStorageProvider);

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Заголовок с кнопкой обновления
              SheetTitle(title: "ROUTINE"),
              const Gap(16),
              // Отображаем состояние
              Expanded(
                child: routineState.when(
                  data: (routine) {
                    if (routine == null) {
                      // Ещё не генерировали – показываем предложение сгенерировать
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Gap(16),
                            ElevatedButton(
                              onPressed: () {
                                localStorage.useGeneration();
                                ref.read(routineProvider.notifier).generateRoutine();
                              },
                              child: const Text('Create personal routine'),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView(
                      children: [
                        _buildSlot(routine.morning, record, context),
                        const Gap(24),
                        _buildSlot(routine.afternoon, record, context),
                        const Gap(24),
                        _buildSlot(routine.evening, record, context),
                        const Gap(36),
                        NextPageBottomButton(
                          text: "START",
                          func: () => Navigator.of(context).pop(),
                          enabled: true,
                        ),
                        const Gap(48),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, _) => Center(
                    child: Text('Ошибка: $error'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlot(RoutineSlot slot, GeneratedMeditationRecord record, BuildContext context) {
    return DottedBorderColumn(
      children: [
        TextContainer(text: slot.title),
        const Gap(12),
        if (slot.type == 'meditation')
          TodayMeditationCard(
            transitionFunc: () => context.go('/player', extra: record),
            data: record,
            deleteFunc: (String id) {},
          )
        else if (slot.type == 'breathing')
          const RelaxTextButtonWidget() // можно передать параметры, если нужно
        else if (slot.type == 'relax')
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                slot.description,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(16),
              child: Text('Неизвестный тип: ${slot.type}'),
            ),
      ],
    );
  }
}