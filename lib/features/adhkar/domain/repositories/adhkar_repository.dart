import 'package:quran_flutter/features/adhkar/domain/entities/dhikr.dart';

abstract class AdhkarRepository {
  Future<List<Dhikr>> getMorningAdhkar();
  Future<List<Dhikr>> getEveningAdhkar();
  Future<List<Dhikr>> getAfterPrayerAdhkar();
  Future<List<Dhikr>> getBeforeSleepAdhkar();
  Future<List<Dhikr>> getAdhkarByCategory(String category);
  Future<List<Dhikr>> searchAdhkar(String query);
} 