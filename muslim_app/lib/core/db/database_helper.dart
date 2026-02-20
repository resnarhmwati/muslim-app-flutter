import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // =========================
  // GET DATABASE
  // =========================
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ramadhan.db');
    return _database!;
  }

  // =========================
  // INIT DB
  // =========================
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3, // 🔥 VERSION BARU (ADA KOLOM ALASAN)
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  // =========================
  // CREATE TABLE
  // =========================
  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE puasa (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      tanggal TEXT UNIQUE,
      status INTEGER,
      alasan TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE sholat (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      tanggal TEXT UNIQUE,
      subuh INTEGER,
      dzuhur INTEGER,
      ashar INTEGER,
      maghrib INTEGER,
      isya INTEGER,
      dhuha INTEGER,
      tahajud INTEGER,
      witir INTEGER
    )
    ''');

    await db.execute('''
    CREATE TABLE infak (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      tanggal TEXT,
      jumlah INTEGER,
      keterangan TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE ceramah (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      tanggal TEXT,
      judul TEXT,
      penceramah TEXT,
      isi TEXT
    )
    ''');
  }

  // =========================
  // UPGRADE DB
  // =========================
  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 3) {
      await db.execute("ALTER TABLE puasa ADD COLUMN alasan TEXT");
    }
  }

  // =========================
  // HELPER TANGGAL
  // =========================
  String today() {
    final now = DateTime.now();
    return "${now.year}-${now.month}-${now.day}";
  }

  // =========================
  // AUTO INSERT HARIAN
  // =========================
  Future<void> ensurePuasaToday() async {
    final db = await database;
    final res =
        await db.query('puasa', where: 'tanggal=?', whereArgs: [today()]);

    if (res.isEmpty) {
      await db.insert('puasa', {
        'tanggal': today(),
        'status': 0,
        'alasan': null,
      });
    }
  }

  Future<void> ensureSholatToday() async {
    final db = await database;
    final res =
        await db.query('sholat', where: 'tanggal=?', whereArgs: [today()]);

    if (res.isEmpty) {
      await db.insert('sholat', {
        'tanggal': today(),
        'subuh': 0,
        'dzuhur': 0,
        'ashar': 0,
        'maghrib': 0,
        'isya': 0,
        'dhuha': 0,
        'tahajud': 0,
        'witir': 0,
      });
    }
  }

  // =========================
  // PUASA
  // =========================
  Future<Map<String, dynamic>?> getPuasaToday() async {
    final db = await database;
    final res =
        await db.query('puasa', where: 'tanggal=?', whereArgs: [today()]);
    return res.isNotEmpty ? res.first : null;
  }

  Future<void> insertOrUpdatePuasa(
      String tanggal, int status, String? alasan) async {
    final db = await database;

    final existing = await db.query(
      'puasa',
      where: 'tanggal=?',
      whereArgs: [tanggal],
    );

    if (existing.isEmpty) {
      await db.insert('puasa', {
        'tanggal': tanggal,
        'status': status,
        'alasan': alasan,
      });
    } else {
      await db.update(
        'puasa',
        {
          'status': status,
          'alasan': alasan,
        },
        where: 'tanggal=?',
        whereArgs: [tanggal],
      );
    }
  }

  Future<int> totalPuasaBulanIni() async {
    final db = await database;
    final now = DateTime.now();
    final prefix = "${now.year}-${now.month}";

    final res = await db.rawQuery(
        "SELECT COUNT(*) as total FROM puasa WHERE tanggal LIKE '$prefix%' AND status = 1");

    return Sqflite.firstIntValue(res) ?? 0;
  }

  // =========================
  // SHOLAT
  // =========================
  Future<Map<String, dynamic>?> getSholatToday() async {
    final db = await database;
    final res =
        await db.query('sholat', where: 'tanggal=?', whereArgs: [today()]);
    return res.isNotEmpty ? res.first : null;
  }

  Future<void> updateSholat(String kolom, int nilai) async {
    final db = await database;
    await db.update(
      'sholat',
      {kolom: nilai},
      where: 'tanggal=?',
      whereArgs: [today()],
    );
  }

  // =========================
  // INFAK
  // =========================
  Future<void> insertInfak(int jumlah, String keterangan) async {
    final db = await database;
    await db.insert('infak', {
      'tanggal': today(),
      'jumlah': jumlah,
      'keterangan': keterangan,
    });
  }

  Future<List<Map<String, dynamic>>> getAllInfak() async {
    final db = await database;
    return await db.query('infak', orderBy: 'id DESC');
  }

  Future<int> totalInfakBulanIni() async {
    final db = await database;
    final now = DateTime.now();
    final prefix = "${now.year}-${now.month}";

    final res = await db.rawQuery(
        "SELECT SUM(jumlah) as total FROM infak WHERE tanggal LIKE '$prefix%'");

    return Sqflite.firstIntValue(res) ?? 0;
  }

  // =========================
  // CERAMAH
  // =========================
  Future<void> insertCeramah(
      String tanggal, String judul, String penceramah, String isi) async {
    final db = await database;
    await db.insert('ceramah', {
      'tanggal': tanggal,
      'judul': judul,
      'penceramah': penceramah,
      'isi': isi,
    });
  }

  Future<void> updateCeramah(
      int id, String judul, String penceramah, String isi) async {
    final db = await database;
    await db.update(
      'ceramah',
      {
        'judul': judul,
        'penceramah': penceramah,
        'isi': isi,
      },
      where: 'id=?',
      whereArgs: [id],
    );
  }

  Future<void> deleteCeramah(int id) async {
    final db = await database;
    await db.delete('ceramah', where: 'id=?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAllCeramah() async {
    final db = await database;
    return await db.query('ceramah', orderBy: 'tanggal DESC, id DESC');
  }
  /// ================= LAPORAN 30 HARI =================
Future<List<Map<String, dynamic>>> getRamadhanReport() async {
  final db = await instance.database;

  final result = await db.rawQuery('''
  SELECT 
    p.tanggal,
    p.status as puasa,
    IFNULL(s.subuh,0) + IFNULL(s.dzuhur,0) + IFNULL(s.ashar,0) + IFNULL(s.maghrib,0) + IFNULL(s.isya,0) as wajib,
    IFNULL(s.dhuha,0) + IFNULL(s.tahajud,0) + IFNULL(s.witir,0) as sunnah,
    IFNULL(SUM(i.jumlah),0) as infak
  FROM puasa p
  LEFT JOIN sholat s ON p.tanggal = s.tanggal
  LEFT JOIN infak i ON p.tanggal = i.tanggal
  GROUP BY p.tanggal
  ORDER BY p.tanggal ASC
  ''');

  return result;
}

/// ================= RAMADHAN DAY =================
int getRamadhanDay(String tanggal) {
  final parts = tanggal.split('-');
  final date = DateTime(
    int.parse(parts[0]),
    int.parse(parts[1]),
    int.parse(parts[2]),
  );

  final start = DateTime(2026, 2, 19); // START PUASA
  final diff = date.difference(start).inDays + 1;

  return diff < 1 ? 1 : diff;
}

}