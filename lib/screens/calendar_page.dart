import 'package:flutter/material.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang utama halaman
      backgroundColor: const Color(0xFFF7F8FA),

      // === APPBAR ===
      appBar: AppBar(
        elevation: 0, // Menghilangkan bayangan
        backgroundColor: const Color(0xFFF7F8FA),
        title: Row(
          children: [
            // Avatar lingkaran dengan inisial 'E'
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey[600],
              child: const Text(
                'E',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),

            // Judul halaman
            const Text(
              'Kalender',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),

      // === BODY UTAMA ===
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === BARIS ATAS (bulan dan ikon tampilan) ===
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Kiri: menu dan nama bulan
                Row(
                  children: const [
                    Icon(Icons.menu, color: Colors.black54),
                    SizedBox(width: 15),
                    Text(
                      'October',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                // Kanan: ikon kalender dan agenda
                Row(
                  children: const [
                    Icon(Icons.calendar_today_outlined, color: Colors.black54),
                    SizedBox(width: 15),
                    Icon(Icons.view_agenda_outlined, color: Colors.black54),
                  ],
                ),
              ],
            ),
          ),

          // === BARIS HARI DAN TANGGAL ===
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                // Baris nama-nama hari
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("SUN", style: TextStyle(color: Colors.grey)),
                    Text("MON", style: TextStyle(color: Colors.grey)),
                    Text("TUE", style: TextStyle(color: Colors.grey)),
                    Text("WED", style: TextStyle(color: Colors.grey)),
                    Text("THU", style: TextStyle(color: Colors.grey)),
                    Text("FRI", style: TextStyle(color: Colors.grey)),
                    Text("SAT", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 10),

                // Baris tanggal (minggu ini)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _dateItem("19", false),
                    _dateItem("20", false),
                    _dateItem("21", true), // tanggal aktif (hari ini)
                    _dateItem("22", false),
                    _dateItem("23", false),
                    _dateItem("24", false),
                    _dateItem("25", false),
                  ],
                ),

                const SizedBox(height: 8),
                // Ikon expand untuk memperluas tampilan kalender
                const Icon(Icons.expand_more, color: Colors.grey),
              ],
            ),
          ),

          // === ILUSTRASI DAN PESAN DI TENGAH LAYAR ===
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Gambar ilustrasi kalender
                  Flexible(
                    flex: 4,
                    child: Image.asset(
                      'assets/calendar.jpg', // pastikan path benar di pubspec.yaml
                      height: 130,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Pesan informasi
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35),
                    child: Text(
                      "You haven't connected your calendar yet. Connect now to manage all your meetings and events in one place.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Tombol untuk menghubungkan kalender
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.blue,
                    ),
                    label: const Text(
                      "Connect calendar",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // === WIDGET TANGGAL (LINGKARAN) ===
  Widget _dateItem(String day, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.blue
            : Colors.transparent, // warna latar tergantung aktif/tidak
        shape: BoxShape.circle, // bentuk lingkaran
      ),
      child: Text(
        day,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.black87, // warna teks
          fontWeight: isActive
              ? FontWeight.bold
              : FontWeight.normal, // tebal teks jika aktif
        ),
      ),
    );
  }
}
