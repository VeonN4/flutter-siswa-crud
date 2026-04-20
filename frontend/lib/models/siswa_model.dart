class Siswa {
  final int id;
  final String nama;
  final String kelas;
  final String nis;

  Siswa({
    required this.id,
    required this.nama,
    required this.kelas,
    required this.nis,
  });

  factory Siswa.fromJson(Map<String, dynamic> json) {
    return Siswa(
      id: json['id'] as int,
      nama: json['nama'] as String,
      kelas: json['kelas'] as String,
      nis: json['nis'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'kelas': kelas,
      'nis': nis,
    };
  }
}