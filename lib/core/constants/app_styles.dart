import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFFF5F5F5);
  static const secondary = Color(0XFF333533);
  static const secondaryThem = Color(0XFFA02625);
  // static const secondaryText = Color(0XFF#333533);
  static final secondaryLightText = Color(0xff333533).withOpacity(.7);
  static const dividerlight = Color(0xFFDADADA);
  static const primaryAccent = primary;
  static const hintTextGrey = Color(0xFFAAAAAA);
  static const white = Colors.white;
  static const offWhite = Color(0xfff5f5f58c);
  static const black = Color(0xff0000000);
  static const skyBlue = Color(0xff80BAF4);
  static const lightGrey = Color(0xffF5F5F5);
  static const blue = Color(0xff007BFF);
  static const lightblue = Color(0xff61A8F8);
  static const green = Color(0xff34C759);
  static const brown = Color(0xffA02625);
  static const red = Color(0xffF14431);
  static const orange = Color(0xffF67F16);
  static const violet = Color(0xffA655FF);
  static const darkBlue = Color(0xff18325E);
  static const lightred = Color(0xffF1DFDF);
  static const lightvoilet = Color(0xffEBE1FF);
  //static const notificationcolor = Color.fromARGB(255, 49, 46, 46);

  static const color = {
    50: Color.fromRGBO(28, 117, 178, .1),
    100: Color.fromRGBO(28, 117, 178, .2),
    200: Color.fromRGBO(28, 117, 178, .3),
    300: Color.fromRGBO(28, 117, 178, .4),
    400: Color.fromRGBO(28, 117, 178, .5),
    500: Color.fromRGBO(28, 117, 178, .6),
    600: Color.fromRGBO(28, 117, 178, .7),
    700: Color.fromRGBO(28, 117, 178, .8),
    800: Color.fromRGBO(28, 117, 178, .9),
    900: Color.fromRGBO(28, 117, 178, 1),
  };
}

class AppFonts {
  static const primaryFontFamily = 'Poppins';
}

class AppFontSizes {
  static const xxxSmall = 10.0;
  static const xxSmall = 12.0;
  static const xSmall = 13.0;
  static const small = 14.0;
  static const small15 = 15.0;
  static const medium = 16.0;
  static const large = 18.0;
  static const xLarge = 20.0;
  static const xxLarge = 24.0;
  static const xxxLarge = 36.0;

  static const appHeader = xxLarge;
  static const appTitle = large;
  static const appSubTitle = small;
  static const appContent = xSmall;
  static const appFooter = xxSmall;
  static const authTitle = xxxLarge;
  static const planTitle = large;
  static const planPrice = small;
  static const appButton = large;
  static const inputText = large;
}

class AppTexts {
  static Text heading1(String text,
      {double fontSize = 24,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.bold}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text heading2(String text,
      {double fontSize = 18,
      int? maxlines,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w500}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
      maxLines: maxlines,
    );
  }

  static Text heading(String text,
      {double fontSize = 18,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w500,
      TextOverflow? overflow}) {
    return Text(
      text,
      overflow: overflow,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text Subheading(String text,
      {double fontSize = 16,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w500}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text fw4fz4(String text,
      {double fontSize = 14,
      int? maxlines,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w400,
      bool overflow = false}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
      maxLines: maxlines,
      overflow: overflow ? TextOverflow.clip : null,
    );
  }

  static Text Subtext(String text,
      {double fontSize = 12,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w400,
      bool overflow = false}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
      overflow: overflow ? TextOverflow.ellipsis : null,
    );
  }

  static Text Subtext2(String text,
      {double fontSize = 10,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w400,
      bool overflow = false}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
      overflow: overflow ? TextOverflow.ellipsis : null,
    );
  }

  static Text boldHeadingText(String text,
      {double fontSize = 22,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w600}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text semiboldMediumHeading(String text,
      {double fontSize = 16,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w500}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text boldMediumHeading(String text,
      {double fontSize = 16,
      Color color = AppColors.secondary,
      FontWeight fontWeight = FontWeight.w600}) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }

  static Text caption(String text,
      {double fontSize = 12,
      Color color = Colors.grey,
      FontWeight fontWeight = FontWeight.normal}) {
    return Text(text,
        style: GoogleFonts.poppins(
          fontSize: fontSize,
          color: color,
          fontWeight: fontWeight,
        ));
  }
}

class AppTextStyles {
  static const appBarTitle = TextStyle(
      fontSize: AppFontSizes.large,
      fontWeight: FontWeight.w500,
      color: AppColors.primary);
  static const appTitle = TextStyle(
    fontSize: AppFontSizes.large,
    fontWeight: FontWeight.bold,
  );
  static const appContent = TextStyle(
    fontSize: AppFontSizes.appContent,
  );
  static final inputHintText = TextStyle(
    fontSize: AppFontSizes.small.sp,
    color: AppColors.hintTextGrey,
    fontWeight: FontWeight.w400,
    overflow: TextOverflow.clip,
  );

  static const alertDialogTitle = TextStyle(
    fontSize: AppFontSizes.small15,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
  static const alertDialogContent = TextStyle(
    fontSize: AppFontSizes.appContent,
    color: AppColors.primary,
  );
  static final leftRowTextCommon = GoogleFonts.poppins(
      fontSize: 12.sp,
      color: AppColors.secondary.withOpacity(.7),
      fontWeight: FontWeight.w400);
  static final centerRowTextCommon = GoogleFonts.poppins(
      fontSize: 12.sp,
      color: AppColors.secondary.withOpacity(.7),
      fontWeight: FontWeight.w400);
  static final rightRowTextCommon = GoogleFonts.poppins(
      fontSize: 12.sp, color: AppColors.secondary, fontWeight: FontWeight.w400);

  static const appButton = TextStyle(
    fontSize: AppFontSizes.medium,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );
  static const inputText = TextStyle(
    fontSize: AppFontSizes.small,
    color: AppColors.primary,
  );
  static const textButton = TextStyle(
    fontSize: AppFontSizes.appTitle,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
  static const app18B = TextStyle(
    fontSize: AppFontSizes.large,
    fontWeight: FontWeight.w500,
    color: AppColors.secondary,
  );
  static const app16B = TextStyle(
    fontSize: AppFontSizes.medium,
    fontWeight: FontWeight.w500,
    color: AppColors.secondary,
  );
  static const app14N = TextStyle(
    fontSize: AppFontSizes.small,
    fontWeight: FontWeight.normal,
    color: AppColors.primary,
  );
  static const app12SB = TextStyle(
    fontSize: AppFontSizes.xxSmall,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
  );
}

class AppThemes {
  // Define custom MaterialColor for black
  static const MaterialColor blackMaterial = MaterialColor(
    0xFF000000, // 0xFF000000 is the base color (black)
    <int, Color>{
      50: Color(0xFF000000), // 50% opacity
      100: Color(0xFF000000), // 100% opacity
      200: Color(0xFF000000), // 200% opacity
      300: Color(0xFF000000), // 300% opacity
      400: Color(0xFF000000), // 400% opacity
      500: Color(0xFF000000), // 500% opacity (this is the primary shade)
      600: Color(0xFF000000),
      700: Color(0xFF000000),
      800: Color(0xFF000000),
      900: Color(0xFF000000), // darkest shade
    },
  );
  static final appTheme = ThemeData(
    useMaterial3: false,
    scaffoldBackgroundColor: AppColors.primary,
    fontFamily: AppFonts.primaryFontFamily,
    textTheme: textDefault,
    primaryColor: AppColors.primary,
    primarySwatch: blackMaterial, // Use the MaterialColor here
    splashColor: AppColors.primary.withOpacity(0.4),
    appBarTheme: AppThemes.appBar,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: ZoomPageTransitionsBuilder(
          allowEnterRouteSnapshotting: false,
        ),
      },
    ),
  );
  static const appBar = AppBarTheme(
    backgroundColor: AppColors.white,
    elevation: AppElevations.appBar,
    iconTheme: appBarIcon,
    titleTextStyle: AppTextStyles.appBarTitle,
  );
  static const appBarIcon = IconThemeData(
    color: AppColors.primary,
  );

  static var textDefault = const TextTheme(
    bodySmall: TextStyle(),
    bodyMedium: TextStyle(),
    headlineMedium: TextStyle(),
  ).apply(
    bodyColor: AppColors.primary,
    displayColor: AppColors.primary,
  );
}

class AppButtonStyles {
  static final appButton = TextButton.styleFrom(
    backgroundColor: Colors.red,
    elevation: AppElevations.appButton,
    foregroundColor: Colors.red,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.xSmall)),
  );
  static final appBorderButton = TextButton.styleFrom(
    backgroundColor: Colors.white,
    elevation: AppElevations.appButton,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.xSmall),
        side: const BorderSide(color: AppColors.primary, width: 1)),
  );
  static final appButtonDisabled = TextButton.styleFrom(
    backgroundColor: AppColors.secondary,
    elevation: AppElevations.appButton,
    foregroundColor: AppColors.secondary,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.medium)),
  );
  static final appRoundButton = TextButton.styleFrom(
    backgroundColor: AppColors.primary,
    elevation: AppElevations.appButton,
    foregroundColor: AppColors.primaryAccent,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: const StadiumBorder(),
  );
  static final appRoundButtonDisabled = TextButton.styleFrom(
    backgroundColor: AppColors.primary,
    elevation: AppElevations.appButton,
    foregroundColor: AppColors.primaryAccent,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: const StadiumBorder(),
  );
  static final alertDialogPositive = TextButton.styleFrom(
    backgroundColor: AppColors.primary,
    elevation: AppElevations.appButton,
    foregroundColor: AppColors.primaryAccent,
    padding: const EdgeInsets.all(AppPaddings.zero),
    shape: RoundedRectangleBorder(
      side: const BorderSide(color: AppColors.primary),
      borderRadius: BorderRadius.circular(0),
    ),
  );
  static final alertDialogNegative = TextButton.styleFrom(
    elevation: AppElevations.appButton,
    padding: const EdgeInsets.all(AppPaddings.zero),
    textStyle: const TextStyle(
      fontSize: AppFontSizes.small15,
    ),
    shape: RoundedRectangleBorder(
      side: const BorderSide(color: AppColors.primary),
      borderRadius: BorderRadius.circular(0),
    ),
  );
  static final textButton =
      TextButton.styleFrom(textStyle: AppTextStyles.textButton);
}

class AppSpacings {
  static const zero = 0.0;
  static const xxSmall2 = 2.0;
  static const xxSmall = 4.0;
  static const xxSmall6 = 6.0;
  static const xSmall = 8.0;
  static const small10 = 10.0;
  static const small = 12.0;
  static const small14 = 14.0;
  static const small16 = 16.0;
  static const medium = 24.0;
  static const xMedium = 20.0;
  static const xMedium22 = 22.0;
  static const xxMedium = 15.0;
  static const xxLarge = 30.0;
  static const xxLarge50 = 50.0;
  static const xxxLarge = 54.0;
  static const logoSpaceTop = 84.0;
  static final marginWidth = small16.w;
  static final marginHeight = xMedium.h;
}

class AppPaddings {
  static const zero = 0.0;
  static const xxxSmall = 3.0;
  static const xxxSmall4 = 4.0;
  static const xxSmall = 5.0;
  static const xSmall = 8.0;
  static const xSmall9 = 9.0;
  static const xSmall10 = 10.0;
  static const small = 12.0;
  static const small14 = 14.0;
  static const medium = 15.0;
  static const medium16 = 16.0;
  static const mediumX = 18.0;
  static const large = 20.0;
  static const xLarge = 24.0;
  static const xLarge26 = 26.0;
  static const xxLarge = 30.0;
  static const xxxLarge = xxLarge;

  static const appBarDefault = xxLarge;
  static const inputTextVertical = 6.0;
  static const inputTextHorizontal = large;
  static const authContent = xxxLarge;
  static const onBoardingContent = xxxLarge;
  static const alertDialog = large;
  static const otpContent = 40.0;
  static const otpInputPadding = xxLarge;
}

final gap = SizedBox(
  height: 5.h,
);
final gap1 = SizedBox(
  height: 10.h,
);
final gap2 = SizedBox(
  height: 15.h,
);

class AppElevations {
  static const zero = 0.0;

  static const appButton = zero;
  static const appBar = zero;
}

var rupee = "\u{20B9}";

class AppSizes {
  static const appButton = 230.0;
  static const appButtonHeight = 50.0;
  static const dialogButtonHeight = 42.0;
  static const appBarHeight = 114.0;
  static const appBackButton = 20.0;
  static const logoHeight = 100.0;
  static const logoWidth = 180.0;
  static const alertDialog = 320.0;
  static const bottomNavigationIconSize = 24.0;
}

class AppRadii {
  static double zero = 0.0;
  static const xSmall = 8.0;
  static const small = 15.0;
  static const medium10 = 10.0;
  static const medium = 20.0;
  static const large = 30.0;
}

class AppBorders {
  /* static final inputText = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.inputText),
    borderSide: const BorderSide(
      color: AppColors.inputTextBorder,
      width: 2.0,
    ),
  );
  static final inputTextDark = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.inputText),
    borderSide: const BorderSide(
      color: AppColors.inputTextBorderDark,
      width: 2.0,
    ),
  );*/
}

class AppShadows {
  static final shadow = BoxShadow(
    color: AppColors.secondary,
    blurRadius: 10,
    offset: const Offset(0, 0),
  );
}
