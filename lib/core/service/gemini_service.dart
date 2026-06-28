import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  late final GenerativeModel _model;
  
  GeminiService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'MASUKKAN_API_KEY_ANDA_DI_SINI') {
      throw Exception('API Key Gemini tidak ditemukan atau belum disetting di .env');
    }
    
    // Inisialisasi model multimodal gemini-1.5-flash
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
    );
  }

  /// Menganalisis gambar sawit beserta heatmap Grad-CAM nya
  Future<String> analyzeGradCam(File originalImage, File heatmapImage, String prediction) async {
    try {
      final originalBytes = await originalImage.readAsBytes();
      final heatmapBytes = await heatmapImage.readAsBytes();
      
      final prompt = TextPart(
        'Anda adalah seorang pakar botani dan ahli kelapa sawit. '
        'Gambar pertama adalah foto tandan buah sawit asli. '
        'Gambar kedua adalah heatmap Grad-CAM dari model CNN yang memprediksi bahwa sawit ini masuk dalam kategori "$prediction". '
        'Jelaskan dengan bahasa Indonesia yang sederhana dan mudah dimengerti oleh petani, '
        'mengapa model memprediksi "$prediction" berdasarkan area yang paling terang (merah/kuning) pada heatmap. '
        'Apa ciri-ciri visual di area tersebut yang mendasarinya?'
      );

      final imageParts = [
        DataPart('image/jpeg', originalBytes),
        DataPart('image/jpeg', heatmapBytes),
      ];

      final response = await _model.generateContent([
        Content.multi([prompt, ...imageParts])
      ]);

      return response.text ?? 'Tidak ada penjelasan yang dihasilkan.';
    } catch (e) {
      return 'Gagal menganalisis gambar: ${e.toString()}';
    }
  }
}
