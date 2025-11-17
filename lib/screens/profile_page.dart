import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[100],
        title: const Text(
          'Profil saya',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // ✅ gunakan SafeArea + SingleChildScrollView agar bisa discroll tanpa overflow
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // biar scroll-nya halus
          child: Padding(
            padding: const EdgeInsets.only(bottom: 30), // beri jarak bawah biar tidak mepet
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),

                // === FOTO PROFIL + NAMA ===
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 45,
                            backgroundColor: Colors.grey[400],
                            child: const Text(
                              'E',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 3,
                            right: 3,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(5),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Elsa putri indriana',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // === BAGIAN PRIBADI ===
                _sectionTitle("PRIBADI"),
                _infoTile("Nama tampilan", "Elsa putri indriana"),
                _infoTile("Akun", "elsaputriindriana22@gmail.com"),
                _infoTile("Departemen", "Belum diatur"),
                _infoTile("Jabatan pekerjaan", "Belum diatur"),
                _infoTile("Manajer", "Belum diatur"),
                _infoTile("Lokasi", "Belum diatur"),
                const SizedBox(height: 5),
                _linkTile("Salin tautan obrolan langsung saya"),

                // === BAGIAN RAPAT ===
                _sectionTitle("RAPAT"),
                _infoTile("ID rapat pribadi (PMI)", "926 499 9792"),
                _infoTile("Negara/wilayah panggilan masuk default", "Belum diatur"),

                // === CATATAN ===
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Text.rich(
                    TextSpan(
                      text:
                          'Rapat yang Anda selenggarakan akan dibatasi hingga 40 menit. ',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                      children: [
                        TextSpan(
                          text: 'Pelajari selengkapnya',
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===== Widget untuk judul bagian (PRIBADI, RAPAT, dst) =====
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ===== Widget untuk baris info seperti Nama, Akun, Lokasi =====
  Widget _infoTile(String title, String value) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      margin: const EdgeInsets.only(bottom: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15),
              overflow: TextOverflow.ellipsis, // biar aman kalau teks panjang
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 15,
                color: value == "Belum diatur" ? Colors.grey : Colors.grey[800],
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ===== Widget untuk baris dengan ikon tautan =====
  Widget _linkTile(String title) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.link, color: Colors.grey),
        ],
      ),
    );
  }
}
