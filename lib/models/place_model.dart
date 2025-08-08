// lib/models/place_model.dart

// QUAN TRỌNG: Thay thế bằng địa chỉ IP và cổng của máy chủ Strapi của bạn.
// Nếu chạy trên cùng máy tính:
// - Dùng 'http://10.0.2.2:1337' cho Máy ảo Android (Android Emulator).
// - Dùng địa chỉ IP trong mạng LAN (ví dụ: 'http://192.168.1.5:1337') cho Máy ảo iOS hoặc thiết bị thật.
const String STRAPI_BASE_URL = "http://10.0.2.2:1337";

class Place {
  final String imageUrl;
  final String name;
  final double rating;

  Place({
    required this.imageUrl,
    required this.name,
    required this.rating,
  });

  // Factory constructor được cập nhật để khớp với cấu trúc JSON bạn đã cung cấp
  factory Place.fromJson(Map<String, dynamic> json) {
    // Lấy object chứa thông tin về ảnh
    final imageUrlObject = json['imageUrl'];

    // TỐI ƯU HÓA: Ưu tiên lấy ảnh cỡ vừa (medium) để tải nhanh hơn.
    // Nếu không có ảnh medium, nó sẽ lấy ảnh gốc để dự phòng.
    final imageUrlPath = imageUrlObject['formats']?['medium']?['url'] ?? imageUrlObject['url'];

    // Ghép base URL của Strapi với đường dẫn tương đối để có URL hoàn chỉnh
    final fullImageUrl = STRAPI_BASE_URL + imageUrlPath;

    return Place(
      // Lấy trực tiếp từ các key của JSON
      name: json['name'],
      rating: (json['rating'] as num).toDouble(),
      imageUrl: fullImageUrl,
    );
  }
}