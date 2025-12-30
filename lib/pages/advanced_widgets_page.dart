import 'package:flutter/material.dart';

class AdvancedWidgetsPage extends StatelessWidget {
  const AdvancedWidgetsPage({super.key});

  Widget coloredBox(Color color, String text) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      color: color,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Widgets'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ROW',
              style: TextStyle(fontSize: 28, color: Colors.red),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                coloredBox(Colors.red, 'R'),
                coloredBox(Colors.blue, 'B'),
                coloredBox(Colors.green, 'G'),
              ],
            ),
            const Divider(height: 40),

            const Text(
              'COLUMN',
              style: TextStyle(fontSize: 28, color: Colors.red),
            ),
            const SizedBox(height: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                coloredBox(Colors.red, 'R'),
                const SizedBox(height: 10),
                coloredBox(Colors.green, 'G'),
                const SizedBox(height: 10),
                coloredBox(Colors.blue, 'B'),
              ],
            ),
            const Divider(height: 40),

            const Text(
              'STACK',
              style: TextStyle(fontSize: 28, color: Colors.red),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 160,
                    width: 160,
                    color: Colors.yellow.shade200,
                  ),
                  Container(
                    height: 120,
                    width: 120,
                    color: Colors.redAccent.shade400,
                  ),
                  Positioned(
                    bottom: 30,
                    right: 8,
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: const BoxDecoration(
                        color: Colors.amberAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 40),

            const Text(
              'WRAP WIDGET',
              style: TextStyle(fontSize: 28, color: Colors.purpleAccent),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(
                10,
                (index) => Chip(label: Text('Item ${index + 1}')),
              ),
            ),
            const Divider(height: 40),

            const Text(
              'EXPANDED & FLEXIBLE',
              style: TextStyle(fontSize: 28, color: Colors.green),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 60,
                    color: Colors.orange,
                    child: const Center(child: Text('Expanded 2x')),
                  ),
                ),
                Flexible(
                  child: Container(
                    height: 60,
                    color: Colors.blue,
                    child: const Center(child: Text('Flexible')),
                  ),
                ),
              ],
            ),
            const Divider(height: 40),

            const Text(
              'CARD',
              style: TextStyle(fontSize: 28, color: Colors.red),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.flight, color: Colors.blue),
                title: Text('Card Title'),
                subtitle: Text('Card subtitle with description'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'CONTAINER WITH DECORATION',
              style: TextStyle(fontSize: 28, color: Colors.purple),
            ),
            const SizedBox(height: 10),
            Container(
              height: 150,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.purple],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Gradient Container',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}