import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class ToolCardCarousel extends StatefulWidget {
  const ToolCardCarousel({Key? key}) : super(key: key);

  @override
  State<ToolCardCarousel> createState() => _ToolCardCarouselState();
}

class _ToolCardCarouselState extends State<ToolCardCarousel> {
  final PageController _pageController = PageController(viewportFraction: 1);
  int currentPage = 0;
  final List<String> backgroundImages = [
    'assets/images/top_tool_bg.png',
    'assets/images/top_user_bg.png',
    'assets/images/quote_bg.png',
  ];

  final List<Map<String,dynamic>> data=[
    {
      'title': "Top Tools Spotlight",
      'name':"Reclaim",
      'subtitle':"Reclaim your time. Own your day.",
      'image':"assets/images/reclaim.png",
    },
    {
      'title': "Top User Spotlight",
      'name':"James Martins",
      'subtitle':"Top tools",
      'image':"assets/avatar/2.png",
      'listOfImages':[
        "assets/images/canvas.png",
        "assets/images/framer.png",
        "assets/images/figma.png",
      ]
    },
    {
      'title':"“Progress isn’t always loud, sometimes it’s just steady. Your pace is enough.“"
    }
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // PageView of cards
        Container(
          height: 200,
          width: MediaQuery.of(context).size.width,
          child: PageView.builder(
            controller: _pageController,
            itemCount: data.length, // number of cards
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {

              return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildToolCard(backgroundImages[index],data[index]));
            },
          ),
        ),
        const SizedBox(height: 15),

        // Page Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(
            3, // number of indicators
                (index) => GestureDetector(
              onTap: () {
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 16,
                height: 4,
                decoration: BoxDecoration(
                  color: index == currentPage
                      ? Color(0xFF400387)
                      : Color(0xFF400387).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToolCard(String backgroundImag, Map<String, dynamic> data) {
    print(backgroundImag);
    return Container(
      height: 220,
      width: double.infinity,
      child: Stack(
        children: [
          // SVG background

          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                backgroundImag,
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Card content
          data['image']==null? Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black.withOpacity(0.08))
            ),
            child: Center(
              child: Text(
                data['title'],
                style: GoogleFonts.manrope(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ):
          Padding(
            padding: const EdgeInsets.all(12), // Keep this if you want inner spacing
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['title'],
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        data['image'],
                        height: 85,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            data['name'],
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                data['subtitle'],
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                              data['listOfImages']!=null?
                              SizedBox(
                                height: 28,
                                width: 80, // adjust based on number of avatars
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [

                                    _buildToolIcon(data['listOfImages'][0], 0),
                                    _buildToolIcon(data['listOfImages'][1], 20),
                                    _buildToolIcon(data['listOfImages'][2], 40),
                                  ],
                                ),
                              ):Container(),
                            ],
                          ),
                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10,),
                data['listOfImages']!=null?
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                            height: 40,
                          width: 100,

                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Row(
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/images/cheer.png"),
                                  SizedBox(width: 5,),
                                  Text(
                                    "Cheer",
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                  right: 10,
                                  top: 5,
                                  child: Text("+5 Coins",style: GoogleFonts.manrope(
                                    fontSize: 6,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),))
                            ],
                          )
                        ),
                        Container(
width: 160,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text('10',
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF111111),
                                      ),),
                                    Text('Tools',
                                      style: GoogleFonts.manrope(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF767676),
                                      ),),
                                  ],
                                ),
                                Container(
                                  width: 1, // line thickness
                                  height: 40, // line length
                                  color: Colors.grey[200], // line color
                                ),
                                Column(
                                  children: [
                                    Text('3',
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF111111),
                                      ),),
                                    Text('Stacks',
                                      style: GoogleFonts.manrope(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF767676),
                                      ),),
                                  ],
                                ),
                                Container(

                                  width: 1, // line thickness
                                  height: 40, // line length
                                  color: Colors.grey[200], // line color
                                ),
                                Column(
                                  children: [
                                    Text('100', style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF111111),
                                    ),),
                                    Text('Coins', style: GoogleFonts.manrope(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xFF767676),
                                    ),),
                                  ],
                                )
                              ],
                              )
                          ),

                      ],
                    )
                    :
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          "assets/images/star.svg",
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "4.6 - 2.3k saves",
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            "Security",
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white70,
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedArrowUpRight01,
                        color: Colors.black,
                        size: 20.0,
                        strokeWidth: 2.5, // Custom stroke width
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildToolIcon(String asset, double left) {
    return Positioned(
      left: left,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white, // white border
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 12,
          child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(asset,fit: BoxFit.cover,height: 25,)),
        ),
      ),
    );
  }

}
