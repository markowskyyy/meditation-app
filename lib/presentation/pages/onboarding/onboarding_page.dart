import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/data/local/local_onboarding_data.dart';
import 'package:meditation_app/domain/entities/onboarding_data.dart';
import 'package:meditation_app/presentation/pages/onboarding/widgets/onboarding_page_body.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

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
                GestureDetector(
                  onTap: () {
                    if (currentPage > 2) {

                    } else {
                      setState(() => currentPage++);
                      _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.ease
                      );
                    }
                  },
                  child: Container(
                    height: 64,
                    width: double.infinity,
                    margin: EdgeInsets.all(16),
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 56),
                        Text(
                            currentPage == 3 ? "START NOW" : "NEXT",
                          style: AppTextStyles.title.copyWith(color: Colors.white)),
                        Container(
                          height: 56,
                          width: 56,
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(40),
                            shape: BoxShape.circle
                          ),
                          child: Icon(Icons.arrow_forward, color: Colors.white),
                        )
                      ],
                    )
                  ),
                )
              ],
            )
        ),
      ),
    );
  }
}
