import 'package:flutter/material.dart';

class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Animations'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Implicit'),
              Tab(text: 'Explicit'),
              Tab(text: 'Hero'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ImplicitAnimationsTab(),
            ExplicitAnimationsTab(),
            HeroAnimationTab(),
          ],
        ),
      ),
    );
  }
}

// Implicit Animations
class ImplicitAnimationsTab extends StatefulWidget {
  const ImplicitAnimationsTab({super.key});

  @override
  State<ImplicitAnimationsTab> createState() => _ImplicitAnimationsTabState();
}

class _ImplicitAnimationsTabState extends State<ImplicitAnimationsTab> {
  bool _isExpanded = false;
  double _opacity = 1.0;
  Color _color = Colors.blue;
  double _padding = 8.0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'AnimatedContainer',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: _isExpanded ? 200 : 100,
            height: _isExpanded ? 200 : 100,
            decoration: BoxDecoration(
              color: _color,
              borderRadius: BorderRadius.circular(_isExpanded ? 100 : 20),
            ),
            child: const Center(
              child: Icon(Icons.star, color: Colors.white, size: 40),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _isExpanded = !_isExpanded;
              _color = _isExpanded ? Colors.purple : Colors.blue;
            });
          },
          child: Text(_isExpanded ? 'Shrink' : 'Expand'),
        ),
        const Divider(height: 40),

        const Text(
          'AnimatedOpacity',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Center(
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 500),
            child: Container(
              width: 150,
              height: 150,
              color: Colors.green,
              child: const Center(
                child: Text(
                  'Fade Me',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _opacity = _opacity == 1.0 ? 0.0 : 1.0;
            });
          },
          child: const Text('Toggle Opacity'),
        ),
        const Divider(height: 40),

        const Text(
          'AnimatedPadding',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          color: Colors.amber.shade100,
          child: AnimatedPadding(
            padding: EdgeInsets.all(_padding),
            duration: const Duration(milliseconds: 500),
            child: Container(
              color: Colors.orange,
              child: const Center(
                child: Text(
                  'Padded Box',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _padding = _padding == 8.0 ? 40.0 : 8.0;
            });
          },
          child: const Text('Toggle Padding'),
        ),
      ],
    );
  }
}

// Explicit Animations
class ExplicitAnimationsTab extends StatefulWidget {
  const ExplicitAnimationsTab({super.key});

  @override
  State<ExplicitAnimationsTab> createState() => _ExplicitAnimationsTabState();
}

class _ExplicitAnimationsTabState extends State<ExplicitAnimationsTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _colorAnimation = ColorTween(begin: Colors.blue, end: Colors.red).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'AnimationController',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Transform.rotate(
                    angle: _rotationAnimation.value * 3.14159,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: _colorAnimation.value,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    _controller.forward();
                  },
                  child: const Text('Forward'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    _controller.reverse();
                  },
                  child: const Text('Reverse'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _controller.repeat(reverse: true);
              },
              child: const Text('Repeat'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _controller.stop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Stop'),
            ),
            const SizedBox(height: 20),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return LinearProgressIndicator(
                  value: _controller.value,
                  minHeight: 10,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Hero Animation
class HeroAnimationTab extends StatelessWidget {
  const HeroAnimationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Hero Animation',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'Tap on an image to see hero animation',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: 6,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HeroDetailPage(index: index),
                  ),
                );
              },
              child: Hero(
                tag: 'hero-$index',
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.primaries[index % Colors.primaries.length],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.star,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  final int index;

  const HeroDetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Detail'),
      ),
      body: Center(
        child: Hero(
          tag: 'hero-$index',
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.primaries[index % Colors.primaries.length],
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Center(
              child: Icon(
                Icons.star,
                size: 150,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}