import 'package:agrow_fresh/Core/Constants/app_colors.dart';
import 'package:agrow_fresh/Utils/phoneResponsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // 🔥 NEW
import 'package:google_fonts/google_fonts.dart';

Widget commonTextField({
  required TextEditingController controller,
  required String hintText,
  required PhoneResponsive responsive,

  TextInputType keyboardType = TextInputType.text,
  TextInputAction textInputAction = TextInputAction.next,
  bool obscureText = false,

  int? maxLength,
  bool enableCounter = false, // 🔥 NEW
  int maxLines = 1,

  List<TextInputFormatter>? inputFormatters, // 🔥 NEW

  Widget? prefixIcon,
  Widget? suffixIcon,
  FormFieldValidator<String>? validator,
  ValueChanged<String>? onChanged,
  VoidCallback? onTap,
  bool readOnly = false,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    textInputAction: textInputAction,
    obscureText: obscureText,
    maxLength: maxLength,
    maxLines: maxLines,
    inputFormatters: inputFormatters, // 🔥 NEW
    validator: validator,
    onChanged: onChanged,
    onTap: onTap,
    readOnly: readOnly,

    style: GoogleFonts.poppins(
      fontSize: responsive.sp(16),
      color: AppColors.textPrimary,
    ),

    decoration: InputDecoration(
      hintText: hintText,
      hintStyle: GoogleFonts.poppins(
        fontSize: responsive.sp(14),
        color: AppColors.textSecondary,
      ),

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,

      counterText: enableCounter ? null : "", // 🔥 NEW

      contentPadding: EdgeInsets.symmetric(
        horizontal: responsive.w(16),
        vertical: responsive.h(14),
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(responsive.w(12)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(responsive.w(12)),
        borderSide: const BorderSide(color: AppColors.buttonPrimary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(responsive.w(12)),
        borderSide: const BorderSide(color: AppColors.buttonPrimary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(responsive.w(12)),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
  );
}






















// import 'package:agrow_fresh/Core/Constants/app_colors.dart';
// import 'package:agrow_fresh/Utils/phoneResponsive.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// // import 'path/to/phone_responsive.dart';

// Widget commonTextField({
//   required TextEditingController controller,
//   required String hintText,
//   required PhoneResponsive responsive, // <--- Add this parameter
//   TextInputType keyboardType = TextInputType.text,
//   TextInputAction textInputAction = TextInputAction.next,
//   bool obscureText = false,
//   int? maxLength,
//   int maxLines = 1,
//   Widget? prefixIcon,
//   Widget? suffixIcon,
//   FormFieldValidator<String>? validator,
//   ValueChanged<String>? onChanged,
//   VoidCallback? onTap,
//   bool readOnly = false,
// }) {
//   return TextFormField(
//     controller: controller,
//     keyboardType: keyboardType,
//     textInputAction: textInputAction,
//     obscureText: obscureText,
//     maxLength: maxLength,
//     maxLines: maxLines,
//     validator: validator,
//     onChanged: onChanged,
//     onTap: onTap,
//     readOnly: readOnly,
//     // Add style for the typed text
//     style: GoogleFonts.poppins(
//       fontSize: responsive.sp(16), // Responsive font size
//       color: AppColors.textPrimary,
//     ),
//     decoration: InputDecoration(
//       hintText: hintText,
//       hintStyle: GoogleFonts.poppins(
//         fontSize: responsive.sp(14), // Responsive hint size
//         color: AppColors.textSecondary,
//       ),
//       prefixIcon: prefixIcon,
//       suffixIcon: suffixIcon,
//       counterText: "",
//       contentPadding: EdgeInsets.symmetric(
//         horizontal: responsive.w(16), // Responsive padding
//         vertical: responsive.h(14),
//       ),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(
//           responsive.w(12),
//         ), // Responsive Radius
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(12)),
//         borderSide: const BorderSide(color: AppColors.buttonPrimary),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(12)),
//         borderSide: const BorderSide(
//           color: AppColors.buttonPrimary,
//         ), // Or your olive green
//       ),
//       errorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(12)),
//         borderSide: const BorderSide(color: AppColors.error),
//       ),
//     ),
//   );
// }
