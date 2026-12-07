
import 'package:flutter/material.dart';

class TrendingTopicsAndTipsScreen extends StatelessWidget {
  const TrendingTopicsAndTipsScreen({super.key});

  static const List<Map<String, String>> tips = [
    {
      'title': 'Como alimentar o bebê com mamadeira?',
      'image': 'assets/video_images/como_beber_mamadeira.png',
      'video': 'assets/videos/como_beber_mamadeira.mp4',
    },
    {
      'title': 'Como trocar o bebê?',
      'image': 'assets/video_images/como_trocar_o_bebe.png',
      'video': 'assets/videos/como_trocar_o_bebe.mp4',
    },
    {
      'title': 'Como dar banho no bebê?',
      'image': 'assets/video_images/como_tomar_banho.png',
      'video': 'assets/videos/como_tomar_banho.mp4',
    },
    {
      'title': 'Como colocar o bebê para dormir?',
      'image': 'assets/video_images/como_dormir_o_bebe.png',
      'video': 'assets/videos/como_dormir_o_bebe.mp4',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assuntos e dicas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Dicas MamyPoko',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF7138A8),
            ),
          ),

          const SizedBox(height: 15),

          ...tips.map((tip) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/video',
                    arguments: {
                      'title': tip['title']!,
                      'video': tip['video']!,
                    },
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      tip['image']!,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),

                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              tip['title']!,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.play_circle_fill,
                            color: Color(0xFF7138A8),
                            size: 35,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
