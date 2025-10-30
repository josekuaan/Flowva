import 'package:flutter/material.dart';

mixin UIToolMixin {
  void showMessage(String message,
      BuildContext context, {
        Color color = Colors.red,
        styleColor = Colors.white,
        bool status = false,
      }) {
    final snackBar = SnackBar(
      content: SizedBox(
        child: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 4),
            SizedBox(
              width: 250,
              child: Text(
                message,
                style: TextStyle(color: styleColor),
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      margin: EdgeInsets.only(
          bottom: 40,
          right: 20,
          left: 20),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}