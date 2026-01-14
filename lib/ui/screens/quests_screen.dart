import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../models/quest.dart';

class QuestsScreen extends ConsumerWidget {
  const QuestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quests = ref.watch(questListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Culture Quests'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryTeal, Color(0xFF009688)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: const [
                         Text('Bridge Points', style: TextStyle(color: Colors.white70, fontSize: 16)),
                         Text('1,250', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                         SizedBox(height: 8),
                         Text('Stay Stories Elite Member', style: TextStyle(color: AppTheme.secondaryOrange, fontWeight: FontWeight.bold)),
                       ],
                     ),
                   ),
                   Stack(
                     alignment: Alignment.center,
                     children: const [
                       SizedBox(
                         width: 80,
                         height: 80,
                         child: CircularProgressIndicator(
                           value: 0.75,
                           strokeWidth: 8,
                           color: AppTheme.secondaryOrange,
                           backgroundColor: Colors.white24,
                         ),
                       ),
                       Text('75%', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                     ],
                   )
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Daily Missions', style: Theme.of(context).textTheme.titleLarge),
                const Icon(Icons.info_outline, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 16),
            
            // Eleven AI active quest card
            Card(
              color: AppTheme.seaBlueLight,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppTheme.primaryTeal,
                  child: Icon(Icons.psychology, color: Colors.white),
                ),
                title: const Text('Goal for Today', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Try Kerala Sadya, Learn 5 Malayalam words'),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
            
            const SizedBox(height: 24),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: quests.length,
              itemBuilder: (context, index) {
                final quest = quests[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: _questItem(context, quest),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _questItem(BuildContext context, CultureQuest quest) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: quest.isCompleted ? Colors.green.shade50 : Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  quest.isCompleted ? Icons.check : Icons.flag_outlined,
                  color: quest.isCompleted ? Colors.green : Colors.blue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(quest.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(quest.description, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('+${quest.bridgePoints}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.secondaryOrange)),
                  const Text('BP', style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              )
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: quest.progress,
            backgroundColor: Colors.grey.shade100,
            color: quest.isCompleted ? Colors.green : AppTheme.primaryTeal,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}
