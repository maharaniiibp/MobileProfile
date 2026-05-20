import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/profil_data.dart';
import '../widgets/profile_header.dart';
import '../widgets/stat_card.dart';
import '../widgets/section_card.dart';
import '../widgets/info_row.dart';

import 'halaman_edit.dart';

class HalamanProfil extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HalamanProfil({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HalamanProfil> createState() =>
      _HalamanProfilState();
}

class _HalamanProfilState
    extends State<HalamanProfil> {

  ProfilData profil = ProfilData(
    nama: "Maharani B'anica Putri",
    nim: '187241065',
    prodi: 'Sistem Informasi',
    semester: 'Semester 4',
    email: 'maharani@student.unair.ac.id',
    telepon: '+62 8123456789',
    alamat: 'Surabaya, Jawa Timur',

    tentang:
        'Mahasiswa Sistem Informasi yang fokus pada mobile development dan UI/UX Design.',

    totalSks: 72,
    proyek: 5,
    sertifikat: 3,
    organisasi: 2,

    keahlian: [
      'Flutter',
      'UI/UX',
      'Figma',
      'Python',
    ],
  );

  // DIALOG PESAN
  void _showPesanDialog() {
    final TextEditingController
        pesanController =
        TextEditingController();

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text(
          'Kirim Pesan',
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            TextField(
              controller: pesanController,
              maxLines: 4,

              decoration: InputDecoration(
                hintText:
                    'Tulis pesanmu di sini...',

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Batal'),
          ),

          ElevatedButton(
            onPressed: () {

              Navigator.pop(context);

              showDialog(
                context: context,

                builder: (_) =>
                    const AlertDialog(
                  icon: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 48,
                  ),

                  title: Text(
                    'Pesan Terkirim!',
                  ),

                  content: Text(
                    'Pesan berhasil dikirim.',
                  ),
                ),
              );
            },

            child: const Text('Kirim'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Student Profile',
        ),

        actions: [

          // THEME BUTTON
          IconButton(
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

            onPressed:
                widget.toggleTheme,
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            // HEADER
            ProfileHeader(
              profil: profil,

              onEdit: () async {

                final hasil =
                    await Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        HalamanEdit(
                      profil: profil,
                    ),
                  ),
                );

                if (hasil != null) {
                  setState(() {
                    profil = hasil;
                  });
                }
              },

              onPesan:
                  _showPesanDialog,

              onPortfolio: () async {

                final url = Uri.parse(
                  'https://web-profile-delta-black.vercel.app/',
                );

                await launchUrl(url);
              },
            ),

            const SizedBox(height: 20),

            // STAT CARD
            Row(
              children: const [

                StatCard(
                  nilai: '72',
                  label: 'Total SKS',

                  description:
                      'Mahasiswa telah menyelesaikan 72 SKS.',
                ),

                SizedBox(width: 12),

                StatCard(
                  nilai: '5',
                  label: 'Proyek',

                  description:
                      'Mahasiswa telah menyelesaikan 5 proyek aplikasi.',
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: const [

                StatCard(
                  nilai: '3',
                  label: 'Sertifikat',

                  description:
                      'Mahasiswa memiliki 3 sertifikat pelatihan.',
                ),

                SizedBox(width: 12),

                StatCard(
                  nilai: '2',
                  label: 'Organisasi',

                  description:
                      'Mahasiswa aktif di 2 organisasi kampus.',
                ),
              ],
            ),

            const SizedBox(height: 20),

            // TENTANG
            SectionCard(
              icon:
                  Icons.person_outline,

              title:
                  'Tentang Saya',

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    profil.tentang,

                    style:
                        const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,

                    children: profil
                        .keahlian
                        .map(
                          (skill) =>
                              Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal:
                                  12,
                              vertical: 6,
                            ),

                            decoration:
                                BoxDecoration(
                              color: Colors
                                  .blue
                                  .shade50,

                              borderRadius:
                                  BorderRadius.circular(
                                20,
                              ),
                            ),

                            child: Text(
                              skill,

                              style:
                                  TextStyle(
                                fontSize:
                                    12,

                                color: Colors
                                    .blue
                                    .shade700,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // AKADEMIK
            SectionCard(
              icon:
                  Icons.school_outlined,

              title: 'Akademik',

              child: Column(
                children: [

                  InfoRow(
                    icon: Icons
                        .account_balance_outlined,

                    label:
                        'Universitas',

                    nilai:
                        'Universitas Airlangga',
                  ),

                  InfoRow(
                    icon:
                        Icons.business,

                    label:
                        'Fakultas',

                    nilai:
                        'Fakultas Sains dan Teknologi',
                  ),

                  InfoRow(
                    icon: Icons
                        .calendar_today,

                    label:
                        'Semester',

                    nilai:
                        profil.semester,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // KONTAK
            SectionCard(
              icon: Icons
                  .contact_mail_outlined,

              title:
                  'Kontak & Informasi',

              child: Column(
                children: [

                  InfoRow(
                    icon:
                        Icons.email,

                    label: 'Email',

                    nilai:
                        profil.email,
                  ),

                  InfoRow(
                    icon:
                        Icons.phone,

                    label:
                        'Telepon',

                    nilai:
                        profil.telepon,
                  ),

                  InfoRow(
                    icon: Icons
                        .location_on,

                    label:
                        'Alamat',

                    nilai:
                        profil.alamat,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}