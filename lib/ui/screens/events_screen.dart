import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../models/event.dart';
import '../widgets/empty_state.dart';
import 'package:intl/intl.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events Marketplace'),
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Nearby Events'),
                Tab(text: 'My Events'),
              ],
              labelColor: AppTheme.primaryTeal,
              indicatorColor: AppTheme.primaryTeal,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChip(label: const Text('Food'), onSelected: (_) {}),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Workshop'), onSelected: (_) {}),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Festival'), onSelected: (_) {}),
                    const SizedBox(width: 8),
                    FilterChip(label: const Text('Art'), onSelected: (_) {}),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      final event = events[index];
                      return _eventCard(context, event);
                    },
                  ),
                  const EmptyState(
                    title: 'No events yet',
                    message: 'Let Eleven AI find some cultural experiences for you!',
                    icon: Icons.event_busy_outlined,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventCard(BuildContext context, CulturalEvent event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              image: DecorationImage(image: NetworkImage(event.imageUrl), fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(event.title, style: Theme.of(context).textTheme.titleLarge),
                    Text('\$${event.price}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryTeal)),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Hosted by ${event.hostName}', style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(DateFormat('MMM dd, hh:mm a').format(event.dateTime), style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: event.tags.map((tag) => Chip(
                    label: Text(tag, style: const TextStyle(fontSize: 10)),
                    backgroundColor: Colors.grey.shade100,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                  )).toList(),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
