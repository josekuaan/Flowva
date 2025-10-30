import 'package:flutter/material.dart';

class FlowvaAppBar {
  static PreferredSizeWidget plain(BuildContext context,
      {String title = '', Function? apply}) {
    return AppBar(
      title: Text(title,
          style: TextStyle(
              color: Color(0X101010),
              fontSize: 17,
              fontWeight: FontWeight.w600)),
      backgroundColor: Colors.white,
      elevation: 0,
      leadingWidth: 60,
      centerTitle: true,
      leading: Container(
        width: 5,
        height: 5,
        margin: const EdgeInsets.only(left: 10),
        padding: const EdgeInsets.all(8),
        child: SizedBox(
            child: CircleAvatar(
                backgroundColor: Color(0xffF5F5F5),
                child: IconButton(
                    onPressed: () => {
                      if (apply != null) apply() else Navigator.pop(context)
                    },
                    icon: const Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 16,
                        ))))),
      ),
    );
  }

  static PreferredSizeWidget plainWithTrail(BuildContext context,
      {String? trailText,
        String title = '',
        Widget? trailWidget,
        Function? apply,
        Color color = Colors.white,
        Color titleColor = const Color(0xff092C4C),
        Function? tailFunction}) {
    return AppBar(
      title: Text(title,
          style: TextStyle(
              color: titleColor, fontSize: 17, fontWeight: FontWeight.w600)),
      backgroundColor: color,
      elevation: 0,
      leadingWidth: 60,
      centerTitle: true,
      leading: Container(
        width: 5,
        height: 5,
        margin: const EdgeInsets.only(left: 10),
        padding: const EdgeInsets.all(8),
        child: SizedBox(
            child: CircleAvatar(
                backgroundColor: Color(0xffF5F5F5),
                child: IconButton(
                    onPressed: () => {
                      if (apply != null) apply() else Navigator.pop(context)
                    },
                    icon: const Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 16,
                        ))))),
      ),
      actions: [
        trailText != null
            ? InkWell(
          borderRadius: BorderRadius.circular(50),
          child: Center(
              widthFactor: 2,
              child: Text(
                  textAlign: TextAlign.center,
                  trailText,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ))),
          onTap: () {
            if (tailFunction != null) tailFunction();
          },
        )
            : trailWidget == null
            ? Container()
            : trailWidget
      ],
    );
  }
}
