import 'package:flowva/features/common/app_enum.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/onbaording/data/bloc/user_cubit.dart';
import 'package:flowva/features/onbaording/widget/second_screen.dart';
import 'package:flowva/features/onbaording/widget/first_screen.dart';
import 'package:flowva/features/onbaording/widget/third_screen.dart';
import 'package:flowva/features/onboarding2/onbaord_second_stage.dart';
import 'package:flowva/features/onboarding2/widget/login_bottom_sheet.dart';
import 'package:flowva/features/splash_screen/splash_screen.dart';
import 'package:flowva/utility/ui_tool_mix.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatefulWidget {
  // OnboardingScreen({super.key})

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with UIToolMixin{
  final PageController _pageController = PageController(initialPage: 0);
  ValueNotifier<bool> isSending = ValueNotifier(false);
  final _formkey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  int currentPage = 0;
  bool _isTapped = false;
  late UserCubit userCubit;

  @override
  void initState() {
    userCubit = UserCubit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/images/bg2.png")),
        ),
        child: Column(
          children: [
            // SizedBox(height: 20),
            Flexible(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: [FirstScreen(), SecondScreen(), ThirdScreen()],
              ),
            ),
            // SizedBox(height: 20),
            Container(
              width: 58,
              decoration: BoxDecoration(
                color: const Color(0x11111114),
                // Use a clean light grey background
                borderRadius: BorderRadius.circular(
                  20,
                ), // Optional: soften corners
              ),
              padding: EdgeInsets.symmetric(horizontal: 1, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: currentPage == index ? 8 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? Colors.black
                          : Colors.black.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            BlocListener<UserCubit, UserState>(
              bloc: userCubit,
              listener: (context, state) {
                print(state);
                if (state is UserLoading) {
                  print(state);
                  setState(() {
                    isSending.value=true;
                  });
                } else if (state is UserSuccess) {
                  setState(() {
                    isSending.value=false;
                  });
                  showMessage(
                    'Account Created successfully.',
                    context,
                    color: Colors.white,
                    styleColor: Colors.black,
                    status: true,
                  );
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => OnbaordSecondStage(
                            data: {'email':_email,'pass':_pass}),
                      ),
                          (ctx) => false);
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => OnbaordSecondStage(),
                  //   ),
                  // ).then((v) {});
                }
                if (state is UserFailure) {}
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: FlowvaButton.blueButton(
                  name: "Get started",
                  apply: () {
                    setState(() {
                      _isTapped = true;
                    });
                    _pageController.page == 2
                        ? showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            barrierColor: Colors.transparent,
                            backgroundColor: Colors.transparent,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(30),
                              ),
                            ),
                            builder: (_) => LoginBottomSheet(
                              apply: () {
                                print(_email.text);
                                // print(isSending.value);
                                // if (_formkey.currentState!.validate()) {
                                //   authCubit.signup(email:_email.text,pass: _pass.text);
                                //   // context.read<AuthCubit>().add(
                                //   //   LoginRequested(_email.text, _pass.text),
                                //   // );
                                // }
                                if (_formkey.currentState!.validate()) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          OnbaordSecondStage(data: {'email':_email.text,'pass':_pass.text},),
                                    ),
                                  ).then((v) {});
                                }
                              },
                              formkey: _formkey,
                              email: _email,
                              pass: _pass,
                              isSending: isSending,
                            ),
                          )
                        : _pageController.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                    Future.delayed(
                      Duration(milliseconds: 200),
                      () => setState(() {
                        _isTapped = false;
                      }),
                    );
                  },
                  isTapped: _isTapped,
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class SplashWrapper extends StatefulWidget {
  const SplashWrapper({super.key});

  @override
  State<SplashWrapper> createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<SplashWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _moveAnim;
  late Animation<double> _fadeAnim;
  late Animation<double> _zoomAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _moveAnim = Tween<double>(
      begin: 0,
      end: 200,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnim = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // 👇 onboarding zooms in as splash animates
    _zoomAnim = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();
  }

  bool showOnboarding = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              // 👇 Onboarding page zooms in
              ScaleTransition(scale: _zoomAnim, child: OnboardingScreen()),

              // 👇 Splash divider animation on top
              if (_fadeAnim.value > 0)
                SplitSplashScreen(
                  controller: _controller,
                  moveAnim: _moveAnim,
                  fadeAnim: _fadeAnim,
                ),
            ],
          );
        },
      ),
    );
  }
}
