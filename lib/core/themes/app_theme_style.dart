
import 'package:teqbae_test/core/themes/text/app_text.dart';
import 'package:teqbae_test/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teqbae_test/core/utils/mesurements.dart';

class ThemeStyle {
  static ThemeData appThemeStyle(BuildContext context, bool isDarkTheme) {
    final colors = AppThemeColors(isDarkTheme);
    return ThemeData(
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: colors.primaryColor,
       textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      // cardColor: colors.mainCardColor,
      // canvasColor: colors.mainCardColor,
      // popupMenuTheme: PopupMenuThemeData(
      //   color: colors.mainCardColor,
      //   surfaceTintColor: Colors.transparent,
      // ),
    //  textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.primaryColor,
        iconTheme: IconThemeData(
          size: 14.rf(context),
          color: colors.primaryColor,
        ),
        centerTitle: false,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          textStyle: AppTextStyles.getStyle(
            context,
            TextStyleType.headline1,
            color: colors.textColor,
          ),
        ),
      ),
     
    );
  }
}
