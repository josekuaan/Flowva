import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:confetti/confetti.dart';
import 'package:flowva/features/common/app_enum.dart';
import 'package:flowva/features/common/data/constants.dart';
import 'package:flowva/features/common/ui_tool_mixin/ui_tool_mixin.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/onbaording/data/bloc/user_cubit.dart';
import 'package:flowva/features/onboarding2/progress_step.dart';
import 'package:flowva/features/onboarding2/widget/reward.dart';
import 'package:flowva/features/onboarding2/widget/slide_screens.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_confetti/flutter_confetti.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:image_picker/image_picker.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import 'data/convert_asset_file.dart';
import 'data/data.dart';

class OnbaordSecondStage extends StatefulWidget {
  Map<String, dynamic>? data;

  OnbaordSecondStage({this.data, super.key});

  @override
  State<OnbaordSecondStage> createState() => _OnbaordSecondStageState();
}

class _OnbaordSecondStageState extends State<OnbaordSecondStage>
    with UIToolMixin {
  final _pageController = PageController(initialPage: 0);
  ValueNotifier<bool> isSending = ValueNotifier(false);
  final username = TextEditingController();
  List<String> goals = [];
  late UserCubit userCubit;
  bool _isTapped = false;
  int currentPage = 0;
  String? pickedImage;
  int? selectedAvatar;
  String?selectedToConvert;




  @override
  void initState() {

    userCubit = UserCubit();
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar:
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/images/bg2.png")),
      ),
      child: Stack(
        children: [
          // PageView and content (scrollable area)
          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0, top: 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          _pageController.page == 0
                              ? Navigator.pop(context)
                              : _pageController.previousPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeInOut,
                                );
                        },
                        child: Image.asset(
                          "assets/images/back_button.png",
                          width: 50,
                        ),
                      ),
                      SizedBox(width: 40),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(
                          3,
                          (index) => GestureDetector(
                            onTap: () => _pageController.previousPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            ),
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 5),
                              width: 60,
                              height: 6,
                              decoration: BoxDecoration(
                                color: index == currentPage
                                    ? Colors.black
                                    : Colors.black.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // SizedBox(height: 20),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: 5,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return AnimatedBuilder(
                        animation: _pageController,
                        builder: (context, child) {
                          double value = 1.0;
                          if (_pageController.position.haveDimensions) {
                            value = _pageController.page! - index;
                            value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
                          }

                          return Opacity(
                            opacity: value,
                            child: Transform.scale(scale: value, child: child),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: SlideScreens(
                            index:index,
                            nameController:username,
                              selectedAvatar:selectedAvatar,
                              selectedToConvert:selectedToConvert,
                            goals:goals
                          ), // Replace this with actual page UI
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Fixed button on top of scroll
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,

            child: BlocListener<UserCubit, UserState>(
              bloc: userCubit,
              listener: (context, state) {
                if (state is UploadLoading) {

                  setState(() {
                    isSending.value = true;
                  });
                }
                if (state is UploadSuccess) {
                  widget.data!['imageUrl']= state.imageUrl;
                  widget.data!['name']=username.text;
                  widget.data!['goals']=goals;
                  // widget.data!['tools']=selectedTools;
                  // widget.data!['interest']=selectedOption;

                  userCubit.signup(data: widget.data!);

                }


                if (state is UserSuccess) {
                  setState(() {
                    isSending.value = false;
                  });

                  SessionManager().firstTimeUserVal="YES";
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    barrierColor: Colors.transparent,
                    builder: (context) => const RewardWidget(),
                  );
                  Confetti.launch(
                      context,
                      options: const ConfettiOptions(
                          particleCount: 100, spread: 70, y: 0.6)
                  );

                } else if (state is UserFailure) {
                  setState(() {
                    isSending.value = false;
                  });
                  showMessage(
                    state.error,
                    context,
                    // color: Colors.red,
                    // styleColor: Colors.red,
                    status: true,
                  );
                }
              },
              child: Center(
                child: ValueListenableBuilder(
                  valueListenable: isSending,

                  builder: (context, val, _) {
                    print(val);
                    return FlowvaButton.blueButton(
                      buttonState: val
                          ? AppButtonState.loading
                          : AppButtonState.idle,
                      name: "Looks good,next",
                      apply: () async{
                        if (currentPage == 4) {
                          userCubit.uploadProfileImage(
                              selectedAvatar != null?await assetToFile(selectedToConvert!):
                           File(pickedImage!));

                        }else{
                          setState(() {
                            _isTapped = true;
                          });
                          _pageController.nextPage(
                            duration: Duration(milliseconds: 800),
                            curve: Curves.easeInOut,
                          );
                          Future.delayed(
                            Duration(milliseconds: 200),
                                () => setState(() {
                              _isTapped = false;
                            }),
                          );
                        }

                      },
                      isTapped: _isTapped,
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  // sortTools(String val) {
  //   List<Map<String, dynamic>> sorted = [];
  //
  //   if (val.isEmpty) {
  //     sorted = sortedTools;
  //   } else {
  //     sorted = tools
  //         .where((e) => e['label'].toLowerCase().contains(val.toLowerCase()))
  //         .toList();
  //   }
  //   print(sorted);
  //   setState(() {
  //     tools = sorted;
  //   });
  // }

  // sortTeck(String val) {
  //   List<Map<String, dynamic>> sorted = [];
  //
  //   if (val.isEmpty) {
  //     sorted = sortedTeck;
  //   } else {
  //     sorted = interest
  //         .where((e) => e['label'].toLowerCase().contains(val.toLowerCase()))
  //         .toList();
  //   }
  //   print(sorted);
  //   setState(() {
  //     interest = sorted;
  //   });
  // }


}
