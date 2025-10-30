import 'dart:ui';

import 'package:flowva/features/common/app_enum.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flowva/features/dashboard/library/data/bloc/library_cubit.dart';
import 'package:flowva/features/dashboard/library/presentation/pages/compare_tool_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class CompareToolWidget extends StatefulWidget {

  CompareToolWidget( {super.key});

  @override
  State<CompareToolWidget> createState() => _CompareToolWidgetState();
}

class _CompareToolWidgetState extends State<CompareToolWidget> {
  String? selectedValue;
  ValueNotifier<bool> isSending = ValueNotifier(false);

  final List<String> items = ['Item1', 'Item2', 'Item3', 'Item4'];
  late LibraryCubit libraryCubit;

  @override
  void initState() {
    libraryCubit = LibraryCubit();
    libraryCubit.fetchBrand();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            color: Colors.black.withOpacity(0.5), // Optional dark overlay
          ),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.48,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (ctx, scrollController) {
            return ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white, // translucent
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // drag handle
                    Container(
                      width: 60,
                      height: 6,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    // Header with close button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Compare Tools",
                          style: GoogleFonts.manrope(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Color(0xFFF1F1F1),
                            borderRadius: BorderRadius.circular(120),
                            border: Border.all(
                              width: 0.2,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ),
                          child: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: HugeIcon(
                              icon: HugeIcons.strokeRoundedCancel01,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Column(
                          children: [
                            DropdownButtonHideUnderline(
                              child: DropdownButtonFormField2<String>(
                                isExpanded: true,
                                hint: Text(
                                  'Select Item',
                                  style: GoogleFonts.manrope(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF767676),
                                  ),
                                ),
                                items: items
                                    .map(
                                      (String item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                value: selectedValue,
                                onChanged: (String? value) {},
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                iconStyleData: IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down),
                                ),
                                buttonStyleData: ButtonStyleData(
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    color: Color(0xFFF1F1F1),
                                    borderRadius: BorderRadius.circular(120),
                                    border: Border.all(
                                      width: 0.2,
                                      color: Colors.black.withOpacity(0.6),
                                    ),
                                  ),

                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 0,
                                  ),
                                  height: 60,
                                  width: MediaQuery.of(context).size.width,
                                ),
                                // buttonStyleData: const ButtonStyleData(
                                //   padding: EdgeInsets.symmetric(horizontal: 16),
                                //   height: 40,
                                //   width: 140,
                                // ),
                                menuItemStyleData: const MenuItemStyleData(
                                  height: 40,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonHideUnderline(
                              child: DropdownButtonFormField2<String>(
                                isExpanded: true,
                                hint: Row(
                                  children: [
                                    HugeIcon(
                                      icon: HugeIcons.strokeRoundedPackage,
                                    ),
                                    // Icon(Icons.account_balance_outlined),
                                    SizedBox(width: 8),
                                    Text(
                                      'Tap to select tool',
                                      style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF767676),
                                      ),
                                    ),
                                  ],
                                ),
                                items: items
                                    .map(
                                      (String item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                value: selectedValue,
                                onChanged: (String? value) {},
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                iconStyleData: IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down),
                                ),
                                buttonStyleData: ButtonStyleData(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    //   color: Colors.black.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(120),
                                    border: Border.all(
                                      width: 0.2,
                                      color: Colors.black.withOpacity(0.6),
                                    ),
                                  ),

                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 0,
                                  ),
                                  height: 60,
                                  width: MediaQuery.of(context).size.width,
                                ),
                                // buttonStyleData: const ButtonStyleData(
                                //   padding: EdgeInsets.symmetric(horizontal: 16),
                                //   height: 40,
                                //   width: 140,
                                // ),
                                menuItemStyleData: const MenuItemStyleData(
                                  height: 40,
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Floating switch button
                        Positioned(
                          child: Container(
                            height: 32,
                            width: 32,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                width: 0.2,
                                color: Colors.black.withOpacity(0.6),
                              ),
                              color: Colors.white,
                            ),

                            child: IconButton(
                              icon: const Icon(
                                Icons.swap_vert,
                                color: Colors.black,
                                size: 18,
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ),
                      ],
                    ),

                    Divider(
                      height: 50,
                      color: Colors.black.withOpacity(0.2),
                      thickness: 0.5,
                    ),

                    // Save Tool button
                    BlocConsumer<LibraryCubit, LibraryState>(
                      bloc: libraryCubit,
                      listener: (context, state) {
                       if(state is ComparedLoading){
                       setState(() {
                         isSending.value=true;
                       });
                       }
                       if(state is ComparedResult){
                         setState(() {
                           isSending.value=false;
                         });
                         Navigator.push(context, MaterialPageRoute(builder:
                                   (ctx)=>CompareToolsPage(compareToolsResponse:state.compareToolsResponse)));
                       }
                      },
                      builder: (context, state) {
                        return SizedBox(
                          width: double.infinity,
                          child: ValueListenableBuilder(
                            valueListenable: isSending,

                            builder: (context, val, _) {
                              print(val);
                              return FlowvaButton.blueButton(
                                buttonState: val
                                    ? AppButtonState.loading
                                    : AppButtonState.idle,
                                name: "Compare",
                                apply: () {
                                  libraryCubit.compareTools(['Craft,Notion']);
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                    // SizedBox(
                    //   width: double.infinity,
                    //   child: FlowvaButton.blueButton(
                    //     name: "Compare",
                    //     apply: (){
                    //       Navigator.pop(context);
                    //       authCubit.signup(email:_email.text,pass: _pass.text);
                    //       return;
                    //       Navigator.push(context, MaterialPageRoute(builder:
                    //       (ctx)=>CompareToolsPage()));
                    //     }
                    //   ),
                    // ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
