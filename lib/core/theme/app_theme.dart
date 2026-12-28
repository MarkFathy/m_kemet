import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/app_status_colors.dart';
import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/gen/fonts.gen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

abstract final class AppTheme {

  static const TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 1.25,
      color: AppColors.darkNavy,
    ),
    displayMedium: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 26,
      fontWeight: FontWeight.w700,
      height: 1.25,
      color: AppColors.darkNavy,
    ),
    displaySmall: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: AppColors.darkNavy,
    ),
    headlineMedium: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: AppColors.darkNavy,
    ),
    headlineSmall: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 22,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: AppColors.darkNavy,
    ),
    titleLarge: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.35,
      color: AppColors.darkNavy,
    ),
    titleMedium: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.45,
      color: AppColors.darkNavy,
    ),
    titleSmall: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: AppColors.darkNavy,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: AppColors.darkNavy,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.45,
      color: AppColors.darkNavy,
    ),
    bodySmall: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: AppColors.greyColor,
    ),
    labelLarge: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 13,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: AppColors.darkNavy,
    ),
    labelMedium: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.25,
      color: AppColors.darkNavy,
    ),
    labelSmall: TextStyle(
      fontFamily: FontFamily.cairo,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      height: 1.2,
      color: AppColors.greyColor,
    ),
  );

  static final ThemeData light = ThemeData(
    fontFamily: FontFamily.cairo,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.pageBg,
    primaryColor: AppColors.darkNavy,
    canvasColor: AppColors.scaffoldBackgroundColor,

    textTheme: _textTheme,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.darkNavy,
      selectionColor: AppColors.skyBlue.withValues(alpha: 0.3),
      selectionHandleColor: AppColors.darkNavy,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
      centerTitle: true,
      iconTheme: const IconThemeData(color: AppColors.darkNavy),
      titleTextStyle: _textTheme.titleLarge,
    ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.darkNavy,
      primaryContainer: AppColors.darkNavy,
      onPrimaryContainer: AppColors.whiteColor,
      secondary: AppColors.steelBlue,
      onSecondary: AppColors.whiteColor,
      secondaryContainer: AppColors.softBlueBg,
      onSecondaryContainer: AppColors.darkNavy,
      tertiary: AppColors.skyBlue,
      onTertiary: AppColors.darkNavy,
      surface: AppColors.pageBg,
      surfaceContainerLowest: AppColors.whiteColor,
      surfaceContainerLow: AppColors.dividerGrey,
      surfaceContainer: AppColors.whiteColor,
      surfaceContainerHigh: AppColors.softBlueBg,
      surfaceContainerHighest: AppColors.softBlueBg,
      error: AppColors.errorRed,
      errorContainer: AppColors.errorBg,
      onErrorContainer: AppColors.errorRed,
      outline: AppColors.borderGrey,
      outlineVariant: AppColors.dividerGrey,
      onSurface: AppColors.darkNavy,
      onSurfaceVariant: AppColors.greyColor,
    ),
    extensions: const <ThemeExtension<dynamic>>[AppStatusColors.light],
    splashColor: Colors.transparent,
    useMaterial3: true,
    highlightColor: AppColors.skyBlue.withValues(alpha: 0.6),
    bottomSheetTheme: const BottomSheetThemeData(
      modalBackgroundColor: AppColors.pageBg,
      surfaceTintColor: Colors.transparent,
      constraints: BoxConstraints(maxWidth: Responsive.modalMaxWidth),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppCircular.r20),
          topRight: Radius.circular(AppCircular.r20),
        ),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      selectedItemColor: AppColors.darkNavy,
      unselectedItemColor: AppColors.greyColor,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.darkNavy,
        foregroundColor: AppColors.whiteColor,
        elevation: 0,
        minimumSize: const Size.fromHeight(48),
        textStyle: _textTheme.titleMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppCircular.r8),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkNavy,
        foregroundColor: AppColors.whiteColor,
        elevation: 0,
        shadowColor: Colors.transparent,
        minimumSize: const Size.fromHeight(48),
        textStyle: _textTheme.titleMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppCircular.r8),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.pW8),
        foregroundColor: AppColors.darkNavy,
        minimumSize: const Size(AppSize.sW30, AppSize.sH30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppCircular.r8),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.pageBg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
    ),
    // AppTheme currently defines light mode only; dark theme switchTheme will
    // be added alongside AppTheme.dark when introduced.
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.darkNavy
            : AppColors.switchInactiveThumb,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.switchActiveTrack
            : AppColors.switchInactiveTrack,
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.darkNavy),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.whiteColor,
      isDense: true,
      prefixIconColor: AppColors.greyColor,
      hintStyle: const TextStyle(
        fontFamily: FontFamily.cairo,
        color: AppColors.greyColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: const TextStyle(
        fontFamily: FontFamily.cairo,
        color: AppColors.darkNavy,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      errorStyle: const TextStyle(
        fontFamily: FontFamily.cairo,
        color: AppColors.errorRed,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppPadding.pW16,
        vertical: AppPadding.pH16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppCircular.r8),
        borderSide: const BorderSide(color: AppColors.borderGrey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppCircular.r8),
        borderSide: const BorderSide(color: AppColors.borderGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppCircular.r8),
        borderSide: const BorderSide(color: AppColors.darkNavy, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppCircular.r8),
        borderSide: const BorderSide(color: AppColors.errorRed, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppCircular.r8),
        borderSide: const BorderSide(color: AppColors.errorRed, width: 1.5),
      ),
    ),
  );

  static PaintingEffect _skeletonEffectResolver(Brightness _) =>
      const ShimmerEffect(
        baseColor: AppColors.borderGrey,
        highlightColor: AppColors.pageBg,
        duration: Duration(milliseconds: 1400),
      );

  static SkeletonizerConfigData get skeletonizerConfig =>
      const SkeletonizerConfigData(effectResolver: _skeletonEffectResolver);
}
