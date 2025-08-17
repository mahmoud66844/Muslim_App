
import 'package:quran_flutter/features/quran/domain/entities/ayah.dart';

class AyahModel extends Ayah {
  const AyahModel({
    required super.number,
    required super.surahNumber,
    required super.text,
    required super.translation,
    required super.juz,
    required super.page,
    required super.ruku,
    required super.sajda,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'] as int,
      surahNumber: json['surahNumber'] as int,
      text: json['text'] as String,
      translation: json['translation'] as String,
      juz: json['juz'] as int,
      page: json['page'] as int,
      ruku: json['ruku'] as int,
      sajda: json['sajda'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'surahNumber': surahNumber,
      'text': text,
      'translation': translation,
      'juz': juz,
      'page': page,
      'ruku': ruku,
      'sajda': sajda,
    };
  }
}
