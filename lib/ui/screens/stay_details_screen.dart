import 'package:flutter/material.dart';
import '../../models/stay.dart';
import '../../core/theme/app_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';

class StayDetailsScreen extends StatelessWidget {
  final Stay stay;

  const StayDetailsScreen({super.key, required this.stay});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 350,
                pinned: true,
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppTheme.primaryTeal),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(stay.hostImageUrl),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'stay_image_${stay.id}',
                    child: CachedNetworkImage(
                      imageUrl: stay.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(stay.title, style: Theme.of(context).textTheme.headlineMedium),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondaryOrange.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text('Host: ${stay.hostName}', style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.bold)),
                                    ),
                                    const SizedBox(width: 12),
                                    const Icon(Icons.star, color: Colors.amber, size: 20),
                                    Text(' ${stay.rating} (120 reviews)'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text('About this stay', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(stay.description, style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      
                      // Culture Pack Section
                      Text('Culture Pack', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 180,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: stay.culturePack.length,
                          itemBuilder: (context, index) {
                            final item = stay.culturePack[index];
                            return _culturePackCard(context, item);
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      Text('Features', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: stay.features.map((f) => _featureIcon(f)).toList(),
                      ),
                      
                      const SizedBox(height: 100), // Bottom bar padding
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          // Bottom Sticky Bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('\$${stay.pricePerNight}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primaryTeal)),
                      const Text('per night'),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryTeal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('Reserve now'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Pay later'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _culturePackCard(BuildContext context, CulturePackItem item) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: CachedNetworkImage(
              imageUrl: item.imageUrl,
              height: 100,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(item.description, style: const TextStyle(fontSize: 12, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _featureIcon(String feature) {
    IconData icon;
    switch (feature.toLowerCase()) {
      case 'wi-fi': icon = Icons.wifi; break;
      case 'breakfast': icon = Icons.restaurant; break;
      case 'ac': icon = Icons.ac_unit; break;
      case 'river view': icon = Icons.water; break;
      default: icon = Icons.done; break;
    }
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryTeal),
        const SizedBox(height: 4),
        Text(feature, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
