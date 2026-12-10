import 'package:google_fonts/google_fonts.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class AppTypography {
  static TextStyle s10W400 = GoogleFonts.urbanist(fontSize: AppSizes.tiny.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s12W400 = GoogleFonts.urbanist(fontSize: AppSizes.caption.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s14W400 = GoogleFonts.urbanist(fontSize: AppSizes.body.value, fontWeight: FontWeight.w400, color: AppColors.textPrimary);
  static TextStyle s16W600 = GoogleFonts.urbanist(fontSize: AppSizes.subtitle.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s18W600 = GoogleFonts.urbanist(fontSize: AppSizes.title.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s20W600 = GoogleFonts.urbanist(fontSize: AppSizes.headline.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static TextStyle s24W800 = GoogleFonts.urbanist(fontSize: AppSizes.displaySmall.value, fontWeight: FontWeight.w800, color: AppColors.textPrimary);
  static TextStyle s32WBold = GoogleFonts.urbanist(fontSize: AppSizes.displayMedium.value, fontWeight: FontWeight.bold, color: AppColors.textPrimary);
  static TextStyle s36WBold = GoogleFonts.urbanist(fontSize: AppSizes.displayLarge.value, fontWeight: FontWeight.bold, color: AppColors.textPrimary);

  static TextStyle fS12W600 = TextStyle(fontSize: AppSizes.caption.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS18W600 = TextStyle(fontSize: AppSizes.title.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS36W600 = TextStyle(fontSize: AppSizes.displayLarge.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );

  static TextStyle fS72W600 = TextStyle(fontSize: AppSizes.displayExtraLarge.value, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    fontFamily: 'MrPalkerDadsonCond-DemiBold',
  );
}