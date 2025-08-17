
import 'package:quran_flutter/features/quran/domain/entities/surah.dart';
import 'package:quran_flutter/features/quran/domain/repositories/quran_repository.dart';

class GetAllSurahs {
  final QuranRepository repository;

  GetAllSurahs(this.repository);

  Future<List<Surah>> call() async {
    return await repository.getAllSurahs();
  }
}
