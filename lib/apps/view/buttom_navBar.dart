import 'package:flutter/material.dart';
import 'package:ui_task/apps/view/dashboard.dart';

class ButtomNavbar extends StatefulWidget {
  const ButtomNavbar({super.key});

  @override
  State<ButtomNavbar> createState() => _ButtomNavbarState();
}

int _currentIndex = 2;

final List<Widget> _pages = [
  const Center(child: Text('Entry Page', style: TextStyle(fontSize: 24))),
  const Center(child: Text('My Status Page', style: TextStyle(fontSize: 24))),
  const DashboardScreen(),
  const Center(child: Text('My Report Page', style: TextStyle(fontSize: 24))),
  const Center(child: Text('Time Off Page', style: TextStyle(fontSize: 24))),
];

class _ButtomNavbarState extends State<ButtomNavbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0F0F0F),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined, size: 24),
            label: 'Entry',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.co_present_outlined, size: 24),
            label: 'My Status',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Dashboard',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'My Report',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.timer_outlined),
            label: 'Time Off',
          ),
        ],
      ),
    );
  }
}
