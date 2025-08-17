
import 'package:equatable/equatable.dart';

class Surah extends Equatable {
  final int number;
  final String name;
  final String nameArabic;
  final String nameEnglish;
  final String revelationType;
  final int numberOfAyahs;
  final int juz;

  const Surah({
    required this.number,
    required this.name,
    required this.nameArabic,
    required this.nameEnglish,
    required this.revelationType,
    required this.numberOfAyahs,
    required this.juz,
  });

  @override
  List<Object?> get props => [
        number,
        name,
        nameArabic,
        nameEnglish,
        revelationType,
        numberOfAyahs,
        juz,
      ];
}
