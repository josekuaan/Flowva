import 'package:flowva/features/dashboard/discover/presentation/pages/discover.dart';
import 'package:flowva/features/dashboard/earn/presentation/pages/earn_screen.dart';
import 'package:flowva/features/dashboard/home/home_page.dart';
import 'package:flowva/features/dashboard/library/presentation/pages/library.dart';
import 'package:flowva/features/dashboard/profile/presentation/pages/profile_page.dart';
import 'package:flowva/features/dashboard/quest/quest.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class BottomNavBar extends StatefulWidget {
  BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(//,DiscoverScreen(),LibraryScreen(),
        body: Center(child: <Widget>[FlowvaHomePage(),QuestPage(),RewardScreen()].elementAt(currentIndex)),

        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: Color(0xFFA5A5A5).withOpacity(0.3), // Outline color
                width: 0.5, // Thickness
              ),
            ),
          ),

          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.black,
            currentIndex: currentIndex,
            selectedLabelStyle: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFFF2B2B2B),
            ),
            unselectedLabelStyle: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFFA5A5A5),
            ),
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: currentIndex == 0
                    ? Image.asset("assets/images/home.png")
                    :  Image.asset("assets/images/home_stroke.png"),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon:currentIndex == 1? Image.asset("assets/images/dis.png"): HugeIcon(
                  icon: HugeIcons.strokeRoundedCompass,
                  color: currentIndex == 1 ? Colors.black : Colors.grey,
                  size: 24.0,
                  strokeWidth: 2.5, // Custom stroke width
                ),
                label: "Discover",
              ),
              BottomNavigationBarItem(
                icon:currentIndex == 2? Image.asset("assets/images/lib_filled.png"):HugeIcon(
                  icon: HugeIcons.strokeRoundedLibrary,
                  color: currentIndex == 2 ? Colors.black : Colors.grey,
                  size: 24.0,
                  strokeWidth: 2.5, // Custom stroke width
                ),

                label: "Library",
              ),
              BottomNavigationBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedCoins01,
                  color: currentIndex == 3 ? Colors.black : Colors.grey,
                  size: 24.0,
                  strokeWidth: 2.5, // Custom stroke width
                ),
                label: "Earn",
              ),

            ],
          ),
        ),
      ),
    );
  }

  Future<bool> _onWillPop() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Are you sure?'),
            content: Text('Do you want to exit this app'),
            actions: <Widget>[
              TextButton(
                onPressed: () =>
                    Navigator.of(context).pop(false), //<-- SEE HERE
                child: new Text('No'),
              ),
              TextButton(
                onPressed: () {
                  // Navigator.of(context).pop(true);
                }, // <-- SEE HERE
                child: new Text('Yes'),
              ),
            ],
          ),
        )) ??
        false;
  }
}

