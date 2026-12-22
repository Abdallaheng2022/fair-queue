// The 30 supported languages and the user's saved choice (null = follow the device).
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Language code → its own name, shown in the language picker.
const languageNames = {
  'ar': 'العربية', 'en': 'English', 'tr': 'Türkçe', 'fr': 'Français', 'es': 'Español',
  'pt': 'Português', 'de': 'Deutsch', 'it': 'Italiano', 'ru': 'Русский', 'uk': 'Українська',
  'pl': 'Polski', 'nl': 'Nederlands', 'fa': 'فارسی', 'ur': 'اردو', 'hi': 'हिन्दी',
  'bn': 'বাংলা', 'id': 'Bahasa Indonesia', 'ms': 'Bahasa Melayu', 'zh': '中文', 'ja': '日本語',
  'ko': '한국어', 'th': 'ไทย', 'vi': 'Tiếng Việt', 'sw': 'Kiswahili', 'am': 'አማርኛ',
  'fil': 'Filipino', 'el': 'Ελληνικά', 'ro': 'Română', 'sv': 'Svenska', 'he': 'עברית',
};

const _key = 'locale';

/// Current language choice; MaterialApp rebuilds when it changes.
final appLocale = ValueNotifier<Locale?>(null);

/// Loads the saved language at startup.
Future<void> loadLocale() async {
  final code = (await SharedPreferences.getInstance()).getString(_key);
  appLocale.value = code == null ? null : Locale(code);
}

/// Saves and applies a language; null returns to the device language.
Future<void> setLocale(String? code) async {
  final prefs = await SharedPreferences.getInstance();
  code == null ? await prefs.remove(_key) : await prefs.setString(_key, code);
  appLocale.value = code == null ? null : Locale(code);
}
