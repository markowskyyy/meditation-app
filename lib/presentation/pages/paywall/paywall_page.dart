import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/data/local_data/local_paywall.dart';
import 'package:meditation_app/domain/entities/apphud_entities.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class PaywallPage extends HookConsumerWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(purchasesViewModelProvider);
    final vm = ref.read(purchasesViewModelProvider.notifier);

    final currentProduct = useState<AppHudProduct?>(null);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: Background.image,
          color: AppColors.background
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Gap(12),
              Container(
                height: 96,
                width: 96,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(Assets.images.onboarding.onboarding1.path),
                  ),
                ),
              ),
              const Gap(12),
              Text(
                'Unlock Full',
                style: AppTextStyles.largeTitle.copyWith(
                  fontWeight: FontWeight.w300
                )
              ),
              Text(
                'AI Meditation Power',
                style: AppTextStyles.largeTitle,
              ),
              const Gap(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Unlimited guided sessions, personalized AI meditations, track your mindfulness.',
                  style: AppTextStyles.subtitle.copyWith(color: AppColors.greyText),
                ),
              ),
              const Gap(8),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.white.withAlpha(125)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    payWallAdvantages.length,
                      (index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.black,
                            ),
                            child: Icon(
                                Icons.check,
                                color: AppColors.white,
                                size: 16
                            )
                          ),
                          const Gap(8),
                          Text(
                            payWallAdvantages[index],
                            style: AppTextStyles.subtitle.copyWith(color: AppColors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ),
              const Gap(12),
              Expanded(
                child: RoundedContainer(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ...state.placements
                            .expand((p) => p.paywall!.products)
                            .map((product) {
                              return ProductWidget(
                                product: product,
                                selectedProduct: currentProduct.value,
                                onProductSelected: (p) {
                                  currentProduct.value = p;

                                }
                              );
                            }
                          ).toList(),
                        const Gap(12),
                        InkWell(
                          onTap: () async {
                            await vm.restorePurchase();
                          },
                          child: Text("Restore purchase", style: AppTextStyles.body),
                        ),
                        Spacer(),

                        NextPageBottomButton(
                          text: 'Buy',
                          func: () async {
                            if (currentProduct.value != null) {
                              await vm.buy(currentProduct.value!.id);
                              context.go('/');
                            }
                          },
                          enabled: currentProduct.value != null,

                        )
                      ]
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
