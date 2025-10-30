import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class SelectToolPage extends StatefulWidget {
  List<Tools> tools = [];


  SelectToolPage({super.key, required this.tools});

  @override
  State<SelectToolPage> createState() => _SelectToolPageState();
}

class _SelectToolPageState extends State<SelectToolPage> {
  List<Tools> sortedTools = [];
  List<Tools> tools = [];
  @override
  void initState() {
    sortedTools=widget.tools;
    tools=widget.tools;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 70),
            InkWell(
              onTap: () => Navigator.of(context).maybePop(),
              customBorder: const CircleBorder(),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                ),
                child: const Icon(Icons.arrow_back, size: 20),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Select a tool',
              style: GoogleFonts.dmSans(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color(0xFF191919),
              ),
            ),
            SizedBox(height: 16,),
            TextField(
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

                hintText: "Search tools",
                hintStyle: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF191919),
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 20,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Color(0xFFCDCDCD),width: 0.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Color(0xFFCDCDCD),width: 0.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Color(0xFFCDCDCD),width: 0.5),
                ),
              ),
            ),
            SizedBox(height: 16,),
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount:tools.length,
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: ()=>Navigator.pop(context,tools[i]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF1F1F1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        children: [
                          Container(
                            child: Image.network(tools[i].iconUrl!, height: 22),
                          ),
                          SizedBox(width: 10),
                          Text(
                            tools[i].title!,
                            style: GoogleFonts.manrope(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF191919),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, i) {
                  return SizedBox(height: 16);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  searchTool(val) {
    List<Tools> sorted = [];

    if (val.isEmpty) {
      sorted = widget.tools;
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
  }


}
