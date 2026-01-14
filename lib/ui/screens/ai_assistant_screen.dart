import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  bool _isListening = false;
  final List<String> _history = [
    "How can I help you today?",
    "Where is the nearest Kathakali performance?",
    "There is one tonight at the Kerala Kathakali Centre at 6 PM.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Eleven AI'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // AI Avatar
          Center(
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppTheme.seaBlueLight,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.primaryTeal, width: 2),
                  ),
                  child: const Icon(Icons.face_retouching_natural, size: 60, color: AppTheme.primaryTeal),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Eleven AI',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryTeal),
                ),
                const Text(
                  'Your culture, travel & budget guide',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          
          const Spacer(),
          
          // Transcription panel
          Container(
            height: 200,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.backgroundLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                bool isAi = index % 2 == 0;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    _history[index],
                    style: TextStyle(
                      color: isAi ? AppTheme.primaryTeal : Colors.black87,
                      fontWeight: isAi ? FontWeight.bold : FontWeight.normal,
                    ),
                    textAlign: isAi ? TextAlign.left : TextAlign.right,
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Suggested Prompts
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                _promptChip('Plan my day in Kochi'),
                _promptChip('Find cultural events tonight'),
                _promptChip('Explain local etiquette'),
              ],
            ),
          ),
          
          const SizedBox(height: 40),
          
          // Mic Button
          GestureDetector(
            onTapDown: (_) => setState(() => _isListening = true),
            onTapUp: (_) => setState(() => _isListening = false),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_isListening)
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryTeal.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                  ).animate(onPlay: (controller) => controller.repeat())
                   .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.5, 1.5), duration: 1000.ms)
                   .fade(begin: 1.0, end: 0.0),
                
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryTeal,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0.0, 4.0))],
                  ),
                  child: Icon(
                    _isListening ? Icons.graphic_eq : Icons.mic,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          Text(
            _isListening ? 'Listening...' : 'Hold to speak',
            style: const TextStyle(color: AppTheme.primaryTeal, fontWeight: FontWeight.bold),
          ),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _promptChip(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: ActionChip(
        label: Text(text),
        onPressed: () {},
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppTheme.seaBlueLight),
      ),
    );
  }
}
