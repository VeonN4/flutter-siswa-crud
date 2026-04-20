import 'package:flutter/foundation.dart';
import '../models/siswa_model.dart';
import '../services/api_service.dart';

class SiswaViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Siswa> _siswaList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Siswa> get siswaList => _siswaList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchSiswa() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _siswaList = await _apiService.getSiswa();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addSiswa(String nama, String kelas, String nis) async {
    try {
      await _apiService.addSiswa(nama, kelas, nis);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteSiswa(int id) async {
    try {
      await _apiService.deleteSiswa(id);
      _siswaList.removeWhere((siswa) => siswa.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}