import 'package:google_fonts/google_fonts.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_font_size.dart';
import 'package:material_ui/material_ui.dart';

class AppTypography {
  static TextStyle s10W400 = GoogleFonts.urbanist(fontSize: AppFontSize.tiny.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s12W400 = GoogleFonts.urbanist(fontSize: AppFontSize.caption.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s14W400 = GoogleFonts.urbanist(fontSize: AppFontSize.body.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s16W600 = GoogleFonts.urbanist(fontSize: AppFontSize.subtitle.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s18W600 = GoogleFonts.urbanist(fontSize: AppFontSize.title.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s20W600 = GoogleFonts.urbanist(fontSize: AppFontSize.headline.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s24W800 = GoogleFonts.urbanist(fontSize: AppFontSize.displaySmall.value, fontWeight: FontWeight.w800, color: AppColors.textPrimary);
  static TextStyle s32WBold = GoogleFonts.urbanist(fontSize: AppFontSize.displayMedium.value, fontWeight: FontWeight.bold, color: AppColors.textPrimary);
  static TextStyle s36WBold = GoogleFonts.urbanist(fontSize: AppFontSize.displayLarge.value, fontWeight: FontWeight.bold, color: AppColors.textPrimary);

  static TextStyle fS12W600 = TextStyle(fontSize: AppFontSize.caption.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS18W600 = TextStyle(fontSize: AppFontSize.title.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS36W600 = TextStyle(fontSize: AppFontSize.displayLarge.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS72W600 = TextStyle(fontSize: AppFontSize.displayExtraLarge.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );
}