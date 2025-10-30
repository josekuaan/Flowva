import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/add_stack.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/add_tool_widget.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/remove_tool_widget.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/track_widget.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/view_stack.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  // bool isSelected=false;
  final _pageController = PageController(initialPage: 0);
  int currentPage = 0;
  int selectedIndex = 0;
  int selectedIndex2 = 0;
  final stacks = [
    {
      "title": "Design Stack",
      "icons": [
        "assets/images/figmab.png",
        "assets/images/canvasb.png",
        "assets/images/framerb.png",
        "assets/images/splineb.png",
        "assets/images/notionb.png",
      ],
    },
    {
      "title": "AI Stack",
      "icons": [
        "assets/images/figmab.png",
        "assets/images/canvasb.png",
        "assets/images/framerb.png",
        "assets/images/spline.png",
        "assets/images/notionb.png",
      ],
    },
    {
      "title": "Productivity Stack",
      "icons": [
        "assets/images/figmab.png",
        "assets/images/canvasb.png",
        "assets/images/framerb.png",
        "assets/images/spline.png",
        "assets/images/notionb.png",
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ["Tools", "Stacks", "Subscriptions"];
    final tab2 = ["All", "Favorite", "Recent"];

    final apps = [
      {
        "name": "Figma \nThe Collabora…",
        "category": "Design",
        "image": "assets/images/figmab.png",
      },
      {
        "name": "ChatGPTAI \nat your fing...",
        "category": "Productivity",
        "image": "assets/images/chatb.png",
      },
      {
        "name": "Notion \nThe AI worksp…",
        "category": "Productivity",
        "image": "assets/images/notionb.png",
      },
      {
        "name": "Slack \nWork Manage…",
        "category": "Productivity",
        "image": "assets/images/sb.png",
      },
      {
        "name": "Zoom \nmeeting build…",
        "category": "Productivity",
        "image": "assets/images/zoomb.png",
      },
      {
        "name": "Github \nBuild & Ship…",
        "category": "Productivity",
        "image": "assets/images/githubb.png",
      },
      {
        "name": "Spline \n3D Design tool",
        "category": "Design",
        "image": "assets/images/splineb.png",
      },
      {
        "name": "Framer \nCreate a profe…",
        "category": "Design",
        "image": "assets/images/framerb.png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔍 Search Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "My Library",
                    style: GoogleFonts.manrope(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      HugeIcon(
                        icon: HugeIcons.strokeRoundedSearch01,
                        color: Color(0xFF141B34),
                        size: 25.0,
                        strokeWidth: 2, // Custom stroke width
                      ),
                      SizedBox(width: 18),
                      GestureDetector(
                        onTap: () {
                         if(selectedIndex==0){
                           showModalBottomSheet(
                             context: context,
                             isScrollControlled: true,
                             barrierColor: Colors.transparent,
                             backgroundColor: Colors.transparent,
                             // important for blur
                             builder: (_) => const AddToolSheet(),
                           );
                         }else{
                           showModalBottomSheet(
                             context: context,
                             isScrollControlled: true,
                             barrierColor: Colors.transparent,
                             backgroundColor: Colors.transparent,
                             // important for blur
                             builder: (_) => const AddTechStackPage(),
                           );
                         }
                        },
                        child: Icon(
                          Icons.add_circle_rounded,
                          size: 30,
                          color: Color(0xFF141B34),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              // 🔖 Tabs
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(width: 0.2, color: Colors.black54),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      itemCount: tabs.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 4),
                      itemBuilder: (context, index) {
                        final isSelected = selectedIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() => selectedIndex = index);
                            _pageController.jumpToPage(index);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),

                            // margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: 120,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              image: isSelected
                                  ? DecorationImage(
                                      image: AssetImage(
                                        "assets/images/t_button.png",
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(40),
                              // boxShadow: isSelected
                              //     ? [
                              //   BoxShadow(
                              //     color: Colors.black.withOpacity(0.08),
                              //     blurRadius: 6,
                              //     offset: const Offset(0, 2),
                              //   )
                              // ]
                              //     : [],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (tabs[index] == "Subscriptions")
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Text(
                                        "Subscriptions",
                                        style: GoogleFonts.manrope(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? Colors.black
                                              : Colors.black87,
                                        ),
                                      ),
                                      Positioned(
                                        top: -4,
                                        right: -2,
                                        child: Container(
                                          width: 6,
                                          height: 6,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Text(
                                    tabs[index],
                                    style: GoogleFonts.manrope(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.black87,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: PageView(
                  controller: _pageController,

                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  children: [
                    // 🟦 App Cards Grid
                    Column(
                      children: [
                        // 🔖 Tabs
                        Container(
                          height: 45,
                          child: Row(
                            children: [
                              ListView.separated(
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                ),
                                itemCount: tab2.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (context, index) {
                                  final isSelected2 = selectedIndex2 == index;
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() => selectedIndex2 = index);
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),

                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected2
                                            ? Color(0xFFF1F1F1)
                                            : null,
                                        borderRadius: BorderRadius.circular(
                                          120,
                                        ),
                                        border: isSelected2
                                            ? Border.all(
                                                width: 0.2,
                                                color: Colors.black.withOpacity(
                                                  0.6,
                                                ),
                                              )
                                            : null,
                                      ),
                                      child: Center(
                                        child: Text(
                                          tab2[index],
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

                        const SizedBox(height: 20),
                        Expanded(
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3, // 3 per row
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.55, // adjust height
                                ),
                            itemCount: apps.length,
                            itemBuilder: (context, index) {
                              final app = apps[index];
                              return GestureDetector(
                                onTap: () {
                                  // showModalBottomSheet(
                                  //   context: context,
                                  //   isScrollControlled: true,
                                  //   barrierColor: Colors.transparent,
                                  //   backgroundColor: Colors.transparent,
                                  //   // important for blur
                                  //   builder: (_) => RemoveToolSheet(
                                  //     name: app["name"]!,
                                  //     image: app["image"]!,
                                  //   ),
                                  // );
                                },
                                child: _AppCard(
                                  name: app["name"]!,
                                  category: app["category"]!,
                                  image: app["image"]!,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                   Column(
                     children: [
                       Container(
                         height: 45,
                         child: Row(
                           children: [
                             ListView.separated(
                               scrollDirection: Axis.horizontal,
                               shrinkWrap: true,
                               padding: const EdgeInsets.symmetric(
                                 vertical: 5,
                               ),
                               itemCount: tab2.length,
                               separatorBuilder: (_, __) =>
                               const SizedBox(width: 10),
                               itemBuilder: (context, index) {
                                 final isSelected2 = selectedIndex2 == index;
                                 return GestureDetector(
                                   onTap: () {
                                     setState(() => selectedIndex2 = index);
                                   },
                                   child: AnimatedContainer(
                                     duration: const Duration(
                                       milliseconds: 300,
                                     ),

                                     padding: const EdgeInsets.symmetric(
                                       horizontal: 12,
                                       vertical: 6,
                                     ),
                                     decoration: BoxDecoration(
                                       color: isSelected2
                                           ? Color(0xFFF1F1F1)
                                           : null,
                                       borderRadius: BorderRadius.circular(
                                         120,
                                       ),
                                       border: isSelected2
                                           ? Border.all(
                                         width: 0.2,
                                         color: Colors.black.withOpacity(
                                           0.6,
                                         ),
                                       )
                                           : null,
                                     ),
                                     child: Center(
                                       child: Text(
                                         tab2[index],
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
                       const SizedBox(height: 20),
                       Expanded(
                         child: GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3, // 2 columns
                                    mainAxisSpacing: 16,
                                    crossAxisSpacing: 16,
                                    childAspectRatio: 0.65, // card proportions
                                  ),
                              itemCount: stacks.length * 2,
                              // repeating to show multiple rows
                              itemBuilder: (context, index) {
                                Map<String,dynamic> stack = stacks[index % stacks.length];
                                return _buildStackCard(
                                  context,
                                 stack["title"],
                                  stack["icons"],
                                );
                              },
                            ),
                       ),
                     ],
                   ),


                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: true
                          ? [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 150,
                                    width: 175,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFD7D7),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        width: 0.2,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Image.asset("assets/images/switch.png"),
                                        SizedBox(height: 10),
                                        Text(
                                          "2",
                                          style: GoogleFonts.manrope(
                                            fontSize: 36,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Active Subscriptions",
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    height: 150,
                                    width: 175,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFECD6FF).withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        width: 0.2,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Image.asset(
                                          "assets/images/3d_bell.png",
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "0",
                                          style: GoogleFonts.manrope(
                                            fontSize: 36,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Active Subscriptions",
                                          style: GoogleFonts.manrope(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Expanded(
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 3, // 3 per row
                                        crossAxisSpacing: 12,
                                        mainAxisSpacing: 12,
                                        childAspectRatio: 0.55, // adjust height
                                      ),
                                  itemCount: apps.length,
                                  itemBuilder: (context, index) {
                                    final app = apps[index];
                                    return GestureDetector(
                                      onTap: () {
                                        // showModalBottomSheet(
                                        //   context: context,
                                        //   isScrollControlled: true,
                                        //   barrierColor: Colors.transparent,
                                        //   backgroundColor: Colors.transparent,
                                        //   // important for blur
                                        //   builder: (_) => RemoveToolSheet(
                                        //     name: app["name"]!,
                                        //     image: app["image"]!,
                                        //   ),
                                        // );
                                      },
                                      child: _AppCard(
                                        name: app["name"]!,
                                        category: app["category"]!,
                                        image: app["image"]!,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ]
                          : [
                              HugeIcon(icon: HugeIcons.strokeRoundedPackageAdd),
                              SizedBox(height: 20),
                              Text(
                                "No subscriptions yet",
                                style: GoogleFonts.manrope(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "You haven't added any subscriptions yet. Track your recurring payments and manage all your subscriptions in one place.",
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF767676),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 20),
                              GestureDetector(
                                onTap:(){
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    barrierColor: Colors.transparent,
                                    backgroundColor: Colors.transparent, // important for blur
                                    builder: (_) =>  TrackWidget(),
                                  );
                                },
                                child: Container(
                                  height: 54,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    border: Border.all(
                                      width: 0.2,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add),
                                      Text(
                                        "Add Subscription",
                                        style: GoogleFonts.manrope(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildStackCard(BuildContext ctx, String title, List<String> icons) {
  return GestureDetector(
    onTap: ()=>showDialog(
      context: ctx,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (_) => const ViewStack(),
    ),
    child: Stack(
      children: [
        Positioned.fill(child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/images/pop_bg2.png',
            fit: BoxFit.cover,
          ),
        ),),
        Container(
          decoration: BoxDecoration(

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
          padding: const EdgeInsets.only(left: 10,top: 16,right: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Grid of icons
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(8),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFFFFF).withOpacity(0.5),
                    border: Border.all(width: 0.08, color: Colors.black45),
                  ),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: icons.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // up to 3 icons per row
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemBuilder: (context, i) {
                      return Container(

                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(8),

                        ),
                        child: Image.asset(icons[i], fit: BoxFit.contain),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Title
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              // Button
              FlowvaButton.mediumBlackButton(
                name: "View Stack",
                icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowRight02,color: Colors.white,size: 15,),
                apply: (){}
              ),
              // Container(
              //   width: double.infinity,
              //   padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(30),
              //     gradient: const LinearGradient(
              //       colors: [Colors.black87, Colors.black54],
              //       begin: Alignment.topLeft,
              //       end: Alignment.bottomRight,
              //     ),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.black.withOpacity(0.15),
              //         blurRadius: 6,
              //         offset: const Offset(0, 3),
              //       ),
              //     ],
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: const [
              //       Text(
              //         "View Stack",
              //         style: TextStyle(
              //           color: Colors.white,
              //           fontWeight: FontWeight.w600,
              //         ),
              //       ),
              //       SizedBox(width: 4),
              //       Icon(Icons.arrow_forward, color: Colors.white, size: 18),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _AppCard extends StatelessWidget {
  final String name;
  final String category;
  final String image;

  const _AppCard({
    required this.name,
    required this.category,
    required this.image,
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
            padding: const EdgeInsets.only(top: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image, height: 90, width: 91),
            ),
          ),

          // 📝 App Name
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
          Text(
            category,
            style: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Color(0xFFA5A5A5),
            ),
          ),

          const SizedBox(height: 10),

          // ↗ Arrow
          Container(
            width: 100,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(120),
              border: Border.all(width: 0.15, color: Colors.black54),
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
