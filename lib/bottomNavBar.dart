import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;

  final ValueChanged<int> onTabTapped;

  const BottomNavigation({super.key,
    required this.currentIndex,
    required this.onTabTapped
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: onTabTapped,
      backgroundColor: Theme.of(context).colorScheme.primary,
      // Lisa - Color.fromRGBO(221, 34, 0, 1.0),
      selectedItemColor: const Color.fromRGBO(221, 34, 0, 1.0),
      unselectedItemColor: Theme.of(context).colorScheme.secondary,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'About',
        ),

        BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.numbers),
          label: 'Queue No.',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.account_box),
          label: 'Profile',
        ),
      ],
    );
  }
}
