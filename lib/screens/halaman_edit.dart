import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/profil_data.dart';

class HalamanEdit extends StatefulWidget {
  final ProfilData profil;

  const HalamanEdit({
    super.key,
    required this.profil,
  });

  @override
  State<HalamanEdit> createState() =>
      _HalamanEditState();
}

class _HalamanEditState
    extends State<HalamanEdit> {

  late TextEditingController
      namaController;

  late TextEditingController
      nimController;

  late TextEditingController
      prodiController;

  late TextEditingController
      emailController;

  late TextEditingController
      teleponController;

  late TextEditingController
      alamatController;

  late TextEditingController
      tentangController;

  String selectedSemester =
      'Semester 4';

  String? imagePath;

  @override
  void initState() {
    super.initState();

    namaController =
        TextEditingController(
      text: widget.profil.nama,
    );

    nimController =
        TextEditingController(
      text: widget.profil.nim,
    );

    prodiController =
        TextEditingController(
      text: widget.profil.prodi,
    );

    emailController =
        TextEditingController(
      text: widget.profil.email,
    );

    teleponController =
        TextEditingController(
      text: widget.profil.telepon,
    );

    alamatController =
        TextEditingController(
      text: widget.profil.alamat,
    );

    tentangController =
        TextEditingController(
      text: widget.profil.tentang,
    );

    selectedSemester =
        widget.profil.semester;

    imagePath =
        widget.profil.imagePath;
  }

  // PICK IMAGE
  Future<void> pickImage() async {

    final picker = ImagePicker();

    final picked =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null) {
      setState(() {
        imagePath = picked.path;
      });
    }
  }

  // SIMPAN
  void simpan() {

    final updatedProfil =
        ProfilData(
      nama:
          namaController.text,

      nim:
          nimController.text,

      prodi:
          prodiController.text,

      semester:
          selectedSemester,

      email:
          emailController.text,

      telepon:
          teleponController.text,

      alamat:
          alamatController.text,

      tentang:
          tentangController.text,

      totalSks:
          widget.profil.totalSks,

      proyek:
          widget.profil.proyek,

      sertifikat:
          widget.profil.sertifikat,

      organisasi:
          widget.profil.organisasi,

      keahlian:
          widget.profil.keahlian,

      imagePath:
          imagePath,
    );

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        icon: const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 48,
        ),

        title: const Text(
          'Berhasil',
        ),

        content: const Text(
          'Perubahan berhasil disimpan.',
        ),

        actions: [

          TextButton(
            onPressed: () {

              Navigator.pop(context);

              Navigator.pop(
                context,
                updatedProfil,
              );
            },

            child: const Text('OK'),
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
          'Edit Profil',
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            // FOTO PROFILE
            Stack(
              children: [

                GestureDetector(
                  onTap: pickImage,

                  child: CircleAvatar(
                    radius: 55,

                    backgroundImage:
                        imagePath != null
                            ? NetworkImage(
                                imagePath!,
                              )
                            : const AssetImage(
                                    'assets/rani.JPG',
                                  )
                                as ImageProvider,
                  ),
                ),

                Positioned(
                  bottom: 0,
                  right: 0,

                  child: GestureDetector(
                    onTap: pickImage,

                    child: Container(
                      padding:
                          const EdgeInsets.all(8),

                      decoration:
                          BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,

                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),

                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // NAMA
            TextField(
              controller:
                  namaController,

              decoration:
                  const InputDecoration(
                labelText:
                    'Nama Lengkap',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // NIM
            TextField(
              controller:
                  nimController,

              readOnly: true,

              decoration:
                  const InputDecoration(
                labelText: 'NIM',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // PRODI
            TextField(
              controller:
                  prodiController,

              readOnly: true,

              decoration:
                  const InputDecoration(
                labelText:
                    'Program Studi',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // SEMESTER
            DropdownButtonFormField(
              value:
                  selectedSemester,

              items: List.generate(
                8,

                (index) =>
                    DropdownMenuItem(
                  value:
                      'Semester ${index + 1}',

                  child: Text(
                    'Semester ${index + 1}',
                  ),
                ),
              ),

              onChanged: (value) {
                setState(() {
                  selectedSemester =
                      value!;
                });
              },

              decoration:
                  const InputDecoration(
                labelText:
                    'Semester',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // EMAIL
            TextField(
              controller:
                  emailController,

              decoration:
                  const InputDecoration(
                labelText:
                    'Email',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // TELEPON
            TextField(
              controller:
                  teleponController,

              decoration:
                  const InputDecoration(
                labelText:
                    'Telepon',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // ALAMAT
            TextField(
              controller:
                  alamatController,

              decoration:
                  const InputDecoration(
                labelText:
                    'Alamat',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // TENTANG
            TextField(
              controller:
                  tentangController,

              maxLines: 4,

              decoration:
                  const InputDecoration(
                labelText:
                    'Tentang Saya',

                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // BUTTON
            Row(
              children: [

                // BATAL
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {

                      Navigator.pop(context);

                    },

                    style:
                        OutlinedButton.styleFrom(
                      foregroundColor:
                          Colors.red,

                      side:
                          const BorderSide(
                        color: Colors.red,
                      ),

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 16,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),
                    ),

                    child: const Text(
                      'Batal',
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // SIMPAN
                Expanded(
                  child: ElevatedButton(
                    onPressed: simpan,

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.blue,

                      foregroundColor:
                          Colors.white,

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 16,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),
                    ),

                    child: const Text(
                      'Simpan',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}