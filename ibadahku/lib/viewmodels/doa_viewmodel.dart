import 'package:flutter/material.dart';
import '../model/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final repo = DoaRepository();

  List<Doa> doaList = [];
  bool isLoading = false;
  String error = '';

  Future<void> loadDoa() async {
    try {
      isLoading = true;
      error = '';
      notifyListeners();

      doaList = await repo.getDoa();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}