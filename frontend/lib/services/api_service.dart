import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/siswa_model.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000';

  Future<List<Siswa>> getSiswa() async {
    final response = await http.get(Uri.parse('$baseUrl/siswa'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Siswa.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load students');
    }
  }

  Future<Siswa> addSiswa(String nama, String kelas, String nis) async {
    final response = await http.post(
      Uri.parse('$baseUrl/siswa'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'nama': nama,
        'kelas': kelas,
        'nis': nis,
      }),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return Siswa.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add student');
    }
  }

  Future<void> deleteSiswa(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/siswa/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete student');
    }
  }
}