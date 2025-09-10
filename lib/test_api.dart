import 'package:flutter/material.dart';

import 'Data_fetched/Trending_data.dart';
import 'network/api_services.dart';

class TestApiPage extends StatelessWidget {
  const TestApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test API')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            fetchTrendingPosters().then((posters) {
              print(posters); // هنا هيتطبع كل البوسترات
            });
          },
          child: const Text('Run API'),
        ),
      ),
    );
  }
}
