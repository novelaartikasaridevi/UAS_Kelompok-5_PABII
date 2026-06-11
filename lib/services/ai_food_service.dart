import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

/// Model hasil AI
class FoodAiResult {
  final String category;
  final String description;

  FoodAiResult({
    required this.category,
    required this.description,
  });
}

class AiFoodService {
  static String get apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';

  Future<FoodAiResult> analyzeFoodImage(Uint8List imageBytes) async {
    try {
      // convert image ke base64
      final base64Image = base64Encode(imageBytes);

      final url =
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey';

      final body = jsonEncode({
        "contents": [
          {
            "parts": [
              {
                "text":
                    """
Analisis gambar makanan ini.

Tentukan SATU kategori yang paling sesuai dari daftar berikut:

- Burger
- Pizza
- Pasta
- Drink
- Chicken

Kemudian buat deskripsi menu yang menarik untuk aplikasi restoran.

Format output WAJIB:

Kategori: [kategori]
Deskripsi: [deskripsi]
"""
              },
              {
                "inlineData": {
                  "mimeType": "image/jpeg",
                  "data": base64Image
                }
              }
            ]
          }
        ]
      });

      final response = await http
          .post(
            Uri.parse(url),
            headers: {
              'Content-Type': 'application/json',
            },
            body: body,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode != 200) {
        throw Exception(
          'Gemini Error ${response.statusCode}\n${response.body}',
        );
      }

      final jsonResponse = jsonDecode(response.body);
      final text = _extractTextFromResponse(jsonResponse);

      if (text.isEmpty) {
        throw Exception('Gemini tidak mengembalikan hasil.');
      }

      String category = 'Lainnya';
      String description = '';

      final lines = text.split('\n');

      for (final line in lines) {
        final lower = line.toLowerCase();

        if (lower.startsWith('kategori:')) {
          category = line.substring(9).trim();
        }

        if (lower.startsWith('deskripsi:')) {
          description = line.substring(10).trim();
        }
      }

      if (description.isEmpty) {
        description = text.trim();
      }

      return FoodAiResult(
        category: category,
        description: description,
      );
    } on TimeoutException {
      throw Exception('Request timeout. Silakan coba lagi.');
    } catch (e) {
      throw Exception('Gagal menganalisis gambar: $e');
    }
  }

  String _extractTextFromResponse(Map<String, dynamic> jsonResponse) {
    String extract(dynamic node) {
      if (node == null) return '';
      if (node is String) return node.trim();
      if (node is Map<String, dynamic>) {
        if (node['text'] is String) {
          return node['text'].trim();
        }
        if (node['parts'] is List) {
          return (node['parts'] as List)
              .map(extract)
              .where((part) => part.isNotEmpty)
              .join('\n')
              .trim();
        }
        if (node['content'] != null) {
          return extract(node['content']);
        }
      }
      if (node is List) {
        return node
            .map(extract)
            .where((part) => part.isNotEmpty)
            .join('\n')
            .trim();
      }
      return '';
    }

    if (jsonResponse['candidates'] is List &&
        (jsonResponse['candidates'] as List).isNotEmpty) {
      for (final candidate in jsonResponse['candidates'] as List) {
        final text = extract(candidate);
        if (text.isNotEmpty) return text;
      }
    }

    if (jsonResponse['content'] != null) {
      final text = extract(jsonResponse['content']);
      if (text.isNotEmpty) return text;
    }

    return '';
  }
}