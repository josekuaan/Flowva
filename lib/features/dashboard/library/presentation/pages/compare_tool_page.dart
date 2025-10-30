import 'package:flowva/features/dashboard/library/data/models/compare_tools_response.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class CompareToolsPage extends StatefulWidget {
   CompareToolsPage(  {Key? key,required this.compareToolsResponse}) : super(key: key);
  final CompareToolsResponse compareToolsResponse;
  @override
  State<CompareToolsPage> createState() => _CompareToolsPageState();
}

class _CompareToolsPageState extends State<CompareToolsPage> {
  int selectedTab = 0;
  final PageController _pageController = PageController(initialPage: 0);

  int currentPage = 0;
  final tabs = ["Overview", "Features", "Final Verdict"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Compare tools",
          style: GoogleFonts.manrope(
            fontWeight: FontWeight.w600,
            color: Colors.black,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft02),
          onPressed: ()=>Navigator.pop(context),
        ),
        actions: const [
          HugeIcon(icon: HugeIcons.strokeRoundedShare03),
          SizedBox(width: 12),
        ],
      ),

      body: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 2),

          // 🔹 Tabs
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),

            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(tabs.length, (index) {
                final isActive = index == selectedTab;
                return GestureDetector(
                  onTap: ()  {

                    setState(() => selectedTab = index);
                    _pageController.jumpToPage(index);
                    },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: isActive ? Color(0xFFF9F9F9) : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isActive
                            ? const Color(0xFFF1F1F1)
                            : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      tabs[index],
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600,
                        color: isActive
                            ? const Color(0xFF9013FE)
                            : Colors.black.withOpacity(0.5),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 4),
      Expanded(
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          children: [Overview(compareToolsResponse:widget.compareToolsResponse),
            Feature(compareToolsResponse:widget.compareToolsResponse), Verdict(compareToolsResponse:widget.compareToolsResponse)],
        ),
      )
          // 🔹 Comparison Table

        ],
      ),
    );
  }

  TableRow _buildHeaderRow() {
    return TableRow(
      decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
      children: [
        const SizedBox(height: 16,), // Empty left cell
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/figmab.png', height: 91),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/framerb.png', height: 91),
          ),
        ),
      ],
    );
  }

  TableRow _buildRow({
    required int index,
    required Widget label,
    required Widget value1,
    required Widget value2,
  }) {
    final bool isEven = index % 2 == 0;
    return TableRow(
      decoration: BoxDecoration(
        color: isEven ? Colors.white : Color(0xFFF9F9F9),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: label
        ),
          Padding(padding: const EdgeInsets.all(12), child: value1),
        Padding(padding: const EdgeInsets.all(12), child: value2),
      ],
    );
  }
}

class Overview extends StatelessWidget{
  CompareToolsResponse compareToolsResponse;
  Overview({required this.compareToolsResponse});

  TableRow _buildHeaderRow() {
    return TableRow(
      decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
      children: [
        const SizedBox(height: 16,), // Empty left cell
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/figmab.png', height: 91),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/framerb.png', height: 91),
          ),
        ),
      ],
    );
  }
  TableRow _buildRow({
    required int index,
    required Widget label,
    required Widget value1,
    required Widget value2,
  }) {
    final bool isEven = index % 2 == 0;
    return TableRow(
      decoration: BoxDecoration(
        color: isEven ? Colors.white : Color(0xFFF9F9F9),
      ),
      children: [
        Padding(
            padding: const EdgeInsets.all(12),
            child: label
        ),
        Padding(padding: const EdgeInsets.all(12), child: value1),
        Padding(padding: const EdgeInsets.all(12), child: value2),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(
     child: Container(
       // margin: const EdgeInsets.symmetric(horizontal: 16),
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(16),
         boxShadow: [
           BoxShadow(
             color: Colors.black.withOpacity(0.05),
             blurRadius: 6,
             offset: const Offset(0, 3),
           ),
         ],
       ),
       child: Table(
         border: TableBorder.symmetric(
           inside: BorderSide(
             color: Colors.grey.withOpacity(0.2),
             width: 0.5,
           ),
         ),
         columnWidths: const {
           0: FlexColumnWidth(2),
           1: FlexColumnWidth(3),
           2: FlexColumnWidth(3),
         },
         children:

         [

           _buildHeaderRow(),
           // ...widget.compareToolsResponse.tools!.map((e){
           //   var index=0;
           //   index =index+1;
           //   final bool isEven = index % 2 == 0;
           //  return  TableRow(
           //     decoration: BoxDecoration(
           //       color: isEven ? Colors.white : Color(0xFFF9F9F9),
           //     ),
           //     children: [
           //       Padding(
           //           padding: const EdgeInsets.all(12),
           //           child: Text(
           //             "Number of Users",
           //             style: GoogleFonts.manrope(
           //               fontWeight: FontWeight.w600,
           //               color: Colors.black,
           //               fontSize: 12,
           //             ),
           //           ),
           //       ),
           //       Padding(padding: const EdgeInsets.all(12), child:  SizedBox(
           //
           //         height: 50,
           //         child: Row(
           //           mainAxisAlignment: MainAxisAlignment.center,
           //           crossAxisAlignment: CrossAxisAlignment.center,
           //           children: [
           //             // Image.asset("assets/images/user.png"),
           //             Flexible(
           //               child: Text(
           //                 e.overview!,
           //                 style: GoogleFonts.manrope(
           //                   fontWeight: FontWeight.w500,
           //                   color: Colors.black,
           //                   fontSize: 12,
           //                 ),
           //
           //               ),
           //             ),
           //           ],
           //         ),
           //       )),
           //       Padding(padding: const EdgeInsets.all(12), child: SizedBox(
           //         height: 50,
           //         child: Row(
           //           mainAxisAlignment: MainAxisAlignment.center,
           //           crossAxisAlignment: CrossAxisAlignment.center,
           //           children: [
           //             Image.asset("assets/images/user.png"),
           //             Text(
           //               "  674 Users",
           //               style: GoogleFonts.manrope(
           //                 fontWeight: FontWeight.w500,
           //                 color: Colors.black,
           //                 fontSize: 12,
           //               ),
           //             ),
           //           ],
           //         ),
           //       )),
           //     ],
           //   );
           // }),
           // _buildRow(
           //   index: 0,
           //   label: Text(
           //     "Number of Users",
           //     style: GoogleFonts.manrope(
           //       fontWeight: FontWeight.w600,
           //       color: Colors.black,
           //       fontSize: 12,
           //     ),
           //   ),
           //   value1: SizedBox(
           //
           //     height: 50,
           //     child: Row(
           //       mainAxisAlignment: MainAxisAlignment.center,
           //       crossAxisAlignment: CrossAxisAlignment.center,
           //       children: [
           //         Image.asset("assets/images/user.png"),
           //         Text(
           //           "  674 Users",
           //           style: GoogleFonts.manrope(
           //             fontWeight: FontWeight.w500,
           //             color: Colors.black,
           //             fontSize: 12,
           //           ),
           //
           //         ),
           //       ],
           //     ),
           //   ),
           //   value2: SizedBox(
           //     height: 50,
           //     child: Row(
           //       mainAxisAlignment: MainAxisAlignment.center,
           //       crossAxisAlignment: CrossAxisAlignment.center,
           //       children: [
           //         Image.asset("assets/images/user.png"),
           //         Text(
           //           "  674 Users",
           //           style: GoogleFonts.manrope(
           //             fontWeight: FontWeight.w500,
           //             color: Colors.black,
           //             fontSize: 12,
           //           ),
           //         ),
           //       ],
           //     ),
           //   ),
           // ),
           _buildRow(
             index: 1,
             label: Padding(
               padding: EdgeInsets.only(top: 20),
               child: Text(
                 "Rating",
                 style: GoogleFonts.manrope(
                   fontWeight: FontWeight.w600,
                   color: Colors.black,
                   fontSize: 12,
                 ),
               ),
             ),
             value1: SizedBox(
               height: 50,
               child: Row(
                 children: [
                   Row(
                     children: [
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                     ],
                   ),
                   Text(
                     " 4.5",
                     style: GoogleFonts.manrope(
                       fontWeight: FontWeight.w500,
                       color: Colors.black,
                       fontSize: 12,
                     ),
                   ),
                 ],
               ),
             ),
             value2: SizedBox(
               height: 50,
               child: Row(
                 children: [
                   Row(
                     children: [
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                     ],
                   ),
                   Text(
                     " 4.3",
                     style: GoogleFonts.manrope(
                       fontWeight: FontWeight.w500,
                       color: Colors.black,
                       fontSize: 12,
                     ),
                   ),
                 ],
               ),
             ),
           ),
           _buildRow(
             index: 2,
             label:Text(
               "Overview",
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w600,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value1: Text(
               compareToolsResponse.tools![0].overview!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),

             value2: Text(
               compareToolsResponse.tools![1].overview!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
           ),
           _buildRow(
             index: 3,
             label:Text(
               compareToolsResponse.featureMatrix![0].feature!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w600,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value1: Text(
               compareToolsResponse.tools![0].bestFor!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value2: Text(
               compareToolsResponse.tools![0].bestFor!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
           ),
         ],
       ),
     ),
   );
  }
}
class Feature extends StatelessWidget{
  CompareToolsResponse compareToolsResponse;
  Feature({required this.compareToolsResponse});

  TableRow _buildHeaderRow() {
    return TableRow(
      decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
      children: [
        const SizedBox(height: 16,), // Empty left cell
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/figmab.png', height: 91),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/framerb.png', height: 91),
          ),
        ),
      ],
    );
  }
  TableRow _buildRow({
    required int index,
    required Widget label,
    required Widget value1,
    required Widget value2,
  }) {
    final bool isEven = index % 2 == 0;
    return TableRow(
      decoration: BoxDecoration(
        color: isEven ? Colors.white : Color(0xFFF9F9F9),
      ),
      children: [
        Padding(
            padding: const EdgeInsets.all(12),
            child: label
        ),
        Padding(padding: const EdgeInsets.all(12), child: value1),
        Padding(padding: const EdgeInsets.all(12), child: value2),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(
     child: Container(
       // margin: const EdgeInsets.symmetric(horizontal: 16),
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(16),
         boxShadow: [
           BoxShadow(
             color: Colors.black.withOpacity(0.05),
             blurRadius: 6,
             offset: const Offset(0, 3),
           ),
         ],
       ),
       child: Table(
         border: TableBorder.symmetric(
           inside: BorderSide(
             color: Colors.grey.withOpacity(0.2),
             width: 0.5,
           ),
         ),
         columnWidths: const {
           0: FlexColumnWidth(2),
           1: FlexColumnWidth(3),
           2: FlexColumnWidth(3),
         },
         children:

         [

           _buildHeaderRow(),
           ...compareToolsResponse.featureMatrix!.map((e){
             var index=0;
             index =index+1;
             final bool isEven = index % 2 == 0;
            return  TableRow(
               decoration: BoxDecoration(
                 color: isEven ? Colors.white : Color(0xFFF9F9F9),
               ),
               children: [
                 Padding(
                     padding: const EdgeInsets.all(12),
                     child: Text(
                       e.feature!,
                       style: GoogleFonts.manrope(
                         fontWeight: FontWeight.w600,
                         color: Colors.black,
                         fontSize: 12,
                       ),
                     ),
                 ),
                 Padding(padding: const EdgeInsets.all(12), child:  SizedBox(

                   height: 50,
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       // Image.asset("assets/images/user.png"),
                       Flexible(
                         child: Text(
                           e.name!,
                           style: GoogleFonts.manrope(
                             fontWeight: FontWeight.w500,
                             color: Colors.black,
                             fontSize: 12,
                           ),

                         ),
                       ),
                     ],
                   ),
                 )),
                 Padding(padding: const EdgeInsets.all(12), child: SizedBox(
                   height: 50,
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       Image.asset("assets/images/user.png"),
                       Text(
                         "  674 Users",
                         style: GoogleFonts.manrope(
                           fontWeight: FontWeight.w500,
                           color: Colors.black,
                           fontSize: 12,
                         ),
                       ),
                     ],
                   ),
                 )),
               ],
             );
           }),



         ],
       ),
     ),
   );
  }
}
class Verdict extends StatelessWidget{
  CompareToolsResponse compareToolsResponse;
  Verdict({required this.compareToolsResponse});

  TableRow _buildHeaderRow() {
    return TableRow(
      decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
      children: [
        const SizedBox(height: 16,), // Empty left cell
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/figmab.png', height: 91),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Image.asset('assets/images/framerb.png', height: 91),
          ),
        ),
      ],
    );
  }
  TableRow _buildRow({
    required int index,
    required Widget label,
    required Widget value1,
    required Widget value2,
  }) {
    final bool isEven = index % 2 == 0;
    return TableRow(
      decoration: BoxDecoration(
        color: isEven ? Colors.white : Color(0xFFF9F9F9),
      ),
      children: [
        Padding(
            padding: const EdgeInsets.all(12),
            child: label
        ),
        Padding(padding: const EdgeInsets.all(12), child: value1),
        Padding(padding: const EdgeInsets.all(12), child: value2),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(
     child: Container(
       // margin: const EdgeInsets.symmetric(horizontal: 16),
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(16),
         boxShadow: [
           BoxShadow(
             color: Colors.black.withOpacity(0.05),
             blurRadius: 6,
             offset: const Offset(0, 3),
           ),
         ],
       ),
       child: Table(
         border: TableBorder.symmetric(
           inside: BorderSide(
             color: Colors.grey.withOpacity(0.2),
             width: 0.5,
           ),
         ),
         columnWidths: const {
           0: FlexColumnWidth(2),
           1: FlexColumnWidth(3),
           2: FlexColumnWidth(3),
         },
         children:

         [

           _buildHeaderRow(),
           // ...widget.compareToolsResponse.tools!.map((e){
           //   var index=0;
           //   index =index+1;
           //   final bool isEven = index % 2 == 0;
           //  return  TableRow(
           //     decoration: BoxDecoration(
           //       color: isEven ? Colors.white : Color(0xFFF9F9F9),
           //     ),
           //     children: [
           //       Padding(
           //           padding: const EdgeInsets.all(12),
           //           child: Text(
           //             "Number of Users",
           //             style: GoogleFonts.manrope(
           //               fontWeight: FontWeight.w600,
           //               color: Colors.black,
           //               fontSize: 12,
           //             ),
           //           ),
           //       ),
           //       Padding(padding: const EdgeInsets.all(12), child:  SizedBox(
           //
           //         height: 50,
           //         child: Row(
           //           mainAxisAlignment: MainAxisAlignment.center,
           //           crossAxisAlignment: CrossAxisAlignment.center,
           //           children: [
           //             // Image.asset("assets/images/user.png"),
           //             Flexible(
           //               child: Text(
           //                 e.overview!,
           //                 style: GoogleFonts.manrope(
           //                   fontWeight: FontWeight.w500,
           //                   color: Colors.black,
           //                   fontSize: 12,
           //                 ),
           //
           //               ),
           //             ),
           //           ],
           //         ),
           //       )),
           //       Padding(padding: const EdgeInsets.all(12), child: SizedBox(
           //         height: 50,
           //         child: Row(
           //           mainAxisAlignment: MainAxisAlignment.center,
           //           crossAxisAlignment: CrossAxisAlignment.center,
           //           children: [
           //             Image.asset("assets/images/user.png"),
           //             Text(
           //               "  674 Users",
           //               style: GoogleFonts.manrope(
           //                 fontWeight: FontWeight.w500,
           //                 color: Colors.black,
           //                 fontSize: 12,
           //               ),
           //             ),
           //           ],
           //         ),
           //       )),
           //     ],
           //   );
           // }),
           // _buildRow(
           //   index: 0,
           //   label: Text(
           //     "Number of Users",
           //     style: GoogleFonts.manrope(
           //       fontWeight: FontWeight.w600,
           //       color: Colors.black,
           //       fontSize: 12,
           //     ),
           //   ),
           //   value1: SizedBox(
           //
           //     height: 50,
           //     child: Row(
           //       mainAxisAlignment: MainAxisAlignment.center,
           //       crossAxisAlignment: CrossAxisAlignment.center,
           //       children: [
           //         Image.asset("assets/images/user.png"),
           //         Text(
           //           "  674 Users",
           //           style: GoogleFonts.manrope(
           //             fontWeight: FontWeight.w500,
           //             color: Colors.black,
           //             fontSize: 12,
           //           ),
           //
           //         ),
           //       ],
           //     ),
           //   ),
           //   value2: SizedBox(
           //     height: 50,
           //     child: Row(
           //       mainAxisAlignment: MainAxisAlignment.center,
           //       crossAxisAlignment: CrossAxisAlignment.center,
           //       children: [
           //         Image.asset("assets/images/user.png"),
           //         Text(
           //           "  674 Users",
           //           style: GoogleFonts.manrope(
           //             fontWeight: FontWeight.w500,
           //             color: Colors.black,
           //             fontSize: 12,
           //           ),
           //         ),
           //       ],
           //     ),
           //   ),
           // ),
           _buildRow(
             index: 1,
             label: Padding(
               padding: EdgeInsets.only(top: 20),
               child: Text(
                 "Rating",
                 style: GoogleFonts.manrope(
                   fontWeight: FontWeight.w600,
                   color: Colors.black,
                   fontSize: 12,
                 ),
               ),
             ),
             value1: SizedBox(
               height: 50,
               child: Row(
                 children: [
                   Row(
                     children: [
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                     ],
                   ),
                   Text(
                     " 4.5",
                     style: GoogleFonts.manrope(
                       fontWeight: FontWeight.w500,
                       color: Colors.black,
                       fontSize: 12,
                     ),
                   ),
                 ],
               ),
             ),
             value2: SizedBox(
               height: 50,
               child: Row(
                 children: [
                   Row(
                     children: [
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                       Icon(Icons.star_rounded, size: 15),
                     ],
                   ),
                   Text(
                     " 4.3",
                     style: GoogleFonts.manrope(
                       fontWeight: FontWeight.w500,
                       color: Colors.black,
                       fontSize: 12,
                     ),
                   ),
                 ],
               ),
             ),
           ),
           _buildRow(
             index: 2,
             label:Text(
               "Overview",
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w600,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value1: Text(
               compareToolsResponse.tools![0].overview!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),

             value2: Text(
               compareToolsResponse.tools![1].overview!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
           ),
           _buildRow(
             index: 3,
             label:Text(
               compareToolsResponse.featureMatrix![0].feature!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w600,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value1: Text(
               compareToolsResponse.tools![0].bestFor!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
             value2: Text(
               compareToolsResponse.featureMatrix![1].name!,
               style: GoogleFonts.manrope(
                 fontWeight: FontWeight.w500,
                 color: Colors.black,
                 fontSize: 12,
               ),
             ),
           ),
         ],
       ),
     ),
   );
  }
}