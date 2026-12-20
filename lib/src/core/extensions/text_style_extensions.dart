import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

extension TextStyleEx on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get w900 => copyWith(fontWeight: FontWeight.w900);
  TextStyle get w800 => copyWith(fontWeight: FontWeight.w800);
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w300 => copyWith(fontWeight: FontWeight.w300);

  TextStyle get s8 => copyWith(fontSize: 8.0);
  TextStyle get s10 => copyWith(fontSize: 10.0);
  TextStyle get s11 => copyWith(fontSize: 11.0);
  TextStyle get s12 => copyWith(fontSize: 12.0);
  TextStyle get s13 => copyWith(fontSize: 13.0);
  TextStyle get s14 => copyWith(fontSize: 14.0);
  TextStyle get s15 => copyWith(fontSize: 15.0);
  TextStyle get s16 => copyWith(fontSize: 16.0);
  TextStyle get s18 => copyWith(fontSize: 18.0);
  TextStyle get s20 => copyWith(fontSize: 20.0);
  TextStyle get s22 => copyWith(fontSize: 22.0);
  TextStyle get s24 => copyWith(fontSize: 24.0);
  TextStyle get s26 => copyWith(fontSize: 26.0);
  TextStyle get s28 => copyWith(fontSize: 28.0);
  TextStyle get s32 => copyWith(fontSize: 32.0);
  TextStyle get s40 => copyWith(fontSize: 40.0);
  TextStyle get s50 => copyWith(fontSize: 50.0);

  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get lineThrough => copyWith(decoration: TextDecoration.lineThrough);
  TextStyle get overLine => copyWith(decoration: TextDecoration.overline);
  TextStyle get ellipsis => copyWith(overflow: TextOverflow.ellipsis);

  TextStyle get scaffoldBackgroundColor =>
      copyWith(color: AppColors.scaffoldBackgroundColor);
  TextStyle get skyBlue => copyWith(color: AppColors.skyBlue);
  TextStyle get darkNavy => copyWith(color: AppColors.darkNavy);
  TextStyle get steelBlue => copyWith(color: AppColors.steelBlue);
  TextStyle get whiteColor => copyWith(color: AppColors.whiteColor);
  TextStyle get white => copyWith(color: AppColors.whiteColor);
  TextStyle get greyColor => copyWith(color: AppColors.greyColor);
  TextStyle get grey => copyWith(color: AppColors.greyColor);
  TextStyle get lightGrey => copyWith(color: AppColors.lightGrey);
  TextStyle get borderGrey => copyWith(color: AppColors.lightGrey);
  TextStyle get errorRed => copyWith(color: AppColors.errorRed);
  TextStyle get warningAmber => copyWith(color: AppColors.warningAmber);
  TextStyle get cyanColor => copyWith(color: AppColors.skyBlue);
  TextStyle get cyan => copyWith(color: AppColors.skyBlue);
  TextStyle get blackColor => copyWith(color: AppColors.darkNavy);
  TextStyle get black => copyWith(color: AppColors.darkNavy);
  TextStyle get textFieldFillColor => copyWith(color: AppColors.steelBlue);
}
