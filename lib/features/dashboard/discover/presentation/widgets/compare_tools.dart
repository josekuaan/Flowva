import 'dart:ui';

import 'package:flowva/features/common/app_enum.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flowva/features/dashboard/discover/presentation/widgets/select_tool_page.dart';
import 'package:flowva/features/dashboard/library/data/bloc/library_cubit.dart';
import 'package:flowva/features/dashboard/library/presentation/pages/compare_tool_page.dart';
import 'package:flowva/utility/ui_tool_mix.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class CompareTool extends StatefulWidget {
  List<Tools> tools = [];
  Tools? tool;

  CompareTool({super.key, required this.tools, this.tool});

  @override
  State<CompareTool> createState() => _CompareToolState();
}

class _CompareToolState extends State<CompareTool> with UIToolMixin{
  String? selectedValue;
  ValueNotifier<bool> isSending = ValueNotifier(false);

  final List<String> compare = [];
  late LibraryCubit libraryCubit;
  Tools? dropdown1;
  Tools? dropdown2;

  @override
  void initState() {
    libraryCubit = LibraryCubit();
    libraryCubit.fetchBrand();
    dropdown1=widget.tool;
    widget.tool!=null?compare.add(widget.tool!.title!):null;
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
                            GestureDetector(
                              onTap: () =>
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          SelectToolPage(tools: widget.tools),
                                    ),
                                  ).then((e) {
                                    if (e != null) {
                                      setState(() {
                                        dropdown1 = e;
                                        compare.add(dropdown1!.title!);
                                      });
                                    }
                                  }),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: dropdown1 != null
                                      ? Color(0xFFF1F1F1)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(120),
                                  border: Border.all(
                                    width: 0.2,
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                                ),
                                child: dropdown1 != null
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                child: Image.network(
                                                  dropdown1!.iconUrl!,
                                                  height: 22,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                dropdown1!.title!,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(Icons.keyboard_arrow_down),
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              HugeIcon(
                                                icon: HugeIcons
                                                    .strokeRoundedPackage,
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
                                          Icon(Icons.keyboard_arrow_down),
                                        ],
                                      ),
                              ),
                            ),

                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: () =>
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          SelectToolPage(tools: widget.tools),
                                    ),
                                  ).then((e) {
                                    if (e != null) {
                                      setState(() {
                                        dropdown2 = e;
                                        compare.add(dropdown2!.title!);
                                      });
                                    }
                                  }),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: dropdown2 != null
                                      ? Color(0xFFF1F1F1)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(120),
                                  border: Border.all(
                                    width: 0.2,
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                                ),
                                child: dropdown2 != null
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                child: Image.network(
                                                  dropdown2!.iconUrl!,
                                                  height: 22,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                dropdown2!.title!,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(Icons.keyboard_arrow_down),
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              HugeIcon(
                                                icon: HugeIcons
                                                    .strokeRoundedPackage,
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
                                          Icon(Icons.keyboard_arrow_down),
                                        ],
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
                        if (state is ComparedLoading) {
                          setState(() {
                            isSending.value = true;
                          });
                        }
                        if (state is ComparedResult) {
                          setState(() {
                            isSending.value = false;
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (ctx) => CompareToolsPage(
                                compareToolsResponse:
                                    state.compareToolsResponse,
                              ),
                            ),
                          );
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
                                 if(compare.toSet().length != 1) {
                                   Navigator.pop(context);
                                   return showMessage(
                                       "You cannot Compare the same item",
                                       context, color: Colors.redAccent);
                                 }

                                  if (compare.isNotEmpty &&
                                      compare.length == 2&& compare.toSet().length != 1) {

                                    libraryCubit.compareTools(compare);
                                  }
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),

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
