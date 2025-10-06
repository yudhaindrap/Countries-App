import 'package:flutter/material.dart';
import '../screens/home.dart';
import '../screens/profile.dart';
import '../screens/favorites.dart';

class NavigationPage extends StatefulWidget {
  final VoidCallback? onThemeToggle;
  const NavigationPage({super.key, this.onThemeToggle});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  // ⭐ daftar negara favorit
  final List<Country> _favorites = [];

  // fungsi untuk menambah / menghapus favorit
  void _toggleFavorite(Country country) {
    setState(() {
      if (_favorites.contains(country)) {
        _favorites.remove(country);
      } else {
        _favorites.add(country);
      }
    });
  }

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(
        key: ValueKey(_favorites.length),
        onToggleFavorite: _toggleFavorite,
        favorites: _favorites,
      ),
      FavoritesPage(
        favorites: _favorites,
        onToggleFavorite: _toggleFavorite,
      ),
      ProfilePage(onHomeTap: () => _onTabTapped(0)),
    ];

    return Scaffold(
      // 🌈 Animasi transisi antar halaman
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: pages[_currentIndex],
      ),

      // 🌊 NavigationBar modern (Material 3)
      bottomNavigationBar: NavigationBar(
        height: 65,
        elevation: 2,
        selectedIndex: _currentIndex,
        onDestinationSelected: _onTabTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.public_outlined),
            selectedIcon: Icon(Icons.public),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_border),
            selectedIcon: Icon(Icons.star),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),

      // 🌙 Tombol toggle tema
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onThemeToggle,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Icon(
          Icons.brightness_6_rounded,
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
