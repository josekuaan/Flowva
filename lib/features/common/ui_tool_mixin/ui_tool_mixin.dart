import 'package:flutter/material.dart';

mixin UIToolMixin {
  void showMessage(
    String message,
    BuildContext context, {
    bool status = false,
    Widget? icon,
  }) {
    final snackBar = SnackBar(
      content: Container(
        height: 100,
        width: 200,
        color: Colors.black.withOpacity(0.02),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ?? Container(),
            Text(
              message,
              softWrap: true,
              // overflow: TextOverflow.ellipsis,
              // maxLines: 2,
            ),
          ],
        ),
      ),
      backgroundColor: Colors.black.withOpacity(0.02),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      margin: EdgeInsets.only(bottom: 100, right: 20, left: 20),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void showLoading(BuildContext ctx, {String title = ''}) {
    showDialog(
      context: ctx,
      builder: (context) => Container(
        color: Colors.black26,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: CircularProgressIndicator()),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                color: Colors.white,
                fontFamily: "SourceSanPro",
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void showMessage(String message, BuildContext context,
  //         {Color color = Colors.red,
  //         styleColor = Colors.white,
  //         bool status = false}) =>
  //     Flushbar(
  //       icon: Icon(Icons.check_circle, color: status ? blueRibbon : styleColor),
  //       messageText: SizedBox(
  //         width: 220,
  //         // height: 20,
  //         child: Text(
  //           message,
  //           style: TextStyle(color: styleColor),
  //           overflow: TextOverflow.ellipsis,
  //         ),
  //       ),
  //       padding: EdgeInsets.symmetric(vertical: 0),
  //       backgroundColor: color,
  //       duration: Duration(seconds: 5),
  //       boxShadows: [
  //         BoxShadow(
  //           color: Colors.grey.withOpacity(0.5),
  //           spreadRadius: 5,
  //           blurRadius: 7,
  //           offset: Offset(0, 3), // changes position of shadow
  //         )
  //       ],
  //       margin: EdgeInsets.fromLTRB(20, 50, 20, 30),
  //       flushbarPosition: FlushbarPosition.TOP,
  //     )..show(context);


}

