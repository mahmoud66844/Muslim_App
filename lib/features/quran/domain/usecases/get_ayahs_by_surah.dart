import 'package:quran_flutter/features/quran/domain/entities/ayah.dart';
import 'package:quran_flutter/features/quran/domain/repositories/quran_repository.dart';

class GetAyahsBySurah {
  final QuranRepository repository;

  GetAyahsBySurah(this.repository);

  Future<List<Ayah>> call(int surahNumber) async {
    return await repository.getAyahsBySurah(surahNumber);
  }
} 