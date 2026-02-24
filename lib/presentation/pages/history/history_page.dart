import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/data/local_data/local_home.dart';
import 'package:meditation_app/presentation/pages/home/widgets/option_widget.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/ui_kit/essential/breathing_history_card.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class HistoryPage extends StatefulHookConsumerWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {

  @override
  Widget build(BuildContext context) {
    final meditationHistoryAsync = ref.watch(meditationHistoryProvider);
    final selectedTab = useState<int>(0);
    final storage = ref.watch(localStorageMeditationProvider);

    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          image: Background.image,
          color: AppColors.background,
        ),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                const Gap(24),
                Text("HISTORY", style: AppTextStyles.subtitle),
                const Gap(24),
                RoundedContainer(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.8,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                      child: Column(
                        children: [
                          Container(
                            height: 44,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: OptionWidget.history(
                                    text: "MEDITATIONS",
                                    isSelected: selectedTab.value == 0,
                                    onTap: () => selectedTab.value = 0,
                                  ),
                                ),
                                Expanded(
                                  child: OptionWidget.history(
                                    text: "BREATHING",
                                    isSelected: selectedTab.value == 1,
                                    onTap: () => selectedTab.value = 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Gap(16),
                          if (selectedTab.value == 0) ...[
                            meditationHistoryAsync.when(
                              data: (records) {
                                if (records.isEmpty) {
                                  return Column(
                                    children: [
                                      Center(
                                        child: Padding(
                                          padding: EdgeInsets.all(32),
                                          child: Text(
                                            'History is empty',
                                            style: AppTextStyles.subtitle,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: records.length,
                                  separatorBuilder: (_, __) => const Gap(8),
                                  itemBuilder: (context, index) {
                                    final record = records[index];
                                    return TodayMeditationCard.history(
                                      deleteFunc: (value) async {
                                        await storage.deleteRecord(record.taskId);
                                        ref.invalidate(meditationHistoryProvider);
                                      },
                                      data: record,
                                    );
                                  },
                                );
                              },
                              loading: () => const Center(child: CircularProgressIndicator()),
                              error: (err, stack) => Center(child: Text('Ошибка: $err')),
                            ),
                          ] else ...[
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: breathingSessions.length,
                              separatorBuilder: (_, __) => const Gap(8),
                              itemBuilder: (context, index) {
                                final session = breathingSessions[index];
                                return BreathingHistoryCard(
                                  session: session,
                                  onTap: () {
                                    context.go('/breathing', extra: session);
                                  },
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
