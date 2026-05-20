class ProfilData {
  String nama;
  String nim;
  String prodi;
  String semester;
  String email;
  String telepon;
  String alamat;
  String tentang;

  int totalSks;
  int proyek;
  int sertifikat;
  int organisasi;

  List<String> keahlian;

  // FOTO PROFILE
  String? imagePath;

  ProfilData({
    required this.nama,
    required this.nim,
    required this.prodi,
    required this.semester,
    required this.email,
    required this.telepon,
    required this.alamat,
    required this.tentang,
    required this.totalSks,
    required this.proyek,
    required this.sertifikat,
    required this.organisasi,
    required this.keahlian,
    this.imagePath,
  });
}