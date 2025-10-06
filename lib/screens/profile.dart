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
    const purplePrimary = Colors.deepPurple;
    const purpleAccent = Colors.deepPurpleAccent;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        elevation: 2,
        backgroundColor: purplePrimary,
        foregroundColor: Colors.white,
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
          // Background gambar
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    'https://tpm.ft.undip.ac.id/wp-content/uploads/2025/05/Tekkom-Kover-Berita-Web-1080x675-1.jpg',
                  ),
                ),
              ),
            ),
          ),

          // 👤 Konten profil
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
                      color: purplePrimary,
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

                // Judul aplikasi
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: purplePrimary,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: purpleAccent.withValues(alpha:0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Text(
                    'COUNTRIES APP',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Info anggota tim
                Card(
                  color: Colors.white.withValues(alpha:0.9),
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
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: purplePrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              member['NIM'] ?? 'No NIM',
                              style: const TextStyle(
                                fontSize: 18,
                                color: purpleAccent,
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
                    backgroundColor: purplePrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 3,
                    shadowColor: purpleAccent.withValues(alpha:0.4),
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
