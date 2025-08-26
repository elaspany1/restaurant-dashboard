import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    required this.label,
    required this.icon,
  });
  final String label;
  final Widget icon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          iconColor: Colors.amber,
          suffixIcon: Container(
            height: 40.h,
            width: 59.w,
            decoration: BoxDecoration(
                color: Color(0xFFCE9760),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8.r),
                    bottomLeft: Radius.circular(8.r))),
            child: icon,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          label: Text(label),
          filled: true,
          fillColor: const Color.fromARGB(255, 210, 169, 127),
          contentPadding: EdgeInsets.only(
              top: 14.h, bottom: 14.w, left: 140.w, right: 16.w),
        ));
  }
}
