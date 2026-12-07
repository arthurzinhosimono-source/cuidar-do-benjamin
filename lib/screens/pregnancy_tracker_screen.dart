
import 'package:flutter/material.dart';

class PregnancyTrackerScreen extends StatefulWidget {
  const PregnancyTrackerScreen({super.key});

  @override
  State<PregnancyTrackerScreen> createState() =>
      _PregnancyTrackerScreenState();
}

class _PregnancyTrackerScreenState
    extends State<PregnancyTrackerScreen> {

  int week = 12;

  final Map<int, Map<String, String>> fruits = {
    12: {
      'name': 'Maçã',
      'image': 'assets/weeks/apple.png',
    },
    13: {
      'name': 'Abacate',
      'image': 'assets/weeks/avocado.png',
    },
    14: {
      'name': 'Banana',
      'image': 'assets/weeks/banana.png',
    },
    15: {
      'name': 'Batata',
      'image': 'assets/weeks/potato.png',
    },
  };

  @override
  Widget build(BuildContext context) {
    final fruit = fruits[week]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MamyPoko BR'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset(
              'assets/characters/pokochan.png',
              height: 130,
            ),

            const Text(
              'Acompanhe sua gravidez!',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7138A8),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Semana $week',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Image.asset(
                      fruit['image']!,
                      height: 150,
                    ),

                    Text(
                      'Seu bebê tem tamanho ilustrativo de ${fruit['name']}!',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: week > 12
                              ? () => setState(() => week--)
                              : null,
                          child: const Text('Anterior'),
                        ),
                        ElevatedButton(
                          onPressed: week < 15
                              ? () => setState(() => week++)
                              : null,
                          child: const Text('Próxima'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _menuButton(
              'Assuntos e dicas',
              Icons.lightbulb,
              () => Navigator.pushNamed(context, '/tips'),
            ),

            _menuButton(
              'Catálogo de fraldas',
              Icons.shopping_bag,
              () => Navigator.pushNamed(context, '/products'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(
    String title,
    IconData icon,
    VoidCallback action,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: action,
          icon: Icon(icon),
          label: Text(title),
        ),
      ),
    );
  }
}
