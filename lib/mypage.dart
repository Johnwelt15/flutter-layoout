import 'package:flutter/material.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Child 1: Title
              _outlined(
                child: Center(
                  child: Text(
                    'Strawberry Pavlova',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              // Child 2: Description
              _outlined(
                child: Text(
                  'Pavlova is a meringue-based dessert named after the Russian '
                  'ballerina Anna Pavlova. Pavlova features a crisp crust and soft, '
                  'light inside, topped with fruit and whipped cream.',
                  textAlign: TextAlign.center,
                ),
              ),

              // Child 3: Rating row
              _outlined(
                color: Colors.red,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(
                      5,
                      (_) => Icon(Icons.star, color: Colors.amber, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Text('4109 Reviews', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),

              // Child 4: Prep / Cook / Feeds
              _outlined(
                color: Colors.red,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _infoTile(Icons.restaurant_menu, 'PREP:', '25 min'),
                    _infoTile(Icons.timer, 'COOK:', '1 hr'),
                    _infoTile(Icons.restaurant, 'FEEDS:', '4-6'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable bordered container
  Widget _outlined({required Widget child, Color color = Colors.grey}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(border: Border.all(color: color, width: 1.5)),
      child: child,
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }
}