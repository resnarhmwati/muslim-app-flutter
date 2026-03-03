import '../model/doa_model.dart';
import '../services/doa_remote_datasource.dart';
import '../services/doa_local_datasource.dart';

class DoaRepository {
  final remote = DoaRemoteDataSource();
  final local = DoaLocalDataSource();

  Future<List<Doa>> getDoa() async {
    try {
      final remoteData = await remote.fetchDoa();
      await local.cacheDoa(remoteData);
      return remoteData;
    } catch (_) {
      final cached = local.getCachedDoa();
      if (cached.isNotEmpty) return cached;
      throw Exception("Tidak ada koneksi & cache kosong");
    }
  }
}