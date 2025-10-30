import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:intl/intl.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TrackWidget extends StatefulWidget {
  TrackWidget({super.key});

  @override
  State<TrackWidget> createState() => _TrackWidgetState();
}

class _TrackWidgetState extends State<TrackWidget> {
  String selectedService = 'Figma';
   String? selectedValue;

  String? billingCycle;

  String currencySymbol = '₦';

  TextEditingController priceController = TextEditingController();

  DateTime? selectedDate;

  final List<String> billingOptions = ['Monthly', 'Yearly', 'Weekly'];
  final List<Map<String, dynamic>> items = [

    {"label": "Home", "value": "home", "icon": Icons.home},
    {"label": "Work", "value": "work", "icon": Icons.work},
    {"label": "School", "value": "school", "icon": Icons.school},
  ];
  var i = [
    DropdownItem(label: 'Nepal', value: {"value": "school", "icon": Icons.school}),
    DropdownItem(label: 'Australia', value: {"value": "home", "icon": Icons.home}),
  ];
  final List<Map<String, dynamic>> e = [
    {
      "label": "Nepal",
      "value": "home",
      "icon": Icons.home,
    },
    {
      "label": "Work",
      "value": "work",
      "icon": Icons.work,
    },
    {
      "label": "School",
      "value": "school",
      "icon": Icons.school,
    },
  ];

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
          initialChildSize: 0.68,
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
                          'Track Subscription',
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
                    SizedBox(height: 30),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // App Dropdown (Figma only)
                        //   MultiDropdown<Map<String,dynamic>>(
                        //   items:i,
                        //   // controller: controller,
                        //   enabled: true,
                        //
                        //   fieldDecoration: FieldDecoration(
                        //     hintText: 'Countries',
                        //     hintStyle: const TextStyle(color: Colors.black87),
                        //     prefixIcon: const Icon(CupertinoIcons.flag),
                        //     showClearIcon: false,
                        //     border: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(12),
                        //       borderSide: const BorderSide(color: Colors.grey),
                        //     ),
                        //     focusedBorder: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(12),
                        //       borderSide: const BorderSide(
                        //         color: Colors.black87,
                        //       ),
                        //     ),
                        //   ),
                        //   dropdownDecoration: const DropdownDecoration(
                        //     marginTop: 2,
                        //     maxHeight: 500,
                        //   ),
                        //   dropdownItemDecoration: DropdownItemDecoration(
                        //
                        //   ),
                        //   validator: (value) {
                        //     if (value == null || value.isEmpty) {
                        //       return 'Please select a country';
                        //     }
                        //     return null;
                        //   },
                        //   onSelectionChange: (selectedItems) {
                        //     debugPrint("OnSelectionChange: $selectedItems");
                        //   },
                        // ),
                            Container(
                              width:double.infinity,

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

                                items: [
                                  DropdownMenuItem(
                                    value: 'Figma',
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/figmab.png',
                                          width: 20,
                                        ),
                                        // Add your figma logo in assets
                                        SizedBox(width: 8),
                                        Text(
                                          'Figma',
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                value: null,
                                isDense: true,
                                onChanged: (String? value) {},
                                decoration: InputDecoration(
                                  isDense: true,
                                  // contentPadding: EdgeInsets.zero,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: -5),
                                ),
                                iconStyleData: IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down),
                                ),

                                buttonStyleData: ButtonStyleData(
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    color: Color(0xFFF1F1F1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      width: 0.2,
                                      color: Colors.black.withOpacity(0.6),
                                    ),
                                  ),

                                  padding: EdgeInsets.only(
                                  right: 10
                                  ),
                                  height: 60,

                                ),
                                // buttonStyleData: const ButtonStyleData(
                                //   padding: EdgeInsets.symmetric(horizontal: 16),
                                //   height: 40,
                                //   width: 140,
                                // ),
                              dropdownStyleData: DropdownStyleData(
                                decoration: BoxDecoration(
                                    color: Colors.white
                                ),
                              ),
                                menuItemStyleData: const MenuItemStyleData(
                                  height: 40,
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            // Billing Cycle Dropdown
                            Container(
                              width: double.infinity,
                              child: DropdownButtonHideUnderline(
                                child: DropdownButtonFormField2<String>(
                                  isExpanded: true,
                                  hint: Text(
                                    "Select Billing Cycle",
                                    style: GoogleFonts.manrope(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF767676),
                                    ),
                                  ),


                                  items:[ DropdownMenuItem(
                                    value: 'Figma',
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/figmab.png',
                                          width: 20,
                                        ),
                                        // Add your figma logo in assets
                                        SizedBox(width: 8),
                                        Text(
                                          'Figma',
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),],
                                  value: null,
                                  onChanged: (String? value) {},
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: -5)
                                  ),
                                  iconStyleData: IconStyleData(
                                    icon: Icon(Icons.keyboard_arrow_down),
                                  ),
                                  buttonStyleData: ButtonStyleData(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      //   color: Colors.black.withOpacity(0.08),
                                      borderRadius: BorderRadius.circular(20),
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
                            ),

                            SizedBox(height: 20),

                            // Price Input with Currency Symbol
                            Text("Price",
                                style: GoogleFonts.manrope(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color:  Colors.black
                                )),
                            SizedBox(height: 10),
                            Row(

                              children: [

                                SizedBox(
                                  width: 75,
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButtonFormField2<String>(
                                      isExpanded: true,
                                      hint: Text(
                                        currencySymbol,
                                        style: GoogleFonts.manrope(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF767676),
                                        ),
                                      ),

                                      items: ["₦", '\$'].map((cycle) {
                                        return DropdownMenuItem(
                                          value: cycle,
                                          child: Text(
                                            cycle,
                                            style: GoogleFonts.manrope(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                      value: null,
                                      onChanged: (String? value) {},
                                      decoration: InputDecoration(
                                        isDense: true,
                                        contentPadding: const EdgeInsets.symmetric(horizontal: -5),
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
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            width: 0.2,
                                            color: Colors.black.withOpacity(
                                              0.6,
                                            ),
                                          ),
                                        ),

                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 0,
                                        ),
                                        height: 60,
                                        width: MediaQuery.of(
                                          context,
                                        ).size.width,
                                      ),
                                      dropdownStyleData: DropdownStyleData(
                                        decoration: BoxDecoration(
                                          color: Colors.white
                                        )
                                      ),
                                      menuItemStyleData:
                                          const MenuItemStyleData(height: 40),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: priceController,
                                    keyboardType:
                                        TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    decoration: InputDecoration(
                                      hintText: '0.00',
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: BorderSide(
                                          width: 0.2,
                                          color: Colors.black.withOpacity(0.6),
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: BorderSide(
                                          width: 0.2,
                                          color: Colors.black.withOpacity(0.6),
                                        ),
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 18,
                                        horizontal: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),

                            // Date Picker
                            InkWell(
                              onTap: () async {
                                DateTime? picked = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2030),
                                );
                                if (picked != null) {
                                  setState(() {
                                    selectedDate = picked;
                                  });
                                }
                              },
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    width: 0.2,
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                                ),
                                child: Text(
                                  selectedDate == null
                                      ? 'Select Date'
                                      : DateFormat(
                                          'yyyy-MM-dd',
                                        ).format(selectedDate!),
                                    style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF767676)
                                    )

                                ),
                              ),
                            ),
                            SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),

                    Divider(
                      height: 35,
                      color: Colors.black.withOpacity(0.2),
                      thickness: 0.5,
                    ),

                    // Save Tool button
                    SizedBox(
                      width: double.infinity,
                      child: FlowvaButton.blueButton(
                        name: "Track",
                        apply: () {},
                      ),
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
