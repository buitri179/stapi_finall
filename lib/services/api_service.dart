// lib/services/api_service.dart

// Thay thế toàn bộ nội dung file bằng code này.

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';

class ApiService {
  // URL API của Strapi
  // ?populate=* là RẤT QUAN TRỌNG để Strapi trả về cả dữ liệu của hình ảnh
  final String apiUrl = "${STRAPI_BASE_URL}/api/places?populate[imageUrl]=true";

  // Hàm gọi API để lấy tất cả các địa điểm
  Future<List<Place>> getAllPlace() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data']; // Lấy ra list [ {..}, {..} ]
        
        // Vẫn đưa từng object {..} cho Place.fromJson xử lý,
        // và Place.fromJson đã được cập nhật để xử lý đúng.
        return data.map((item) => Place.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load places. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }
}