import 'package:flowva/features/onboarding/presentation/widgets/first_screen.dart';
import 'package:flowva/features/onboarding/presentation/widgets/second_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatefulWidget {
   // OnboardingScreen({super.key})

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFEE2E2), Color(0xFFFDF2F8)],
            begin: Alignment.center,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // SizedBox(height: 20),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  children: [FirstScreen(), SecondScreen()],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  2,
                      (index) =>
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentPage == index ? 8 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? Colors.black
                              : Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () =>
                _pageController.page == 1
                    ? _pageController.jumpToPage(0)
                    : _pageController.nextPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeInOut),
                child: Image.asset('assets/button.png'),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
