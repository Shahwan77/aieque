import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTypography {
  static const Color _primaryTextColor = Color(0xff356C8A);
  static const Color _secondaryTextColor = Colors.grey;

  static TextStyle mainHead = TextStyle(
      fontSize: 17.sp,
      fontWeight: FontWeight.bold,
      color: _primaryTextColor
  );
  static TextStyle buttonText = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.bold,
      color: Colors.white
  );

  static TextStyle heading1 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.bold, 
    color: _primaryTextColor
  );

  static TextStyle appbarText = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.bold,
      color: Colors.white
  );

  static TextStyle cardValue = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.bold, 
    color: _primaryTextColor
  );

  static TextStyle cardLabel = TextStyle(
    fontSize: 12.sp,
    color: _secondaryTextColor
  );
  
  static TextStyle smallBodyText = TextStyle(
    fontSize: 12.sp,
    color: Colors.black54
  );

  static TextStyle tableheadText = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    color: _primaryTextColor
  );

  static TextStyle cardText = TextStyle(
    fontSize: 10.0.sp,
    color: Colors.black54
  );

  static TextStyle DrawerText = TextStyle(
    fontSize: 15.sp,
    color: Colors.white
  );
}