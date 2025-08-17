
import 'package:quran_flutter/features/quran/domain/entities/surah.dart';

class SurahModel extends Surah {
  const SurahModel({
    required super.number,
    required super.name,
    required super.nameArabic,
    required super.nameEnglish,
    required super.revelationType,
    required super.numberOfAyahs,
    required super.juz,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json['number'] as int,
      name: json['name'] as String,
      nameArabic: json['nameArabic'] as String,
      nameEnglish: json['nameEnglish'] as String,
      revelationType: json['revelationType'] as String,
      numberOfAyahs: json['numberOfAyahs'] as int,
      juz: json['juz'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'name': name,
      'nameArabic': nameArabic,
      'nameEnglish': nameEnglish,
      'revelationType': revelationType,
      'numberOfAyahs': numberOfAyahs,
      'juz': juz,
    };
  }
}
