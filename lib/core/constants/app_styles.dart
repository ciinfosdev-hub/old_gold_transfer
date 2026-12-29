import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppStyles {
  AppStyles._();

  // ============================================================
  // HEADINGS
  // ============================================================

  static TextStyle get heading1 => GoogleFonts.poppins(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.heading,
  );

  static TextStyle get heading2 => GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get heading3 => GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get heading4 => GoogleFonts.poppins(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  // ============================================================
  // BODY TEXT
  // ============================================================

  static TextStyle get bodyLarge => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  static TextStyle get bodyMedium => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.heading,
  );

  static TextStyle get bodySmall => GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.heading,
  );

  // ============================================================
  // LABELS
  // ============================================================

  static TextStyle get labelLarge => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get labelMedium => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  static TextStyle get labelSmall => GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  // ============================================================
  // SECONDARY TEXT
  // ============================================================

  static TextStyle get secondaryLarge => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  static TextStyle get secondaryMedium => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  static TextStyle get secondarySmall => GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  // ============================================================
  // BUTTONS (dark text on the lavender primary color)
  // ============================================================

  static TextStyle get buttonText => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get buttonTextSmall => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  // ============================================================
  // INPUTS
  // ============================================================

  static TextStyle get inputText => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  static TextStyle get hintText => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  static TextStyle get inputLabel => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  // ============================================================
  // DASHBOARD
  // ============================================================

  static TextStyle get dashboardTitle => GoogleFonts.poppins(
    fontSize: 19.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.heading,
  );

  static TextStyle get dashboardSubtitle => GoogleFonts.poppins(
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  // ============================================================
  // CARD STYLES
  // ============================================================

  /// Label inside action / overview cards
  static TextStyle get cardLabel => GoogleFonts.poppins(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  /// Name in list tiles
  static TextStyle get cardTitle => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get cardSubtitle => GoogleFonts.poppins(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  static TextStyle get cardValue => GoogleFonts.poppins(
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.heading,
  );

  // ============================================================
  // AMOUNTS
  // ============================================================

  static TextStyle get amountLarge => GoogleFonts.poppins(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.heading,
  );

  static TextStyle get amountMedium => GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    color: Appcolors.heading,
  );

  static TextStyle get amountSmall => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  // ============================================================
  // SECTION TITLES
  // ============================================================

  static TextStyle get sectionTitle => GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Appcolors.heading,
  );

  static TextStyle get sectionSubtitle => GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Appcolors.bodytext,
  );

  // ============================================================
  // STATUS
  // ============================================================

  /// Base style for status chips. Use .copyWith(color: ...) per status.
  static TextStyle get statusChip => GoogleFonts.poppins(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.heading,
  );

  // ============================================================
  // FOOTER
  // ============================================================

  static TextStyle get footerText => GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: Appcolors.bodytext,
  );
}