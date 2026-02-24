import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/data/local_data/local_onboarding_data.dart';
import 'package:meditation_app/presentation/pages/onboarding/widgets/onboarding_page_body.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/ui_kit/essential/next_page_bottom_button.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {

  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/onboarding/onboarding_background.png'),
              fit: BoxFit.fill
          )
        ),
        child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (int page) {
                      setState(() => currentPage = page);
                    },
                    itemCount: onboardingPages.length,
                    itemBuilder: (context, index) {
                      return OnboardingPageBody(
                        data: onboardingPages[index],
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: NextPageBottomButton(
                      text: currentPage == 3 ? "START NOW" : "NEXT",
                      func: () async {
                        if (currentPage == 3) {
                          await ref.read(localStorageProvider).completeOnboarding();
                          context.go('/paywall');
                        } else {
                          setState(() => currentPage++);
                          _pageController.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.ease
                          );
                        }
                      }
                  ),
                )
              ],
            )
        ),
      ),
    );
  }
}


