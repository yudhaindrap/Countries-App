import 'package:flutter/material.dart';
import 'home.dart';

class DetailPage extends StatelessWidget {
  final Country country;

  const DetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 🎨 Gradasi ungu lembut elegan
    final gradientColors = isDark
        ? [
            Colors.deepPurple.shade800,
            Colors.deepPurple.shade400,
          ]
        : [
            Colors.deepPurple.shade300,
            Colors.deepPurple.shade600,
          ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          country.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🏳️ Bendera negara dengan bayangan halus
            if (country.flagsPng != null)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.shade200.withValues(alpha:0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    country.flagsPng!,
                    width: 250,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.flag_outlined,
                      size: 100,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 25),

            // 📋 Informasi Negara dalam card gradient
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.shade200.withValues(alpha:0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('🏷 Name', country.name),
                  _infoRow('🏛 Capital', country.capital ?? 'N/A'),
                  _infoRow('🌍 Region', country.region),
                  _infoRow('👥 Population', '${country.population}'),
                  _infoRow(
                      '🗣 Languages', country.languages?.join(', ') ?? 'N/A'),
                  _infoRow(
                      '💰 Currencies', country.currencies?.join(', ') ?? 'N/A'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget informasi dengan label + nilai
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
