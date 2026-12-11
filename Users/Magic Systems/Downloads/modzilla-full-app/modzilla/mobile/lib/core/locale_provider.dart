import 'package:flutter/material.dart';

class CountryProfile {
  final String code;
  final String nameAr;
  final String nameEn;
  final String languageCode;
  final String currencyCode;
  final String currencySymbol;
  final double usdRate;

  const CountryProfile({
    required this.code,
    required this.nameAr,
    required this.nameEn,
    required this.languageCode,
    required this.currencyCode,
    required this.currencySymbol,
    required this.usdRate,
  });
}

class LocaleProvider extends ChangeNotifier {
  static const List<CountryProfile> supportedCountries = [
    CountryProfile(code: 'JO', nameAr: 'الأردن', nameEn: 'Jordan', languageCode: 'ar', currencyCode: 'JOD', currencySymbol: 'د.أ', usdRate: 0.71),
    CountryProfile(code: 'SA', nameAr: 'السعودية', nameEn: 'Saudi Arabia', languageCode: 'ar', currencyCode: 'SAR', currencySymbol: 'ر.س', usdRate: 3.75),
    CountryProfile(code: 'AE', nameAr: 'الإمارات', nameEn: 'UAE', languageCode: 'ar', currencyCode: 'AED', currencySymbol: 'د.إ', usdRate: 3.67),
    CountryProfile(code: 'US', nameAr: 'أمريكا / عالمي', nameEn: 'USA / Global', languageCode: 'en', currencyCode: 'USD', currencySymbol: '\$', usdRate: 1.0),
    CountryProfile(code: 'GB', nameAr: 'بريطانيا', nameEn: 'UK', languageCode: 'en', currencyCode: 'GBP', currencySymbol: '£', usdRate: 0.79),
    CountryProfile(code: 'DE', nameAr: 'ألمانيا', nameEn: 'Germany', languageCode: 'en', currencyCode: 'EUR', currencySymbol: '€', usdRate: 0.92),
  ];

  CountryProfile _current = supportedCountries.first;
  CountryProfile get current => _current;
  bool get isArabic => _current.languageCode == 'ar';
  Locale get locale => Locale(_current.languageCode);

  void setCountry(String countryCode) {
    _current = supportedCountries.firstWhere(
      (c) => c.code == countryCode,
      orElse: () => supportedCountries.first,
    );
    notifyListeners();
  }

  String formatPrice(double usdAmount) {
    final local = (usdAmount * _current.usdRate).toStringAsFixed(2);
    return '$local ${_current.currencySymbol}';
  }

  String t(String ar, String en) => isArabic ? ar : en;
}
