import 'package:flutter/material.dart';

import 'screens/ad_detail_screen.dart';
import 'screens/create_ad_screen.dart';
import 'screens/home_screen.dart';
import 'screens/my_ads_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';

class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String adDetail = '/ad_detail';
  static const String createAd = '/create_ad';
  static const String myAds = '/my_ads';
  static const String profile = '/profile';
  static const String search = '/search';

  static Map<String, WidgetBuilder> buildRoutes() {
    return {
      onboarding: (context) => const OnboardingScreen(),
      home: (context) => const HomeScreen(),
      adDetail: (context) => const AdDetailScreen(),
      createAd: (context) => const CreateAdScreen(),
      myAds: (context) => const MyAdsScreen(),
      profile: (context) => const ProfileScreen(),
      search: (context) => const SearchScreen(),
    };
  }
}
