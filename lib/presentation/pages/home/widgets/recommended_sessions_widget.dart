import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/domain/extension/breathing_extension.dart';
import 'package:meditation_app/presentation/pages/home/widgets/breathing_card.dart';
import 'package:meditation_app/presentation/pages/home/widgets/option_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class RecommendedSessionsWidget extends StatefulWidget {
  final List<BreathingSettings> list;
  const RecommendedSessionsWidget({
    super.key,
    required this.list
  });

  @override
  State<RecommendedSessionsWidget> createState() => _RecommendedSessionsWidgetState();
}

class _RecommendedSessionsWidgetState extends State<RecommendedSessionsWidget> {
  Mood? selectedMood;

  @override
  Widget build(BuildContext context) {
    final sessions = selectedMood == null
        ? widget.list.sortedByMood()
        : widget.list.filterByMood(selectedMood!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
              'Recommended Sessions',
              style: AppTextStyles.subtitle
          ),
        ),
        const Gap(12),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: Mood.values.length,
            itemBuilder: (context, index) {
              final mood = Mood.values[index];
              final isSelected = mood == selectedMood;

              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 16 : 0),
                child: OptionWidget(
                  text: mood.displayName.toUpperCase(),
                  isSelected: isSelected,
                  onTap: () {
                    setState(() {
                      selectedMood = isSelected ? null : mood;
                    });
                  },
                ),
              );
            },
            separatorBuilder: (_, __) => const Gap(12),
          ),
        ),
        const Gap(16),
        SizedBox(
          height: 256,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: sessions.length,
            itemBuilder: (context, index) {
              final item = sessions[index];

              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 16 : 0),
                child: BreathingCard(
                  onTap: () {
                    context.go('/breathing', extra: item);
                  },
                  data: item,
                ),
              );
            },
            separatorBuilder: (_, __) => const Gap(12),
          ),
        ),
      ],
    );
  }
}
