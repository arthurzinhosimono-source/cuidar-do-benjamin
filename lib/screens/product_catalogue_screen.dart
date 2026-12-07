
import 'package:flutter/material.dart';

class ProductCatalogueScreen extends StatelessWidget {
  const ProductCatalogueScreen({super.key});

  static const List<Map<String, String>> products = [
    {
      'name': 'MamyPoko Fralda-Calça Cuidado Real',
      'image': 'assets/products/mamypoko_fraldacalca_cuidado_real.png',
      'description': 'Fralda-calça MamyPoko Cuidado Real.',
    },
    {
      'name': 'MamyPoko Fralda-Calça Superproteção',
      'image': 'assets/products/mamypoko_fraldacalca_superprotecao.png',
      'description': 'Fralda-calça MamyPoko Superproteção.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de produtos'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Produtos MamyPoko',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF7138A8),
            ),
          ),

          const SizedBox(height: 15),

          ...products.map((product) {
            return Card(
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Image.asset(
                      product['image']!,
                      height: 210,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      product['name']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(product['description']!),

                    const SizedBox(height: 12),

                    OutlinedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Produto MamyPoko'),
                            content: Text(
                              product['name']!,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(context),
                                child: const Text('Fechar'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('Ver produto'),
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 10),

          Image.asset(
            'assets/buttons/view_all_diapers.png',
            height: 65,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
