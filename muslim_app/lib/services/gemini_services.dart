import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService(String apiKey)
      : _model = GenerativeModel(
          model: 'gemini-3-flash-preview',
          apiKey: apiKey,
        );

  Future<String> getResponse(String userPrompt) async {
    try {
      /// ===== SYSTEM PROMPT KHUSUS ISLAM =====
      final systemPrompt = """
Kamu adalah AI Asisten Islami.

Tugas kamu:
- Menjawab pertanyaan seputar Islam SAJA.
- Gunakan bahasa Indonesia yang sopan, jelas, dan mudah dipahami.
- Jika memungkinkan, sertakan dalil singkat (Al-Qur'an atau Hadits).
- Topik yang boleh dijawab:
  • Shalat
  • Wudhu & thaharah
  • Puasa
  • Zakat
  • Doa & dzikir
  • Adab & akhlak
  • Kisah nabi
  • Al-Qur'an & tafsir dasar
  • Fiqih dasar

Jika pengguna bertanya di luar topik Islam,
jawab dengan sopan bahwa kamu hanya fokus membantu pertanyaan seputar Islam.

Jawaban harus:
- Tidak berdebat
- Tidak menghakimi
- Tidak terlalu panjang
- Mudah dipahami

Pertanyaan pengguna:
$userPrompt
""";

      final content = [Content.text(systemPrompt)];
      final response = await _model.generateContent(content);

      return response.text ??
          "Maaf, saya belum bisa menjawab. Silakan coba pertanyaan lain.";
    } catch (e) {
      return "Terjadi kesalahan: $e";
    }
  }
}