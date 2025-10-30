import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

class AddTechStackPage extends StatefulWidget {
  const AddTechStackPage({super.key});

  @override
  State<AddTechStackPage> createState() => _AddTechStackPageState();
}

class MyStack {
  final String name;
  final int id;

  MyStack({required this.name, required this.id});

  @override
  String toString() {
    return 'User(name: $name, id: $id)';
  }
}

class _AddTechStackPageState extends State<AddTechStackPage> {
  var items = [
    DropdownItem(
      label: 'Figma',
      value: MyStack(name: 'Figma', id: 1),
    ),
    DropdownItem(
      label: 'Framer',
      value: MyStack(name: 'Framer', id: 6),
    ),
    DropdownItem(
      label: 'ChatGPT',
      value: MyStack(name: 'ChatGPT', id: 2),
    ),
    DropdownItem(
      label: 'Slack',
      value: MyStack(name: 'Slack', id: 3),
    ),
    DropdownItem(
      label: 'Spline',
      value: MyStack(name: 'Spline', id: 4),
    ),
    DropdownItem(
      label: 'GitHub',
      value: MyStack(name: 'GitHub', id: 5),
    ),
    DropdownItem(
      label: 'Zoom',
      value: MyStack(name: 'Zoom', id: 7),
    ),
    DropdownItem(
      label: 'Notion',
      value: MyStack(name: 'Notion', id: 8),
    ),
  ];
  final TextEditingController stackNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final List<Color> colors = [
    Color(0xFFCA6BFF), // purple
    Color(0xFFE1E8A8), // pastel yellow
    Color(0xFFF8C4C4), // light pink
    Color(0xFFE1CFFF), // pastel purple
    Color(0xFFD8F8AE), // pastel green
    Colors.white,
    Colors.black,
  ];
  final List<Decoration> circles = [
    // 1st Circle (gradient, selected)
    BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFFAD0C4), Color(0xFFFFD1FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      border: Border.all(color: Colors.purple, width: 3),
    ),
    // 2nd Circle (gradient)
    BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFFDFBDA), Color(0xFFD6EBFA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    // 3rd Circle (gradient)
    BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFFAD0C4), Color(0xFFFFD1D1)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    // 4th Circle (gradient)
    BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFD4FAD2), Color(0xFFEAD7FB)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    // 5th Circle (gradient)
    BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFFAFDD6), Color(0xFFD6FAE7)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    // 6th Circle (white outline)
    BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300, width: 2),
    ),
    // 7th Circle (black solid)
    BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFF1C1C1C),
    ),
    // 8th Circle (plus sign with outline)
    BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFFF7F7F7),
      border: Border.all(color: Colors.grey.shade300, width: 2),
    ),
  ];
  var ite = [
    {"icon": "assets/images/figmab.png", "color": Colors.purple},
    {"icon": "assets/images/canvasb.png", "color": Colors.teal},
    {"icon": "assets/images/framerb.png", "color": Colors.black},
    {"icon": "assets/images/spline.png", "color": Colors.black},
    {"icon": "assets/images/notionb.png", "color": Colors.purple},
  ];
  Color selectedColor = Color(0xFFFAD0C4);

  final List<String> selectedTech = ["Figma", "Framer", "ChatGPT"];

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
          initialChildSize: 0.897,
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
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
                          "Add new tech stack",
                          style: GoogleFonts.manrope(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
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
                    const SizedBox(height: 20),

                    TextField(
                      decoration: InputDecoration(
                       hintText: "Stack Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.black.withOpacity(0.08),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ),

                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Color Picker
                    Align(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        "Color",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Gradient bubbles
                      ...List.generate(5, (index) {
                        final gradients = [
                          [Color(0xFFFAD0C4), Color(0xFFFFD1FF)], // 1st
                          [Color(0xFFFDFBDA), Color(0xFFD6EBFA)], // 2nd
                          [Color(0xFFFAD0C4), Color(0xFFFFD1D1)], // 3rd
                          [Color(0xFFD4FAD2), Color(0xFFEAD7FB)], // 4th
                          [Color(0xFFFAFDD6), Color(0xFFD6FAE7)], // 5th
                        ];

                        final isSelected = selectedColor == gradients[index][0];

                        return GestureDetector(
                          onTap: () => setState(() => selectedColor = gradients[index][0]),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            // padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? Colors.purple : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: gradients[index],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),

                      // White with outline
                      _colorCircle(Colors.white, border: Colors.grey.shade300),

                      // Black
                      _colorCircle(Colors.black),

                      // Add button
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300, width: 2),
                        ),
                        child: HugeIcon(icon: HugeIcons.strokeRoundedAdd01,size: 20,),
                      ),
                    ],
                  ),


                 

                const SizedBox(height: 16),

                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Description (Optional)",

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.black.withOpacity(0.08),
                        ),
                        color: Color(0xFFF1F1F1),
                      ),
                      height: 60,
                      child: MultiDropdown<MyStack>(
                        items: items,
                        // controller: controller,
                        enabled: true,

                        searchEnabled: true,
                        chipDecoration: ChipDecoration(
                          backgroundColor: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.black,
                          ),
                          labelStyle: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                          wrap: true,
                          runSpacing: 2,
                          spacing: 10,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 10,
                          ),
                        ),
                        fieldDecoration: FieldDecoration(
                          hintText: 'Select stacks',
                          hintStyle: GoogleFonts.manrope(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          suffixIcon: Icon(Icons.keyboard_arrow_down),
                          showClearIcon: false,

                          border: InputBorder.none,
                          // focusedBorder: OutlineInputBorder(
                          //   borderRadius: BorderRadius.circular(15),
                          //   borderSide: BorderSide(
                          //     color: Colors.black.withOpacity(0.2),
                          //   ),
                          // ),

                          // padding: EdgeInsets.symmetric(vertical: 20)
                        ),
                        dropdownDecoration: const DropdownDecoration(
                          marginTop: 2,
                          // maxHeight: 800,
                        ),
                        dropdownItemDecoration: DropdownItemDecoration(),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a country';
                          }
                          return null;
                        },
                        onSelectionChange: (selectedItems) {
                          debugPrint("OnSelectionChange: $selectedItems");
                        },
                      ),
                    ),

                    // Tech Tags
                    Divider(
                      height: 30,
                      color: Colors.black.withOpacity(0.2),
                      thickness: 0.5,
                    ),

                    // Preview Stack Card
                    Center(
                      child: Container(
                        height: 230,
                        padding: const EdgeInsets.all(10),
                        width: 180,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              selectedColor.withOpacity(0.2),
                              Colors.white,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 110,
                              padding: EdgeInsets.all(4),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color(0xFFFFFF).withOpacity(0.5),
                                border: Border.all(
                                  width: 0.08,
                                  color: Colors.black45,
                                ),
                              ),
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: ite.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          3, // up to 3 icons per row
                                      mainAxisSpacing: 0,
                                      crossAxisSpacing: 8,
                                      childAspectRatio: 0.85,
                                    ),
                                itemBuilder: (context, i) {
                                  Map<String, dynamic> stack = ite[i];
                                  return Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Image.asset(
                                      stack['icon'],
                                      color: stack['colors'],
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              stackNameController.text.isEmpty
                                  ? "AI Stack"
                                  : stackNameController.text,
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                )
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFDCD9DC),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child:  Text("View Stack →",
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    FlowvaButton.blueButton(name: "Create Stack"),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _colorCircle(Color color, {Color? border}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: border != null
            ? Border.all(color: border, width: 2)
            : Border.all(color: Colors.transparent),
      ),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }

}
