import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';
import 'package:meditation_app/presentation/view_models/meditation/meditation_viewmodel.dart';

class CompleteGenerateMeditationBody extends ConsumerWidget {
  const CompleteGenerateMeditationBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(meditationViewModelProvider);

    return Expanded(
      child: state.when(
        data: (medState) => _buildContent(medState, context),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildContent(MeditationState medState, BuildContext context) {
    final record = medState.meditationRecord;
    final settings = record.settings;
    if (record.taskId.isEmpty) {
      return const Center(child: Text('No meditation generated yet'));
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SheetTitle(title: "MEDITATION"),
            const Gap(24),
            Container(
              width: double.infinity,
              height: 256,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: AssetImage(Assets.images.nature.frame10.path),
                  fit: BoxFit.fitWidth,
                ),
                border: Border.all(width: 2, color: Colors.white),
              ),
            ),
            const Gap(24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    settings.duration?.displayNameFull ?? 'Unknown',
                    style: AppTextStyles.largeTitle,
                  ),
                  Text(
                    'Take a quick meditation break',
                    style: AppTextStyles.title.copyWith(color: AppColors.greyText),
                  ),
                  const Gap(8),
                  Text(
                    settings.duration?.displayName ?? '',
                    style: AppTextStyles.subtitle,
                  ),
                ],
              ),
            ),
            Spacer(),
            NextPageBottomButton(
              text: 'START',
              func: () {
                context.go('/player', extra: record);
              }
            ),
            const Gap(36),
          ],
        ),
      ),
    );
  }
}
