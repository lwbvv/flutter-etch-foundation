import 'package:flutter/material.dart';

extension DecodeLocale on Locale {
  static Locale fromJson(Map<String, dynamic> locale) {
    return Locale(locale['languageCode'], locale['countryCode']);
  }
}

extension EncodeLocale on Locale {
  Map<String, dynamic> toJson() {
    return Map.from({'languageCode': languageCode, 'countryCode': countryCode});
  }
}