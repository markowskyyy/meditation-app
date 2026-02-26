import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/complete_generate_meditation_body.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/edit_generate_meditation_body.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/widgets/generate_meditation_body.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/view_models/meditation/meditation_viewmodel.dart';

class MeditationGenerationBottomSheet extends HookConsumerWidget {
  const MeditationGenerationBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final notifier = ref.read(meditationViewModelProvider.notifier);
    final localStorage = ref.read(localStorageProvider);

    var currentPageIndex = useState<int>(0);
    final currentField = useState<EditField?>(null);
    var settings = useState<MeditationSettings>(MeditationSettings());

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
                    if (currentPageIndex.value == 0) GenerateMeditationBody(
                      settings: settings.value,
                      openEditPage: (field) {
                        currentField.value = field;
                        currentPageIndex.value = 1;
                      },
                      generateMeditation: () async {
                        await localStorage.useGeneration();
                        await notifier.generateMeditation(settings: settings.value);
                        currentPageIndex.value = 2;
                      },
                    ),
                    if (currentPageIndex.value == 1) buildEditPage(
                      field: currentField.value!,
                      settings: settings.value,
                      onUpdate: (newSettings) {
                        settings.value = newSettings;
                        currentPageIndex.value = 0;
                      },
                      backFunc: () => currentPageIndex.value = 0,
                    ),
                    if (currentPageIndex.value == 2) CompleteGenerateMeditationBody(),
                  ],
                )
            ),
          );
        },
      ),
    );
  }
}




