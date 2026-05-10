import 'package:flutter/material.dart';
import '../models/profil_data.dart';

class HalamanEdit extends StatefulWidget {
  final ProfilData profil;
  const HalamanEdit({super.key, required this.profil});

  @override
  State<HalamanEdit> createState() => _HalamanEditState();
}

class _HalamanEditState extends State<HalamanEdit> {
  late TextEditingController _namaController;
  late TextEditingController _nimController;
  late TextEditingController _prodiController;
  late TextEditingController _semesterController;
  late TextEditingController _emailController;
  late TextEditingController _teleponController;
  late TextEditingController _alamatController;
  late TextEditingController _tentangController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.profil.nama);
    _nimController = TextEditingController(text: widget.profil.nim);
    _prodiController = TextEditingController(text: widget.profil.prodi);
    _semesterController = TextEditingController(text: widget.profil.semester);
    _emailController = TextEditingController(text: widget.profil.email);
    _teleponController = TextEditingController(text: widget.profil.telepon);
    _alamatController = TextEditingController(text: widget.profil.alamat);
    _tentangController = TextEditingController(text: widget.profil.tentang);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    _semesterController.dispose();
    _emailController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _tentangController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (_namaController.text.trim().isEmpty ||
        _nimController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama dan NIM tidak boleh kosong!')),
      );
      return;
    }
    Navigator.pop(
      context,
      ProfilData(
        nama: _namaController.text.trim(),
        nim: _nimController.text.trim(),
        prodi: _prodiController.text.trim(),
        semester: _semesterController.text.trim(),
        email: _emailController.text.trim(),
        telepon: _teleponController.text.trim(),
        alamat: _alamatController.text.trim(),
        tentang: _tentangController.text.trim(),
        totalSks: widget.profil.totalSks,
        proyek: widget.profil.proyek,
        sertifikat: widget.profil.sertifikat,
        organisasi: widget.profil.organisasi,
        keahlian: widget.profil.keahlian,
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Student Profile',
          style: TextStyle(
              color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 56,
                    backgroundImage: const AssetImage('assets/rani.JPG'),
                    onBackgroundImageError: (_, __) {},
                    backgroundColor: Colors.blue.shade100,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.camera_alt,
                          color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Text(widget.profil.nama,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            Text('${widget.profil.prodi} • ${widget.profil.semester}',
                style: const TextStyle(fontSize: 13, color: Colors.grey)),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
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
                  _formField(label: 'Full Name', controller: _namaController, icon: Icons.person_outline, hint: 'Masukkan nama lengkap'),
                  _formField(label: 'Student ID (NIM)', controller: _nimController, icon: Icons.fingerprint, hint: 'Masukkan NIM', keyboardType: TextInputType.number),
                  _formField(label: 'Study Program', controller: _prodiController, icon: Icons.school_outlined, hint: 'Masukkan program studi'),
                  _formField(label: 'Institutional Email', controller: _emailController, icon: Icons.email_outlined, hint: 'Masukkan email kampus', keyboardType: TextInputType.emailAddress),
                  _formField(label: 'Current Semester', controller: _semesterController, icon: Icons.calendar_today_outlined, hint: 'Masukkan semester'),
                  _formField(label: 'Telepon', controller: _teleponController, icon: Icons.phone_outlined, hint: 'Masukkan nomor telepon', keyboardType: TextInputType.phone),
                  _formField(label: 'Alamat', controller: _alamatController, icon: Icons.location_on_outlined, hint: 'Masukkan alamat'),
                  _formField(label: 'Tentang Saya', controller: _tentangController, icon: Icons.info_outline, hint: 'Ceritakan tentang dirimu', maxLines: 3, isLast: true),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: const Text('Simpan Perubahan'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: const Text('Batal'),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _formField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue)),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              maxLines: maxLines,
              decoration: InputDecoration(
                prefixIcon: Icon(icon, color: Colors.grey, size: 20),
                hintText: hint,
                hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}