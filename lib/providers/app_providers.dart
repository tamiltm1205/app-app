import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/mock_data_service.dart';
import '../models/stay.dart';
import '../models/event.dart';
import '../models/quest.dart';

final stayListProvider = Provider<List<Stay>>((ref) {
  return MockDataService.getStays();
});

final eventListProvider = Provider<List<CulturalEvent>>((ref) {
  return MockDataService.getEvents();
});

final questListProvider = Provider<List<CultureQuest>>((ref) {
  return MockDataService.getQuests();
});

final userRoleProvider = StateProvider<String>((ref) => 'Traveler'); // 'Traveler' or 'Host'
final navigationIndexProvider = StateProvider<int>((ref) => 0);
