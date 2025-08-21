import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Halaman Homepage sekarang menjadi StatelessWidget yang simpel
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  int _selectedIndex = 0;

  // Siapkan daftar halaman yang akan ditampilkan
  static final List<Widget> _pages = <Widget>[
    const Dashboard(), // Halaman utama/dashboard
    const Galeri(),
    const About(),
    const Prestasi(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color.fromARGB(255, 121, 0, 151);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Aplikasi XI RPL 2"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // Hapus padding atas default
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 16), // Padding atas disesuaikan
              decoration: const BoxDecoration(
                color: primaryColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 38,
                      backgroundImage: AssetImage("assets/images/rpl.png"),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "XI RPL 2",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Made by Ebin",
                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
              child: Center(
                child: Text(
                  'Jadwal Pelajaran',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              ),
            ),
            ListTile(
              title: const Center(child: Text("Hari Senin")),
              onTap: () {
                Navigator.pop(context); // Tutup drawer sebelum pindah halaman
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Senin()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Selasa")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Selasa()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Rabu")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Rabu()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Kamis")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Kamis()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Jumat")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Jumat()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Sabtu")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Sabtu()));
              },
            ),
            ListTile(
              title: const Center(child: Text("Hari Minggu")),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Minggu()));
              },
            ),
            const Divider(),
            ListTile(
              title: const Text("Kembali"),
              leading: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // BAGIAN BOTTOM NAVIGATION BAR YANG DITAMBAHKAN
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Galeri',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: 'Prestasi',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // Penting agar semua label terlihat
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color.fromARGB(255, 121, 0, 151);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/gambar.png",
              height: 150,
            ),
            const SizedBox(height: 24),
            const Text(
              'Selamat Datang di Aplikasi XI RPL 2!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Gunakan menu di bawah untuk navigasi atau menu samping untuk jadwal pelajaran.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Model untuk menyimpan detail setiap pelajaran
class Pelajaran {
  final String nama;
  final String guru;
  final String jam;

  const Pelajaran({required this.nama, required this.guru, required this.jam});
}

// Base class untuk halaman jadwal yang sudah diperbarui
abstract class JadwalPage extends StatelessWidget {
  final String hari;
  final List<Pelajaran> jadwalPelajaran;

  const JadwalPage({super.key, required this.hari, required this.jadwalPelajaran});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color.fromARGB(255, 121, 0, 151);

    return Scaffold(
      appBar: AppBar(
        title: Text("Jadwal Hari $hari"),
        backgroundColor: primaryColor,
      ),
      body: ListView.builder(
        itemCount: jadwalPelajaran.length,
        itemBuilder: (context, index) {
          final pelajaran = jadwalPelajaran[index];

          if (pelajaran.nama.toLowerCase() == 'libur') {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey[200],
              child: const ListTile(
                title: Center(
                  child: Text(
                    "🎉 Libur 🎉",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            );
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: primaryColor,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(
                pelajaran.nama,
                style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: "Poppins"),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.person_outline, size: 16, color: Colors.grey[700]),
                        const SizedBox(width: 8),
                        Text(pelajaran.guru),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time_outlined, size: 16, color: Colors.grey[700]),
                        const SizedBox(width: 8),
                        Text(pelajaran.jam),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final jadwalText = jadwalPelajaran.map((p) {
            if (p.nama.toLowerCase() == 'libur') return "Libur";
            return "${p.nama} (${p.guru}) - ${p.jam}";
          }).join('\n');

          Clipboard.setData(ClipboardData(text: jadwalText)).then((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Jadwal berhasil disalin!')),
            );
          });
        },
        backgroundColor: primaryColor,
        child: const Icon(Icons.copy_all),
      ),
    );
  }
}

// Definisi kelas untuk setiap hari
class Senin extends JadwalPage {
  const Senin({super.key})
      : super(
            hari: "Senin",
            jadwalPelajaran: const [
              Pelajaran(nama: 'Upacara', guru: 'Pembina OSIS', jam: '07:00 - 07:45'),
              Pelajaran(nama: 'PJOK', guru: 'Pak Arifin', jam: '07:45 - 09:15'),
              Pelajaran(nama: 'Sejarah', guru: 'Bu Retno', jam: '09:15 - 10:45'),
              Pelajaran(nama: 'PKN', guru: 'Bu Esti', jam: '11:00 - 12:30'),
              Pelajaran(nama: 'Basis Data', guru: 'Pak Rofiq', jam: '13:00 - 15:00'),
            ]);
}

class Selasa extends JadwalPage {
  const Selasa({super.key})
      : super(
            hari: "Selasa",
            jadwalPelajaran: const [
              Pelajaran(nama: 'Shalat Dhuha', guru: 'Guru PAI', jam: '07:00 - 07:45'),
              Pelajaran(nama: 'Matematika', guru: 'Bu Dian', jam: '07:45 - 09:15'),
              Pelajaran(nama: 'BK', guru: 'Bu Lilik', jam: '09:15 - 10:00'),
              Pelajaran(nama: 'Pemrograman Web', guru: 'Pak Fikri', jam: '10:15 - 12:30'),
            ]);
}

class Rabu extends JadwalPage {
  const Rabu({super.key})
      : super(
            hari: "Rabu",
            jadwalPelajaran: const [
              Pelajaran(nama: 'Pemrograman Perangkat Bergerak', guru: 'Pak Iqbal', jam: '07.00-09.00'),
              Pelajaran(nama: 'PJOK', guru: 'Pak Arifin', jam: '07:45 - 09:15'),
              Pelajaran(nama: 'Sejarah', guru: 'Bu Retno', jam: '09:15 - 10:45'),
              Pelajaran(nama: 'PKN', guru: 'Bu Esti', jam: '11:00 - 12:30'),
              Pelajaran(nama: 'Basis Data', guru: 'Pak Rofiq', jam: '13:00 - 15:00'),
            ]);
}

class Kamis extends JadwalPage {
  const Kamis({super.key})
      : super(
            hari: "Kamis",
            jadwalPelajaran: const [
              Pelajaran(nama: 'Pemrograman Perangkat Bergerak', guru: 'Pak Iqbal', jam: '07.00-09.00'),
              Pelajaran(nama: 'PJOK', guru: 'Pak Arifin', jam: '07:45 - 09:15'),
              Pelajaran(nama: 'Sejarah', guru: 'Bu Retno', jam: '09:15 - 10:45'),
              Pelajaran(nama: 'PKN', guru: 'Bu Esti', jam: '11:00 - 12:30'),
              Pelajaran(nama: 'Basis Data', guru: 'Pak Rofiq', jam: '13:00 - 15:00'),
            ]);
}

class Jumat extends JadwalPage {
  const Jumat({super.key})
      : super(
            hari: "Jumat",
            jadwalPelajaran: const [
              Pelajaran(nama: 'Pemrograman Perangkat Bergerak', guru: 'Pak Iqbal', jam: '07.00-09.00'),
              Pelajaran(nama: 'PJOK', guru: 'Pak Arifin', jam: '07:45 - 09:15'),
              Pelajaran(nama: 'Sejarah', guru: 'Bu Retno', jam: '09:15 - 10:45'),
              Pelajaran(nama: 'PKN', guru: 'Bu Esti', jam: '11:00 - 12:30'),
              Pelajaran(nama: 'Basis Data', guru: 'Pak Rofiq', jam: '13:00 - 15:00'),
            ]);
}

class Sabtu extends JadwalPage {
  const Sabtu({super.key})
      : super(
            hari: "Sabtu",
            jadwalPelajaran: const [
              Pelajaran(nama: 'libur', guru: '', jam: '-'),
            ]);
}

class Minggu extends JadwalPage {
  const Minggu({super.key})
      : super(
            hari: "Minggu",
            jadwalPelajaran: const [
              Pelajaran(nama: 'libur', guru: '', jam: '-'),
            ]);
}

// Halaman Galeri yang diperbarui dengan grid view dan animasi
// Halaman Galeri yang diperbarui dengan grid view
class Galeri extends StatefulWidget {
  const Galeri({super.key});

  @override
  State<Galeri> createState() => _GaleriState();
}

class _GaleriState extends State<Galeri> {
  // Gunakan asset lokal atau placeholder
  final List<String> imageAssets = [
    'assets/images/gallery_placeholder1.png',
    'assets/images/gallery_placeholder2.png',
    'assets/images/gallery_placeholder3.png',
    'assets/images/gallery_placeholder4.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeri Kelas'),
        backgroundColor: const Color.fromARGB(255, 121, 0, 151),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
        ),
        itemCount: imageAssets.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2, // Kurangi elevation untuk performa
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageAssets[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 40, color: Colors.grey),
                  );
                },
                frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                  if (wasSynchronouslyLoaded) {
                    return child;
                  }
                  return AnimatedOpacity(
                    opacity: frame == null ? 0 : 1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: child,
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

// Halaman About yang diperbarui dengan informasi lebih lengkap
class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color.fromARGB(255, 121, 0, 151);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: primaryColor,
                child: Icon(Icons.school, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Aplikasi XI RPL 2',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Versi 1.0.0',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Deskripsi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Aplikasi ini dibuat untuk membantu siswa kelas XI RPL 2 dalam mengakses informasi jadwal pelajaran, galeri kegiatan kelas, dan informasi penting lainnya.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),
            const Text(
              'Fitur Utama',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.schedule, color: primaryColor),
              title: const Text('Jadwal Pelajaran'),
              subtitle: const Text('Akses jadwal pelajaran harian dengan mudah'),
            ),
            ListTile(
              leading: Icon(Icons.photo_library, color: primaryColor),
              title: const Text('Galeri Kegiatan'),
              subtitle: const Text('Lihat dokumentasi kegiatan kelas'),
            ),
            ListTile(
              leading: Icon(Icons.star, color: primaryColor),
              title: const Text('Prestasi'),
              subtitle: const Text('Catatan prestasi siswa dan kelas'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pengembang',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.person, color: primaryColor),
              title: const Text('Ebin'),
              subtitle: const Text('Developer & Designer'),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Prestasi yang diperbarui dengan daftar prestasi
class Prestasi extends StatefulWidget {
  const Prestasi({super.key});

  @override
  State<Prestasi> createState() => _PrestasiState();
}

class _PrestasiState extends State<Prestasi> {
  final List<Map<String, dynamic>> achievements = [
    {
      'title': 'Juara 1 Lomba Coding',
      'description': 'Memenangkan kompetisi coding tingkat sekolah',
      'date': '12 Januari 2024',
      'icon': Icons.code,
      'color': Colors.blue,
    },
    {
      'title': 'Juara 2 Web Design',
      'description': 'Meraih peringkat kedua dalam lomba desain web',
      'date': '28 Februari 2024',
      'icon': Icons.web,
      'color': Colors.green,
    },
    {
      'title': 'Juara Harapan Robotik',
      'description': 'Partisipasi dalam kompetisi robotik daerah',
      'date': '15 Maret 2024',
      'icon': Icons.smart_toy,
      'color': Colors.orange,
    },
    {
      'title': 'Sertifikasi Java',
      'description': '20 siswa mendapatkan sertifikasi Java dasar',
      'date': '5 April 2024',
      'icon': Icons.card_membership,
      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prestasi Kelas'),
        backgroundColor: const Color.fromARGB(255, 121, 0, 151),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: achievement['color'].withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(achievement['icon'], color: achievement['color']),
              ),
              title: Text(
                achievement['title'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(achievement['description']),
                  const SizedBox(height: 8),
                  Text(
                    achievement['date'],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Aksi ketika item prestasi diklik
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Aksi untuk menambah prestasi
        },
        backgroundColor: const Color.fromARGB(255, 121, 0, 151),
        child: const Icon(Icons.add),
      ),
    );
  }
}