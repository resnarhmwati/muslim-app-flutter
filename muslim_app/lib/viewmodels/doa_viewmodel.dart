import 'package:flutter/material.dart';
import '../model/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final DoaRepository _repository = DoaRepository();
  List<Doa> _doaList = [];
  bool _isLoading = false;
  String _error = '';

  List<Doa> get doaList => _doaList;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadDoa() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _doaList = await _repository.fetchDoaList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}