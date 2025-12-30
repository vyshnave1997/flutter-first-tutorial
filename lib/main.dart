import 'package:flutter/material.dart';
import 'pages/basic_widgets_page.dart';
import 'pages/advanced_widgets_page.dart';
import 'pages/input_forms_page.dart';
import 'pages/list_grid_page.dart';
import 'pages/navigation_page.dart';
import 'pages/state_management_page.dart';
import 'pages/animation_page.dart';
import 'pages/api_page.dart';
import 'pages/advanced_topics_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Learning App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Learning Hub'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildNavigationCard(
              context,
              'Basic Widgets',
              Icons.widgets,
              Colors.blue,
              const BasicWidgetsPage(),
            ),
            _buildNavigationCard(
              context,
              'Advanced Widgets',
              Icons.dashboard_customize,
              Colors.purple,
              const AdvancedWidgetsPage(),
            ),
            _buildNavigationCard(
              context,
              'Input & Forms',
              Icons.input,
              Colors.green,
              const InputFormsPage(),
            ),
            _buildNavigationCard(
              context,
              'Lists & Grids',
              Icons.grid_on,
              Colors.orange,
              const ListGridPage(),
            ),
            _buildNavigationCard(
              context,
              'Navigation',
              Icons.navigation,
              Colors.teal,
              const NavigationPage(),
            ),
            _buildNavigationCard(
              context,
              'State Management',
              Icons.settings_suggest,
              Colors.red,
              const StateManagementPage(),
            ),
            _buildNavigationCard(
              context,
              'Animations',
              Icons.animation,
              Colors.pink,
              const AnimationPage(),
            ),
            _buildNavigationCard(
              context,
              'API Integration',
              Icons.cloud,
              Colors.indigo,
              const ApiPage(),
            ),
            _buildNavigationCard(
              context,
              'Advanced Topics',
              Icons.school,
              Colors.deepOrange,
              const AdvancedTopicsPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
