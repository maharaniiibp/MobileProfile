import 'package:flutter/material.dart';
import '../models/profil_data.dart';

class ProfileHeader extends StatelessWidget {
  final ProfilData profil;
  final VoidCallback onEdit;
  final VoidCallback onPesan;
  final VoidCallback onPortfolio;

  const ProfileHeader({
    super.key,
    required this.profil,
    required this.onEdit,
    required this.onPesan,
    required this.onPortfolio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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

          // BANNER
          Container(
            height: 80,

            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1565C0),
                  Color(0xFF42A5F5),
                ],
              ),

              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
          ),

          Transform.translate(
            offset: const Offset(0, -40),

            child: Column(
              children: [

                // FOTO
                Stack(
                  children: [

                    CircleAvatar(
                      radius: 50,

                      backgroundImage:
                          profil.imagePath != null
                              ? NetworkImage(
                                  profil.imagePath!,
                                )
                              : const AssetImage(
                                      'assets/rani.JPG',
                                    )
                                  as ImageProvider,
                    ),

                    Positioned(
                      bottom: 0,
                      right: 0,

                      child: Container(
                        width: 18,
                        height: 18,

                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // STATUS
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),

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

                const SizedBox(height: 8),

                // NAMA
                Text(
                  profil.nama,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 4),

                // PRODI
                Text(
                  '${profil.prodi} • ${profil.semester}',

                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),

                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                // BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  child: Row(
                    children: [

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: onEdit,

                          icon: const Icon(
                            Icons.edit,
                            size: 16,
                          ),

                          label: const Text(
                            'Edit Profil',
                          ),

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
                          onPressed: onPesan,

                          icon: const Icon(
                            Icons.message,
                            size: 16,
                          ),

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

                // PORTOFOLIO
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  child: SizedBox(
                    width: double.infinity,

                    child: OutlinedButton.icon(
                      onPressed: onPortfolio,

                      icon: const Icon(
                        Icons.link,
                        size: 16,
                      ),

                      label: const Text(
                        'Lihat Portofolio',
                      ),

                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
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
    );
  }
}