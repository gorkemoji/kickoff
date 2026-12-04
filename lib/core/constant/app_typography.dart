import 'package:google_fonts/google_fonts.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTypography {
  static TextStyle s10W400 = GoogleFonts.urbanist(fontSize: 10, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s12W400 = GoogleFonts.urbanist(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s14W400 = GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s16W600 = GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s18W600 = GoogleFonts.urbanist(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s20W600 = GoogleFonts.urbanist(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s22W800 = GoogleFonts.urbanist(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary);
  static TextStyle s24W800 = GoogleFonts.urbanist(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary);
  static TextStyle s32WBold = GoogleFonts.urbanist(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textPrimary);
  static TextStyle s36WBold = GoogleFonts.urbanist(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.textPrimary);

  static TextStyle fS12W600 = TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
      fontFamily: 'MrPalkerDadsonCond-DemiBold'
  );

  static TextStyle fS18W600 = TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
      fontFamily: 'MrPalkerDadsonCond-DemiBold'
  );

  static TextStyle fS36W600 = TextStyle(fontSize: 36, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
      fontFamily: 'MrPalkerDadsonCond-DemiBold'
  );

  static TextStyle fS72W600 = TextStyle(fontSize: 72, fontWeight: FontWeight.w600, color: Colors.white,
    fontFamily: 'MrPalkerDadsonCond-DemiBold'
  );
}