import 'package:flutter/material.dart';
import '../models/profil_data.dart';
import 'halaman_edit.dart';
import 'package:url_launcher/url_launcher.dart';

class HalamanProfil extends StatefulWidget {
  const HalamanProfil({super.key});

  @override
  State<HalamanProfil> createState() => _HalamanProfilState();
}

class _HalamanProfilState extends State<HalamanProfil> {
  ProfilData profil = ProfilData(
    nama: "Maharani B'anica Putri",
    nim: '187241065',
    prodi: 'S1 Sistem Informasi',
    semester: 'Semester 4 (Tahun Kedua)',
    email: 'maharani@student.unair.ac.id',
    telepon: '+62 812-3456-7890',
    alamat: 'Surabaya, Jawa Timur',
    tentang:
        'Mahasiswa Sistem Informasi semester 4 yang berfokus pada pengembangan aplikasi mobile dan UI/UX design. Aktif dalam kegiatan riset teknologi dan komunitas developer kampus.',
    totalSks: 72,
    proyek: 5,
    sertifikat: 3,
    organisasi: 2,
    keahlian: ['Flutter', 'UI/UX', 'Figma', 'Python'],
  );

  void _showPesanDialog() {
    final TextEditingController pesanController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kirim Pesan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Kirim pesan ke ${profil.nama}',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pesanController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Tulis pesanmu di sini...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (pesanController.text.trim().isEmpty) return;
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  icon: const Icon(Icons.check_circle,
                      color: Colors.green, size: 48),
                  title: const Text('Pesan Terkirim!'),
                  content: const Text('Pesanmu berhasil dikirim.',
                      textAlign: TextAlign.center),
                  actions: [
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Oke'),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text('Kirim'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Student Profile',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            // ── Kartu Profil Utama ──────────────────
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Banner biru
                  Container(
                    height: 80,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                      ),
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20)),
                    ),
                  ),

                  Transform.translate(
                    offset: const Offset(0, -40),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundImage:
                                  const AssetImage('assets/rani.JPG'),
                              onBackgroundImageError: (_, __) {},
                              backgroundColor: Colors.blue.shade100,
                            ),
                            Positioned(
                              bottom: 2,
                              right: 2,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'MAHASISWA AKTIF',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              letterSpacing: 1,
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          profil.nama,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 4),

                        Text(
                          '${profil.prodi} • NIM ${profil.nim}',
                          style: const TextStyle(
                              fontSize: 13, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 16),

                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    final hasil = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            HalamanEdit(profil: profil),
                                      ),
                                    );
                                    if (hasil != null) {
                                      setState(() => profil = hasil);
                                    }
                                  },
                                  icon: const Icon(Icons.edit, size: 16),
                                  label: const Text('Edit Profil'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _showPesanDialog,
                                  icon: const Icon(Icons.message, size: 16),
                                  label: const Text('Pesan'),
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                final url = Uri.parse(
                                    'https://web-profile-delta-black.vercel.app/');
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url,
                                      mode: LaunchMode.externalApplication);
                                }
                              },
                              icon: const Icon(Icons.link, size: 16),
                              label: const Text('Lihat Portofolio'),
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Stats ───────────────────────────────
            Row(
              children: [
                _statCard('${profil.totalSks}', 'Total SKS'),
                const SizedBox(width: 12),
                _statCard('${profil.proyek}', 'Proyek'),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statCard('${profil.sertifikat}', 'Sertifikat'),
                const SizedBox(width: 12),
                _statCard('${profil.organisasi}', 'Organisasi'),
              ],
            ),

            const SizedBox(height: 16),

            // ── Tentang Saya ────────────────────────
            _sectionCard(
              icon: Icons.person_outline,
              title: 'Tentang Saya',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profil.tentang,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black87, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: profil.keahlian
                        .map((k) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(k,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue.shade700)),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Akademik ────────────────────────────
            _sectionCard(
              icon: Icons.school_outlined,
              title: 'Akademik',
              child: Column(
                children: [
                  _infoRow(Icons.account_balance_outlined, 'Universitas',
                      'Universitas Airlangga'),
                  _infoRow(Icons.business_outlined, 'Fakultas',
                      'Fakultas Sains dan Teknologi'),
                  _infoRow(Icons.calendar_today_outlined, 'Semester',
                      profil.semester),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Kontak ──────────────────────────────
            _sectionCard(
              icon: Icons.contact_mail_outlined,
              title: 'Kontak & Informasi',
              child: Column(
                children: [
                  _infoRow(Icons.email_outlined, 'Email', profil.email),
                  _infoRow(
                      Icons.phone_outlined, 'Telepon', profil.telepon),
                  _infoRow(Icons.location_on_outlined, 'Alamat',
                      profil.alamat),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String nilai, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(nilai,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue)),
            const SizedBox(height: 4),
            Text(label,
                style:
                    const TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue, size: 20),
              const SizedBox(width: 8),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.blue.shade300),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 2),
                Text(nilai,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}