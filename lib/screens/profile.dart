import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback? onHomeTap;

  const ProfilePage({super.key, this.onHomeTap});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<Map<String, String>> teamMembers = [
    {'Nama': 'KELOMPOK 29', 'NIM': 'SHIFT 05'},
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        elevation: 2,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Back to Home',
            onPressed: widget.onHomeTap,
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🌄 Background dengan overlay warna dari tema
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: const DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    'https://tpm.ft.undip.ac.id/wp-content/uploads/2025/05/Tekkom-Kover-Berita-Web-1080x675-1.jpg',
                  ),
                ),
                color: colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
          ),

          // 👤 Konten profil di tengah
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Foto profil
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.primary,
                      width: 3,
                    ),
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlNFwj8SKt06MMQrIJhOCHmOgRYdczilVJsEtG5JGlP8HMD_GLxjDK99YklcEoblxrVCM1B3U7m6gXnL_mB7uw25W1_JSvli4zDgHBcPbJzA',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 🟣 Judul aplikasi dengan background semi-transparan
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    'API COUNTRIES APP',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimary,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Info anggota tim
                Card(
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.95),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: teamMembers.map((member) {
                        return Column(
                          children: [
                            Text(
                              member['Nama'] ?? 'No Name',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              member['NIM'] ?? 'No NIM',
                              style: TextStyle(
                                fontSize: 18,
                                color: colorScheme.secondary,
                              ),
                            ),
                            const Divider(height: 24, thickness: 1),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Tombol kembali ke Home
                ElevatedButton.icon(
                  onPressed: widget.onHomeTap,
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Kembali ke Home'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
