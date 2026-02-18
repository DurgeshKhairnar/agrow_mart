import 'package:agrow_fresh/Utils/phoneResponsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'path/to/phone_responsive.dart';

Widget commonText({
  required String text, // Changed to required non-nullable for safety
  required PhoneResponsive responsive, // <--- Add this parameter
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  TextAlign? textAlign,
  TextOverflow? overflow,
  int? maxLines,
  double?
  height, // Height in TextStyle is a multiplier, so we usually don't scale it
  TextDecoration? decoration,
}) {
  return Text(
    text,
    textAlign: textAlign,
    overflow: overflow,
    maxLines: maxLines,
    style: GoogleFonts.poppins(
      color: color ?? const Color.fromARGB(255, 15, 18, 5), // Default color
      fontSize: responsive.sp(fontSize ?? 20.0), // <--- Responsive Font Size
      fontWeight: fontWeight ?? FontWeight.w600,
      height: height,
      decoration: decoration,
    ),
  );
}
