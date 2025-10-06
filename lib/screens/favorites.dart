import 'package:flutter/material.dart';
import 'detail.dart';
import 'home.dart';

class FavoritesPage extends StatelessWidget {
  final List<Country> favorites;
  final Function(Country) onToggleFavorite;

  const FavoritesPage({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Countries'),
        elevation: 2,
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? Center(
              child: Text(
                'No favorite countries yet ⭐',
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              itemCount: favorites.length,
              itemBuilder: (context, i) {
                final country = favorites[i];

                // 🎨 Gradasi warna ungu konsisten dengan HomePage
                final gradientColors = isDark
                    ? [
                        Colors.deepPurple.shade800,
                        Colors.deepPurple.shade400,
                      ]
                    : [
                        Colors.deepPurple.shade300,
                        Colors.deepPurple.shade600,
                      ];

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: gradientColors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.shade200.withValues(alpha:0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          country.flagsPng ?? '',
                          width: 60,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.flag_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text(
                        country.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        country.region,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      // ⭐ Tombol hapus dari favorit
                      trailing: IconButton(
                        icon: const Icon(Icons.star_rounded,
                            color: Colors.amberAccent),
                        tooltip: 'Remove from favorites',
                        onPressed: () => onToggleFavorite(country),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailPage(country: country),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
