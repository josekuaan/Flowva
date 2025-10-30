import 'package:flowva/features/dashboard/discover/data/bloc/discover_cubit.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flowva/features/dashboard/discover/presentation/widgets/category.dart';
import 'package:flowva/features/dashboard/discover/presentation/widgets/compare_tools.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/compare_tool_widget.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/remove_tool_widget.dart';
import 'package:flowva/features/onboarding2/data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class DiscoverScreen extends StatefulWidget {
  DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final tabs = ["Recommended", "New", "Popular", "Featured"];
  int? selectedIndex2;
  bool isSelected2 = false;
  List<Map<String, dynamic>> sortedTeck = [];
  List<Map<String, dynamic>> tecky = [];
  List<Tools> tools = [];
  List<Tools> sortedTools = [];
  Map<String, dynamic>? selectedOption;
  late DiscoverCubit discoverCubit;

  @override
  void initState() {
    discoverCubit = DiscoverCubit();
    discoverCubit.fetchDefaultTools();
    sortedTeck = options2;
    tecky = options2;
    selectedIndex2 = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {




    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                onChanged: (val) => searchTool(val),
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedSearch01,
                      color: Colors.grey,
                      size: 15.0,
                      strokeWidth: 2.5, // Custom stroke width
                    ),
                  ),

                  suffixIcon: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        barrierColor: Colors.transparent,
                        backgroundColor: Colors.transparent,

                        // important for blur
                        builder: (_) => CategoryWidget(
                          tecky: tecky,
                          apply: (e) {
                            sortedByCategory(e);
                            Navigator.pop(context);
                          },
                        ),
                      );
                    },
                    child: selectedOption != null
                        ? Container(
                            width: selectedOption!["label"].length > 15
                                ? 170
                                : 160,
                            height: 40,
                            margin: const EdgeInsets.only(
                              right: 8,
                              top: 5,
                              bottom: 5,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(35),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  child: selectedOption!["icon"]!,
                                ),

                                const SizedBox(width: 3),
                                Container(
                                  width: selectedOption!["label"].length > 15
                                      ? 100
                                      : 90,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                    horizontal: 5,
                                  ),
                                  child: Text(
                                    selectedOption!["label"]!,
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: 2),
                                Container(
                                  width: 1, // line thickness
                                  height: 40, // line length
                                  color: Colors.grey[200], // line color
                                ),
                                SizedBox(width: 2),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedOption = null;
                                      isSelected2 = false;
                                      tools = sortedTools;
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 5,
                                      horizontal: 8,
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCancel01,
                                      color: Colors.black,
                                      size: 15.0,
                                      strokeWidth: 2.5, // Custom stroke width
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(
                            padding: const EdgeInsets.all(8.0),
                            margin: const EdgeInsets.all(4.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Image.asset(
                              "assets/images/square-add.png",
                              color: Colors.black45,
                            ),
                          ),
                  ),
                  hintText: "Search tools, features, or categories…",
                  hintStyle: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFF5F5F5F),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            // 🔖 Tabs
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        barrierColor: Colors.transparent,
                        backgroundColor: Colors.transparent, // important for blur
                        builder: (_) =>  CompareTool(tools:tools),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 40,

                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF1F1F1),
                        borderRadius: BorderRadius.circular(120),
                        border: Border.all(width: 0.2, color: Colors.black54),
                      ),
                      child: HugeIcon(
                        icon:
                            HugeIcons.strokeRoundedArrowDataTransferHorizontal,
                        color: Colors.black,
                        size: 15.0,
                        strokeWidth: 2.5, // Custom stroke width
                      ),
                    ),
                  ),
                  Container(
                    width: 1, // line thickness
                    height: 30, // line length
                    color: Colors.grey[200], // line color
                  ),
                  Container(
                    height: 45,
                    child: Row(
                      children: [
                        ListView.separated(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          itemCount: tabs.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 5),
                          itemBuilder: (context, index) {
                            isSelected2 = selectedIndex2 == index;
                            return GestureDetector(
                              onTap: () {
                                setState(() => selectedIndex2 = index);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),

                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected2 ? Color(0xFFF1F1F1) : null,
                                  borderRadius: BorderRadius.circular(120),
                                  border: isSelected2
                                      ? Border.all(
                                          width: 0.2,
                                          color: Colors.black.withOpacity(0.6),
                                        )
                                      : null,
                                ),
                                child: Center(
                                  child: Text(
                                    tabs[index],
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected2
                                          ? Colors.black
                                          : Colors.black.withOpacity(0.6),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🟦 App Cards Grid
            BlocConsumer<DiscoverCubit, DiscoverState>(
              bloc: discoverCubit,
              listener: (context, state) {
                if (state is DiscoverLoaded) {
                  tools = state.tools.tools!;
                  sortedTools = state.tools.tools!;
                }
              },
              builder: (context, state) {
                if (state is DiscoverLoaded) {
                  return Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3, // 3 per row
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.61, // adjust height
                          ),
                      itemCount: tools.length,
                      itemBuilder: (context, index) {

                        return GestureDetector(
                          onTap: (){
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              barrierColor: Colors.transparent,
                              backgroundColor: Colors.transparent,
                              // important for blur
                              builder: (_) => RemoveToolSheet(
                                  tool: tools[index],
                                tools:tools
                              ),
                            );
                          },
                          child: _AppCard(
                            name: tools[index].title!,
                            image: tools[index].iconUrl!,
                            category: tools[index].category!,
                          ),
                        );
                      },
                    ),
                  );
                }

                if (state is DiscoverLoading) {
                  return Container(
                    height: 400,
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(
                      backgroundColor: Color(0xff828282),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF9013FE),
                      ),
                      strokeCap: StrokeCap.round,
                    ),
                  );
                } else {
                  return Container();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  sortedByCategory(Map<String, dynamic> e) {
    List<Tools> tempTool = [];
    tempTool = sortedTools
        .where((i) => i.category!.contains(e["label"].toString()))
        .toList();

    setState(() {
      selectedOption = e;
      tools = tempTool;
      isSelected2 = true;
      selectedIndex2 = 0;
    });
  }

  searchTool(val) {
    List<Tools> sorted = [];

    if (val.isEmpty) {
      sorted = tools;
    } else {
      sorted = sortedTools
          .where(
            (e) =>
                e.category!.contains(val) ||
                e.title!.toLowerCase().contains(val.toLowerCase()),
          )
          .toList();
    }
    setState(() {
      tools = sorted;
    });
    print(tools);
  }
}

class _AppCard extends StatelessWidget {
  final String name;
  final String image;
  final List<String> category;

  const _AppCard({
    required this.name,
    required this.image,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 0.2, color: Colors.black54),
        // image: DecorationImage(image: AssetImage("assets/images/tools_bg.png"),fit: BoxFit.cover,),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFF8F5Fa),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 🖼 Logo
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              // child: Image.asset(image, height: 90, width: 91),
              child: Image.network(image, height: 80, width: 91),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // 📌 Category
          ...category.map(
            (e) => SizedBox(
              width: 80,
              child: Text(
                e,
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,

                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            width: 100,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(120),
              image: DecorationImage(
                image: AssetImage("assets/images/tools_bg.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (int x) => Container(
                  width: 4,
                  height: 4,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF141B34),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
