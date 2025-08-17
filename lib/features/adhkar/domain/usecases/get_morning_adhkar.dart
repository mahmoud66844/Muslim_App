import 'package:quran_flutter/features/adhkar/domain/entities/dhikr.dart';
import 'package:quran_flutter/features/adhkar/domain/repositories/adhkar_repository.dart';

class GetMorningAdhkar {
  final AdhkarRepository repository;

  GetMorningAdhkar(this.repository);

  Future<List<Dhikr>> call() async {
    return await repository.getMorningAdhkar();
  }
} 