import 'package:agrow_fresh/Utils/phoneResponsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import your PhoneResponsive class file here if it's in a separate file
// import 'path/to/phone_responsive.dart';

Widget commonButton({
  required String text,
  required VoidCallback onPressed,
  required PhoneResponsive responsive, // <--- Add this parameter
  bool isOutlined = false,
  double? width,
  double height = 55.0, // Base height (design reference)
}) {
  // Define the color locally
  const Color primaryColor = Color(0xFF8DA336);

  // Define the text style with responsive font size (sp)
  final TextStyle textStyle = GoogleFonts.poppins(
    fontSize: responsive.sp(18), // <--- Responsive Font Size
    fontWeight: FontWeight.bold,
    color: isOutlined ? primaryColor : Colors.white,
  );

  // Define the shape with responsive radius
  final OutlinedBorder shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(
      responsive.w(10),
    ), // <--- Responsive Radius
  );

  return SizedBox(
    // Use responsive width if provided, otherwise responsive infinity (full width)
    width: width != null ? responsive.w(width) : double.infinity,
    // Use responsive height
    height: responsive.h(height), // <--- Responsive Height
    child: isOutlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              // Responsive border width
              side: BorderSide(
                color: primaryColor,
                width: responsive.w(2.5), // <--- Responsive Border Width
              ),
              shape: shape,
              backgroundColor: Colors.white,
            ),
            child: Text(text, style: textStyle),
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              elevation: 0,
              shape: shape,
            ),
            child: Text(text, style: textStyle),
          ),
  );
}
