





import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class PhoneBox extends StatelessWidget {
   PhoneBox({super.key, required  this.onChanged, required this.validator});
  Function(String v) ?validator;
  Function(String? v)?onChanged;
  @override
  Widget build(BuildContext context) {
    return  IntlPhoneField(
        decoration:  InputDecoration(
          // labelText: 'Phone Number',
          hintText: "Enter Phone Number...",
          
          enabledBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              width: 0.5,
              color: Colors.grey.shade500,
            ),
          ),
          border:OutlineInputBorder(
            borderSide: BorderSide(
              width: 0.5,
              color: Colors.grey.shade500,
            ),),
          contentPadding:
          const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
        ),
        languageCode: "en",
        onChanged: (val) =>onChanged!(val.number),
        onCountryChanged: (country) {
        },
        initialCountryCode: "NG",
        dropdownIconPosition: IconPosition.trailing,
        dropdownIcon: Icon(Icons.keyboard_arrow_down_outlined),
        disableLengthCheck: true,
        validator: (v) =>validator!(v!.number));
  }
}
