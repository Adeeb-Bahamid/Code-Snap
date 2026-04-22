import 'package:flutter/material.dart';

class LanguageCategory {
  final Language language;
  final Color color;
  final String image;
  LanguageCategory(this.language, this.color, this.image);
}

enum Language {
  dart('Dart'),
  python('Python'),
  cpp('C++'),
  c('C'),
  csharp('C#'),
  java('Java');

  final String value;
  const Language(this.value);
}

List<Language> categories = Language.values;
List<LanguageCategory> languageCategory = [
  LanguageCategory(
    Language.cpp,
    const Color(0xFF00599C),
    'asset/images/logo_language/cplusplus.png',
  ),
  LanguageCategory(
    Language.csharp,
    const Color(0xFF512BD4),
    'asset/images/logo_language/csharp.png',
  ),
  LanguageCategory(
    Language.dart,
    const Color(0xFF0175C2),
    'asset/images/logo_language/dart.png',
  ),
];
