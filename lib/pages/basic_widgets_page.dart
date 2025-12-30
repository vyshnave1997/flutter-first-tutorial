import 'package:flutter/material.dart';

class BasicWidgetsPage extends StatelessWidget {
  const BasicWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Widgets'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TEXT WIDGETS
            const Text(
              'TEXT WIDGETS',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            
            const Text(
              '1. Basic Text',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            const Text(
              'Hello World',
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            const Divider(height: 30),

            const Text(
              '2. Text Alignment',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            Container(
              color: Colors.amber.shade100,
              padding: const EdgeInsets.all(8),
              child: const Text(
                'This text is center aligned.\nIt spans multiple lines.',
                textAlign: TextAlign.center,
              ),
            ),
            const Divider(height: 30),

            const Text(
              '3. Text Styling',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            const Text(
              'Bold, colored text with custom spacing',
              style: TextStyle(
                color: Colors.cyan,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                wordSpacing: 4,
                decoration: TextDecoration.underline,
                decorationColor: Colors.red,
                decorationStyle: TextDecorationStyle.dashed,
              ),
            ),
            const Divider(height: 30),

            const Text(
              '4. Text Overflow',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            const Text(
              'This is a very long text that will not fit in a single line '
              'and will demonstrate how overflow works in Flutter.',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const Divider(height: 30),

            const Text(
              '5. Text with Shadow',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            const Text(
              'SHADOW TEXT',
              style: TextStyle(
                fontSize: 40,
                color: Colors.teal,
                shadows: [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 5,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
            const Divider(height: 30),

            const Text(
              '6. Rich Text',
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            RichText(
              text: const TextSpan(
                text: 'Flutter',
                style: TextStyle(color: Colors.blue, fontSize: 18),
                children: [
                  TextSpan(
                    text: ' is ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: 'awesome',
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // BUTTON WIDGETS
            const Text(
              'BUTTON WIDGETS',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Elevated Button Pressed')),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              child: const Text('Elevated Button'),
            ),
            const SizedBox(height: 16),

            OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Outlined Button Pressed')),
                );
              },
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 16),

            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Text Button Pressed')),
                );
              },
              child: const Text('Text Button'),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Button with Icon'),
            ),
            const SizedBox(height: 40),

            // IMAGE WIDGETS
            const Text(
              'IMAGE WIDGETS',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            const Text('Network Image', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Image.network(
              'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),

            const Text('Rounded Image', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                'https://images.unsplash.com/photo-1441974231531-c6227db76b6e',
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            const Text('Circle Avatar', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1502082553048-f009c37129b9',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}