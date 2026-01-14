import '../models/stay.dart';
import '../models/event.dart';
import '../models/quest.dart';

class MockDataService {
  static List<Stay> getStays() {
    return [
      Stay(
        id: '1',
        title: 'Kerala Homestay',
        location: 'Kochi, Kerala',
        pricePerNight: 45.0,
        rating: 4.8,
        imageUrl: 'https://images.unsplash.com/photo-1593693397690-362cb9666fc2?q=80&w=2069&auto=format&fit=crop',
        hostName: 'Lakshmi',
        hostImageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=1974&auto=format&fit=crop',
        cultureBadges: ['Traditional Meal', 'Market Walk', 'Kathakali Night'],
        description: 'Experience the authentic Kerala lifestyle in our traditional homestay overlooking the backwaters.',
        features: ['Wi-Fi', 'Breakfast', 'AC', 'River View'],
        culturePack: [
          CulturePackItem(title: 'Welcome Ritual', imageUrl: 'https://images.unsplash.com/photo-1583083527882-4bee9aba2eea?q=80&w=1977&auto=format&fit=crop', description: 'Traditional lamp lighting and flower decoration.'),
          CulturePackItem(title: 'Kerala Sadya', imageUrl: 'https://images.unsplash.com/photo-1605197509744-9347514930bc?q=80&w=1974&auto=format&fit=crop', description: 'Authentic vegetarian feast served on a banana leaf.'),
          CulturePackItem(title: 'Kathakali Night', imageUrl: 'https://images.unsplash.com/photo-1603228222302-3f1bb1ae139c?q=80&w=1972&auto=format&fit=crop', description: 'Exclusive performance of the traditional dance-drama.'),
        ],
      ),
      Stay(
        id: '2',
        title: 'Himalayan Retreat',
        location: 'Manali, HP',
        pricePerNight: 65.0,
        rating: 4.9,
        imageUrl: 'https://images.unsplash.com/photo-1544735716-17e94917a9bc?q=80&w=2070&auto=format&fit=crop',
        hostName: 'Rahul',
        hostImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=1974&auto=format&fit=crop',
        cultureBadges: ['Mountain Trek', 'Local Weaving', 'Temple Visit'],
        description: 'A cozy cottage nestled in the apple orchards with stunning views of the snow-capped mountains.',
        features: ['Fireplace', 'Wi-Fi', 'Trekking Gear', 'Mountain View'],
        culturePack: [
          CulturePackItem(title: 'Weaving Workshop', imageUrl: 'https://images.unsplash.com/photo-1528659097888-24578efbe245?q=80&w=1974&auto=format&fit=crop', description: 'Learn traditional Himachali weaving from local artisans.'),
          CulturePackItem(title: 'Local Folklore', imageUrl: 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?q=80&w=2070&auto=format&fit=crop', description: 'Evening bonfire with traditional stories and songs.'),
        ],
      ),
    ];
  }

  static List<CulturalEvent> getEvents() {
    return [
      CulturalEvent(
        id: 'e1',
        title: 'Spice Market Walk',
        hostName: 'Mathew',
        dateTime: DateTime.now().add(const Duration(days: 1)),
        price: 15.0,
        tags: ['Food', 'Market', 'Walking'],
        imageUrl: 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?q=80&w=2070&auto=format&fit=crop',
        category: 'Market Walk',
      ),
      CulturalEvent(
        id: 'e2',
        title: 'Clay Pottery Session',
        hostName: 'Anjali',
        dateTime: DateTime.now().add(const Duration(days: 2)),
        price: 25.0,
        tags: ['Art', 'Workshop', 'Handicraft'],
        imageUrl: 'https://images.unsplash.com/photo-1565193998248-d500a72183b0?q=80&w=2070&auto=format&fit=crop',
        category: 'Workshop',
      ),
    ];
  }

  static List<CultureQuest> getQuests() {
    return [
      CultureQuest(
        id: 'q1',
        title: 'Try Kerala Sadya',
        description: 'Experience the traditional feast on a banana leaf.',
        progress: 1.0,
        bridgePoints: 50,
        isCompleted: true,
      ),
      CultureQuest(
        id: 'q2',
        title: 'Learn 5 Malayalam words',
        description: 'Namaskaram, Nanni, etc.',
        progress: 0.6,
        bridgePoints: 30,
      ),
      CultureQuest(
        id: 'q3',
        title: 'Visit Local Temple',
        description: 'Witness the morning rituals.',
        progress: 0.0,
        bridgePoints: 40,
      ),
    ];
  }
}
