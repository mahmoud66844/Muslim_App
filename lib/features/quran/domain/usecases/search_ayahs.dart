import 'package:quran_flutter/features/quran/domain/entities/ayah.dart';
import 'package:quran_flutter/features/quran/domain/repositories/quran_repository.dart';

class SearchAyahsUseCase {
  final QuranRepository repository;

  SearchAyahsUseCase(this.repository);

  Future<List<Ayah>> call(String query) async {
    return await repository.searchAyahs(query);
  }
} 