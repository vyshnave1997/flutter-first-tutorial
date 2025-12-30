import 'package:flutter/material.dart';
import 'dart:async';

class AdvancedTopicsPage extends StatelessWidget {
  const AdvancedTopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Advanced Topics'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Streams'),
              Tab(text: 'Futures'),
              Tab(text: 'Keys'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            StreamsTab(),
            FuturesTab(),
            KeysTab(),
          ],
        ),
      ),
    );
  }
}

// Streams Example
class StreamsTab extends StatefulWidget {
  const StreamsTab({super.key});

  @override
  State<StreamsTab> createState() => _StreamsTabState();
}

class _StreamsTabState extends State<StreamsTab> {
  final StreamController<int> _streamController = StreamController<int>();
  int _counter = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
  }

  void _startStream() {
    _counter = 0;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _counter++;
      _streamController.add(_counter);
    });
  }

  void _stopStream() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _streamController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Stream Example',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            'Counter updates every second using Stream',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 40),
          StreamBuilder<int>(
            stream: _streamController.stream,
            initialData: 0,
            builder: (context, snapshot) {
              return Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      const Text(
                        'Stream Value:',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '${snapshot.data}',
                        style: const TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      if (snapshot.hasError)
                        Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.red),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _startStream,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: _stopStream,
                icon: const Icon(Icons.stop),
                label: const Text('Stop'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Card(
            color: Colors.amber,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What are Streams?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Streams provide asynchronous sequence of data. '
                    'Useful for real-time updates, user input events, '
                    'network responses, and more.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Futures Example
class FuturesTab extends StatefulWidget {
  const FuturesTab({super.key});

  @override
  State<FuturesTab> createState() => _FuturesTabState();
}

class _FuturesTabState extends State<FuturesTab> {
  String _result = 'Press button to fetch data';
  bool _isLoading = false;

  Future<String> _fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Data fetched successfully at ${DateTime.now().toString().substring(11, 19)}';
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _result = 'Loading...';
    });

    try {
      final data = await _fetchData();
      setState(() {
        _result = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _result = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Future Example',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            'Simulates async data fetching',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 40),
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  if (_isLoading)
                    const CircularProgressIndicator()
                  else
                    const Icon(
                      Icons.cloud_download,
                      size: 60,
                      color: Colors.blue,
                    ),
                  const SizedBox(height: 20),
                  Text(
                    _result,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _isLoading ? null : _loadData,
            icon: const Icon(Icons.refresh),
            label: const Text('Fetch Data'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(200, 50),
            ),
          ),
          const SizedBox(height: 30),
          FutureBuilder<String>(
            future: Future.delayed(
              const Duration(seconds: 2),
              () => 'FutureBuilder loaded!',
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 10),
                        Text('FutureBuilder is loading...'),
                      ],
                    ),
                  ),
                );
              } else if (snapshot.hasError) {
                return Card(
                  color: Colors.red.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text('Error: ${snapshot.error}'),
                  ),
                );
              } else {
                return Card(
                  color: Colors.green.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(snapshot.data ?? 'No data'),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: 20),
          const Card(
            color: Colors.purple,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What are Futures?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Futures represent a value or error that will be available '
                    'at some time in the future. Perfect for API calls, '
                    'file I/O, and other async operations.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Keys Example
class KeysTab extends StatefulWidget {
  const KeysTab({super.key});

  @override
  State<KeysTab> createState() => _KeysTabState();
}

class _KeysTabState extends State<KeysTab> {
  List<ColorBox> _boxes = [
    ColorBox(color: Colors.red, key: UniqueKey()),
    ColorBox(color: Colors.blue, key: UniqueKey()),
    ColorBox(color: Colors.green, key: UniqueKey()),
  ];

  void _shuffleBoxes() {
    setState(() {
      _boxes.shuffle();
    });
  }

  void _addBox() {
    setState(() {
      _boxes.add(ColorBox(
        color: Colors.primaries[_boxes.length % Colors.primaries.length],
        key: UniqueKey(),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Keys in Flutter',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'Keys preserve state when widgets are reordered',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _boxes,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _shuffleBoxes,
                icon: const Icon(Icons.shuffle),
                label: const Text('Shuffle'),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: _addBox,
                icon: const Icon(Icons.add),
                label: const Text('Add Box'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Card(
            color: Colors.teal,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Why use Keys?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• UniqueKey: Creates a unique key for each widget\n'
                    '• ValueKey: Uses a value to identify widgets\n'
                    '• GlobalKey: Access widget state from anywhere\n'
                    '• ObjectKey: Uses object identity for comparison',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ColorBox extends StatefulWidget {
  final Color color;

  const ColorBox({required Key key, required this.color}) : super(key: key);

  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _counter++;
        });
      },
      child: Container(
        width: 80,
        height: 150,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            '$_counter',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}