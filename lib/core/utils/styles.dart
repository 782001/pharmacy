import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/config/services/navigator_service.dart';
import 'package:pharmacy/core/utils/app_theme_colors.dart';
import 'package:pharmacy/core/utils/responsive_text.dart';
import 'package:pharmacy/core/utils/strings.dart';

abstract class TextStyles {
  static stylekPrimaryColorbold22() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 22,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static styleGrey600Regular14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey600,
      height: 1.5,
    );
  }

  static styleWhiteBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  static styleTealDarkSemiBold15() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 15,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.tealDark,
    );
  }

  static styleArabicWhiteBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }
  static styleArabicBlackBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.black,
    );
  }

  static styleEnglishGrey600Medium14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
      color: AppColors.grey600,
    );
  }

  static styleEnglishTealDarkBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }

  static stylePrimaryBold28() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 28,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static stylePrimaryBold35() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 35,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static stylePrimaryBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static stylePrimaryBold18() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 18,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static stylePrimaryBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static styleAccentGreenBold24() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 24,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.accentGreen,
    );
  }

  static styleAccentGreenBold22() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 22,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.accentGreen,
    );
  }

  static styleWhiteBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  static stylePrimaryBold22() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 22,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }
  static stylePrimaryBold24() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 24,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  static stylePrimaryMedium14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
      color: AppColors.kPrimaryColor,
    );
  }

  static styleGrey400Regular14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey400,
    );
  }
  static styleGrey400Regular12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey400,
    );
  }

  static styleGrey500Regular12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey500,
    );
  }

  static styleTealLightSemiBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.tealLight,
    );
  }

  static styleAccentGreenBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.accentGreen,
    );
  }

  static styleBlackBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.black,
    );
  }

  // 11 Regular White with opacity
  static styleWhiteOpacity80Regular11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.white.withOpacity(0.8),
    );
  }

  // Bold White (no fixed size)
  static styleWhiteBold() {
    return GoogleFonts.inter(
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  static styleWhite13() {
    return GoogleFonts.inter(fontSize: 13, color: AppColors.white);
  }

  static styleWhiteBold13() {
    return GoogleFonts.inter(
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      fontSize: 13,
      color: AppColors.white,
    );
  }

  // 14 SemiBold Primary
  static stylePrimarySemiBold14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 15 Bold Primary
  static stylePrimaryBold15() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 15,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 14 Medium Grey600
  static styleGrey600Medium14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
      color: AppColors.grey600,
    );
  }

  // 20 Bold Primary
  static stylePrimaryBold20() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 20,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 14 Medium Grey500
  static styleGrey500Medium14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
      color: AppColors.grey500,
    );
  }

  // 13 Regular Grey400
  static styleGrey400Regular13() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 13,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey400,
    );
  }

  // 14 Regular Grey500
  static styleGrey500Regular14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey500,
    );
  }

  // 10 Bold White
  static styleWhiteBold10() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 10,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  // 11 Regular Grey500
  static styleGrey500Regular11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey500,
    );
  }

  // 12 Bold Grey300
  static styleGrey300Bold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.grey300,
    );
  }
  // 14 Regular Grey300
  static styleGrey300Regular14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14    ,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey300,
    );
  }
  // 14 Regular Grey300
  static styleRedRegular14() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14    ,
      ),
      color: AppColors.red,
    );
  }

  // 12 Bold Success Green
  static styleSuccessGreenBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.successGreen,
    );
  }

  // 12 Bold Primary
  static stylePrimaryBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 12 Bold White
  static styleWhiteBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  // 12 Regular White with opacity 0.9
  static styleWhiteOpacity90Regular12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.white.withOpacity(0.9),
      height: 1.5,
    );
  }

  // Aref Ruqaa – 28 Bold White
  static styleArefRuqaaWhiteBold28() {
    return GoogleFonts.arefRuqaa(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 28,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
      height: 1.2,
    );
  }

  // Aref Ruqaa – 16 Bold White
  static styleArefRuqaaWhiteBold16() {
    return GoogleFonts.arefRuqaa(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
      height: 1.2,
    );
  }

  // 10 Bold Grey500
  static styleGrey500Bold10() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 10,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.grey500,
    );
  }

  // 13 SemiBold Primary
  static stylePrimarySemiBold13() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 13,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 11 Bold Primary
  static stylePrimaryBold11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 10 Regular Grey400
  static styleGrey400Regular10() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 10,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey400,
    );
  }

  // 11 Regular Grey400 (Line Through)
  static styleGrey400LineThrough11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.grey400,
      decoration: TextDecoration.lineThrough,
    );
  }

  // 16 Bold Teal
  static styleTealBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.teal,
    );
  }

  // Bold Primary (no fixed size)
  static stylePrimaryBold() {
    return GoogleFonts.inter(
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 13 Bold Primary
  static stylePrimaryBold13() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 13,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.kPrimaryColor,
    );
  }

  // 11 Medium Grey500
  static styleGrey500Medium11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
      color: AppColors.grey500,
    );
  }

  // 11 Bold Grey700
  static styleGrey700Bold11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.grey700,
    );
  }

  // 18 Bold MintGreen
  static styleMintGreenBold18() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 18,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.mintGreen,
    );
  }

  // 12 Bold MintGreen
  static styleMintGreenBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.mintGreen,
    );
  }

  // 13 Bold TealDark (0xFF004D40)
  static styleTealDarkBold13() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 13,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }
  // 18 Bold TealDark (0xFF004D40)
  static styleTealDarkBold18() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 18,
    
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }

  // 18 Bold White (line height 1.2)
  static styleWhiteBold18Tight() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 18,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
      height: 1.2,
    );
  }
  static stylegrey600Tight15() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 18,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
      height: 1.2,
    );
  }

// 24 Bold AccentGreen
static styleAccentGreenSimeBold15() {
return GoogleFonts.inter(
fontSize: getResponsiveFontSize(
sl<NavigatorService>().navigatorKey.currentContext!,
fontsize: 15,
),
fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
color: AppColors.accentGreen,
);
}

  // 10 Regular White with opacity 0.9
  static styleWhiteOpacity90Regular10() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 10,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
      color: AppColors.white.withOpacity(0.9),
    );
  }

  // 12 Bold TealDark
  static styleTealDarkBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }
  // 12 Bold TealDark
  static styleTealDarkSemiBold12() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 12,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.tealDark,
    );
  }

  // 13 SemiBold MintGreen
  static styleMintGreenSemiBold13() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 13,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.mintGreen,
    );
  }

  // 15 Bold TealDark
  static styleTealDarkBold15() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 15,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }

  // 16 Bold TealDark
  static styleTealDarkBold16() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 16,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }

  // 11 Bold TealDark
  static styleTealDarkBold11() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 11,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.tealDark,
    );
  }

  // 22 Bold White
  static styleWhiteBold22() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 22,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  // 28 Bold White
  static styleWhiteBold28() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 28,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
      color: AppColors.white,
    );
  }

  // 14 SemiBold TealDark (height 1.4)
  static styleTealDarkSemiBold14Tight() {
    return GoogleFonts.inter(
      fontSize: getResponsiveFontSize(
        sl<NavigatorService>().navigatorKey.currentContext!,
        fontsize: 14,
      ),
      fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
      color: AppColors.tealDark,
      height: 1.4,
    );
  }

  // Aref Ruqaa – 18 SemiBold White with glow
static styleArefRuqaaWhiteSemiBold18Glow() {
  return GoogleFonts.arefRuqaa(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 18,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.white.withOpacity(0.9),
    shadows: [
      const Shadow(
        blurRadius: 15,
        color: Colors.black87,
        offset: Offset(0, 2),
      ),
      Shadow(
        blurRadius: 20,
        color: Colors.cyan.withOpacity(0.5),
        offset: const Offset(0, 0),
      ),
    ],
  );
}

// Aref Ruqaa – 40 Bold White Strong Glow
static styleArefRuqaaWhiteBold40Glow() {
  return GoogleFonts.arefRuqaa(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 40,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.white,
    shadows: [
      const Shadow(
        blurRadius: 15,
        color: Colors.black87,
        offset: Offset(0, 3),
      ),
      Shadow(
        blurRadius: 25,
        color: Colors.cyan.withOpacity(0.6),
        offset: const Offset(0, 0),
      ),
    ],
  );
}

// Aref Ruqaa – 32 Bold White
static styleArefRuqaaWhiteBold32() {
  return GoogleFonts.arefRuqaa(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 32,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.white,
    height: 1.5,
  );
}

// Aref Ruqaa – 24 SemiBold White Glow
static styleArefRuqaaWhiteSemiBold24Glow() {
  return GoogleFonts.arefRuqaa(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 24,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.white,
    height: 1.5,
    shadows: [
      const Shadow(
        blurRadius: 20,
        color: Colors.black87,
        offset: Offset(0, 3),
      ),
      Shadow(
        blurRadius: 25,
        color: Colors.cyan.withOpacity(0.3),
        offset: const Offset(0, 0),
      ),
    ],
  );
}
// 20 Bold TealDark
static styleTealDarkBold20() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 20,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.tealDark,
  );
}

// 14 SemiBold TealDark
static styleTealDarkSemiBold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.tealDark,
  );
}



// 13 Regular Grey600
static styleGrey600Regular13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
  );
}

// 14 Regular TealDark (nullable)
static styleTealDarkRegular14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.tealDark,
  );
}

// Bold TealDark (no fixed size)
static styleTealDarkBold() {
  return GoogleFonts.inter(
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.tealDark,
  );
}

// 18 Bold White
static styleWhiteBold18() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 18,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.white,
  );
}

// 14 Bold TealDark
static styleTealDarkBold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.tealDark,
  );
}

// 12 Bold dynamic color (order['statusColor'])
static styleDynamicBold12(Color statusColor) {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 12,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: statusColor,
  );
}





// 12 Regular Grey600, line height 1.5
static styleGrey600Regular12Height15() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 12,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
    height: 1.5,
  );
}

// 13 Bold MintGreen
static styleMintGreenBold13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.mintGreen,
  );
}

// 14 SemiBold MintGreen
static styleMintGreenSemiBold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.mintGreen,
  );
}

// 20 Bold MintGreen
static styleMintGreenBold20() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 20,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.mintGreen,
  );
}

// 13 SemiBold TealDark
static styleTealDarkSemiBold13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.tealDark,
  );
}

// 13 Regular Grey700
static styleGrey700Regular13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey700,
  );
}

// 13 Bold or SemiBold White/TealDark (dynamic)
static styleActiveBold13(bool isActive) {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: isActive
        ? FontKind.getFontWeight(FontWeightKind.bold)
        : FontKind.getFontWeight(FontWeightKind.semibold),
    color: isActive ? AppColors.white : AppColors.tealDark,
  );
}

// 16 Bold White/Grey400 (dynamic)
static styleActiveBold16(bool isActive) {
return GoogleFonts.inter(
fontSize: getResponsiveFontSize(
sl<NavigatorService>().navigatorKey.currentContext!,
fontsize: 16,
),
fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
color: isActive ? AppColors.white : AppColors.grey400,
);
}




// 12 Bold/SemiBold White/Grey400 (dynamic)
static styleActiveBold12(bool isActive) {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 12,
    ),
    fontWeight: isActive
        ? FontKind.getFontWeight(FontWeightKind.bold)
        : FontKind.getFontWeight(FontWeightKind.semibold),
    color: isActive ? AppColors.kPrimaryColor : AppColors.grey400,
  );
}


// 11 Regular Grey600
static styleGrey600Regular11() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 11,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
  );
}




// 11 Bold MintGreen
static styleMintGreenBold11() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 11,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.mintGreen,
  );
}

// 11 Bold White
static styleWhiteBold11() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 11,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.white,
  );
}

// 10 Regular Grey500
static styleGrey500Regular10() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 10,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey500,
  );
}



// 13 Regular Grey600 with height 1.6
static styleGrey600Regular13Height16() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
    height: 1.6,
  );
}

// 16 Regular Grey600
static styleGrey600Regular16() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 16,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
  );
}

// 12 Regular Grey600 with height 1.4
static styleGrey600Regular12Height14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 12,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey600,
    height: 1.4,
  );
}

// 14 SemiBold Grey600
static styleGrey600SemiBold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.grey600,
  );
}





// 15 Bold Red
static styleRedBold15() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 15,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.red,
  );
}




// 14 Bold Red
static styleRedBold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.red,
  );
}

// 14 Bold Grey500
static styleGrey500Bold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.grey500,
  );
}



// 13 Medium Primary
static stylePrimaryMedium13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.medium),
    color: AppColors.kPrimaryColor,
  );
}
// 14 Underline Grey400
static styleGrey400Underline14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: AppColors.grey400,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.grey400,
  );
}




// 32 Bold MintGreen (00AD98)
static styleMintGreenBold32() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 32,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: const Color(0xFF00AD98),
  );
}

// 24 Bold MintGreen
static styleMintGreenBold24() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 24,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: const Color(0xFF00AD98),
  );
}



// 15 Grey800 Regular with height 1.8
static styleGrey800Regular15() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 15,
    ),
    color: Colors.grey[800],
    height: 1.8,
  );
}

// 18 Bold Red (D32F2F)
static styleRedBold18() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 18,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: const Color(0xFFD32F2F),
  );
}

// 12 Red70%
static styleRed70Regular12() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 12,
    ),
    color: const Color(0xFFD32F2F).withOpacity(0.7),
  );
}







// 24 SemiBold Primary
static stylePrimarySemiBold24() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 24,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: const Color(0xFF003D34),
  );
}

// 15 Bold Teal
static styleTealBold15() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 15,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.accentGreen,
  );
}

// 18 SemiBold Teal
static styleAccentGreenSemiBold18() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 18,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
    color: AppColors.accentGreen,
  );
}

// 13 Bold Teal
static styleAccentGreenBold13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: AppColors.accentGreen,
  );
}

// 14 Bold Grey600
static styleGrey600Bold14() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 14,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.bold),
    color: Colors.grey[600],
  );
}
static styleGrey800Regular13() {
  return GoogleFonts.inter(
    fontSize: getResponsiveFontSize(
      sl<NavigatorService>().navigatorKey.currentContext!,
      fontsize: 13,
    ),
    fontWeight: FontKind.getFontWeight(FontWeightKind.regular),
    color: Colors.grey[800],
  );
}


  // static stylekohlysemibold14() {
  //   final isArabic = AppStrings.currentLang.toLowerCase() == 'ar';

  //   return (isArabic ? GoogleFonts.cairo() : GoogleFonts.montserrat()).copyWith(
  //     fontSize: getResponsiveFontSize(context??sl<NavigatorService>().navigatorKey.currentContext!, fontsize: 14),
  //     fontWeight: FontKind.getFontWeight(FontWeightKind.semibold),
  // color: AppColors.kohlyColor,
  //   );
  // }
}
