import 'package:flutter/material.dart';

import '../widgets/flux_tab.dart';
import '../widgets/library_tab.dart';
import '../widgets/notes_tab.dart';
import '../widgets/programme_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const FluxTab(),
    const ProgrammeTab(),
    const NotesTab(),
    const LibraryTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ScholARHub'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          )
        ],
      ),
      body: _tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dynamic_feed), label: 'Flux'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Programme'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notes'),
          BottomNavigationBarItem(icon: Icon(Icons.library_books), label: 'Bibliothèque'),
        ],
      ),
    );
  }
}
