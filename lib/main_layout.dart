import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'feed_screen.dart';
import 'closet_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  // Removed the dummy SizedBox placeholder
  late final List<Widget> _pages = [
    const FeedScreen(),
    const ClosetScreen(),
    const ProfileScreen(),
    const SettingsScreen(),
  ];

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      
      // IndexedStack index maps perfectly to our 4 screens now
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // Using BottomAppBar instead of BottomNavigationBar
      bottomNavigationBar: BottomAppBar(
        color: Colors.black,
        shape: const CircularNotchedRectangle(), // Gives a clean notch around the FAB if desired
        notchMargin: 8.0,
        child: SizedBox(
          height: 60.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(CupertinoIcons.square_on_square, 'Feed', 0),
              _buildNavItem(CupertinoIcons.tag, 'Closet', 1),
              
              // This creates an empty structural gap exactly where the FAB sits
              const SizedBox(width: 40), 
              
              _buildNavItem(CupertinoIcons.person, 'Profile', 2),
              _buildNavItem(CupertinoIcons.settings, 'Settings', 3),
            ],
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () {
          // TODO: Add post / upload screen action
        },
        child: const Icon(
          CupertinoIcons.add,
          color: Colors.black,
        ),
      ),
    );
  }

  // Helper widget to keep the Row clean and maintain uniform styling
  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}