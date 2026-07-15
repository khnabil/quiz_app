import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

// We will build these three screen files next
import 'add_subject_screen.dart';
import 'subject_list_screen.dart';
import 'summary_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  // The three screens that correspond to the BottomNavigationBar tabs
  final List<Widget> _screens = [
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // context.watch listens to changes so the UI rebuilds when the tab changes
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grade Tracker'),
        actions: [
          IconButton(
            // Change the icon dynamically based on the current theme state
            icon: Icon(
              provider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              // context.read is used here because we just want to trigger the action,
              // not listen for changes on the button press itself.
              context.read<AppProvider>().toggleTheme();
            },
          ),
        ],
      ),
      // Display the screen that matches the current index in the provider
      body: _screens[provider.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.currentIndex,
        onTap: (index) {
          // Tell the provider to change the tab, replacing the need for setState
          context.read<AppProvider>().setNavIndex(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add Subject',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Subjects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            label: 'Summary',
          ),
        ],
      ),
    );
  }
}
