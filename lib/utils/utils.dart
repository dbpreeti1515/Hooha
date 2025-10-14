import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_svg.dart';

class Utils {
  static final Map<String, String> _zodiacIcons = {
    'Aries': AppSvg.aries,
    'Taurus': AppSvg.taurus,
    'Gemini': AppSvg.gemini,
    'Cancer': AppSvg.cancer,
    'Leo': AppSvg.leo,
    'Virgo': AppSvg.virgo,
    'Libra': AppSvg.libra,
    'Scorpio': AppSvg.scorpio,
    'Sagittarius': AppSvg.sagittarius,
    'Capricorn': AppSvg.capricorn,
    'Aquarius': AppSvg.aquarius,
    'Pisces': AppSvg.pisces,
  };

  /// Returns an [SvgPicture] widget for the given zodiac sign
  static Widget getZodiacIcon(String zodiac, {double? height, double? width}) {
    final path = _zodiacIcons[zodiac.trim()] ?? AppSvg.zodiac;
    return SvgPicture.asset(
      path,
      height: height,
      width: width,
    );
  }

  // Convert age range to years
  static Map<String, int?> convertAgeRangeToYears({
    required int? minAge,
    required int? maxAge,
  }) {
    final int currentYear = DateTime.now().year;

    if (minAge == null || maxAge == null) {
      return {
        'fromYear': null,
        'toYear': null,
      };
    }

    // fromYear = currentYear - maxAge
    // toYear   = currentYear - minAge
    return {
      'fromYear': currentYear - maxAge,
      'toYear': currentYear - minAge,
    };
  }
}

// for show membership logo
class MembershipUtils {
  static final Map<String, String> memberShipPlans = {
    'Basic': AppImages.basicPlanIcon,
    'Gold': AppImages.goldPlanIcon,
    'Plus': AppImages.plusPlanIcon,
    'Platinum': AppImages.platinumPlanIcon,
  };

  static Widget getMembershipIcon(String plan,
      {double? height, double? width}) {
    final path = memberShipPlans[plan.trim()] ?? AppImages.basicPlanIcon;
    return SvgPicture.asset(
      path,
      height: height,
      width: width,
    );
  }
}

class CallLogsUtils {
  static final Map<String, String> _callLogsIcons = {
    'outgoing': AppSvg.outgoingCall,
    'incoming': AppSvg.incoming,
    'missed': AppSvg.missedCall,
    'rejected': AppSvg.callDisconnected,
    'failed': AppSvg.callDisconnected,
  };

  static Widget getCallLogsIcon(
    String? status, {
    double? height,
    double? width,
  }) {
    final key = (status ?? "").trim().toLowerCase();
    final path = _callLogsIcons[key] ?? AppSvg.callDisconnected;

    return SvgPicture.asset(
      path,
      height: height,
      width: width,
      fit: BoxFit.contain,
    );
  }
}

class FeatureUtils {
  static String getFeatureIcon(String featureName) {
    switch (featureName) {
      case "Daily Horoscope Matches":
        return AppImages.ic_horoscope;
      case "Advanced Hobby Filters":
        return AppImages.ic_target;
      case "Daily Messages":
        return AppImages.ic_msg;
      case "Photo Uploads":
        return AppImages.ic_camera_card;
      case "See Who Likes You":
        return AppImages.ic_love_gradient;
      case "See number of request":
        return AppImages.icFriendPng;
      case "Audio/Video Call":
        return AppImages.ic_call;
      default:
        return AppImages.appLogo; 
    }
  }
}