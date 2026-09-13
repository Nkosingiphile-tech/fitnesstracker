import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'journal_screen.dart';
import 'profile_screen.dart';
import 'joy_chat_overlay.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  // The 3 main screens of your app
  final List<Widget> _screens = [
    const DashboardScreen(),
    const JournalScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F24),
      body: _screens[_currentIndex],
      
      // We put the FABs here so they float over EVERY screen seamlessly
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            heroTag: 'logFoodGlobal',
            onPressed: () {},
            backgroundColor: const Color(0xFF161C33),
            foregroundColor: Colors.white,
            elevation: 4,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
         heroTag: 'joyAiGlobal',
         onPressed: () => showJoyChat(context), // Triggers the chat sheet
         backgroundColor: const Color(0xFF6D48FF),
         elevation: 8,
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
         child: const Icon(Icons.chat_bubble_rounded, color: Colors.white),
       ),
        ],
      ),
      
      // The sleek bottom navigation bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF0A0F24),
          selectedItemColor: const Color(0xFF18C0FF), // Cyan active state
          unselectedItemColor: Colors.white.withOpacity(0.4),
          showSelectedLabels: true,
          showUnselectedLabels: false,
          elevation: 0,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Journal'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}