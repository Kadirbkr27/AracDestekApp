import 'package:dio/dio.dart';

class AracServisi {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.api-ninjas.com/v1/',
      headers: {'X-Api-Key': 'K1LpJoAGWaUEJbHRYe+ldA==HHwupDitYDe2PMCl'},
    ),
  );

  static Future<Map<String, dynamic>> getirAracBilgisi(
    String marka,
    String model,
    String yil,
  ) async {
    try {
      final response = await _dio.get(
        'cars',
        queryParameters: {'make': marka, 'model': model, 'year': yil},
      );

      if (response.statusCode == 200 &&
          response.data is List &&
          response.data.isNotEmpty) {
        final detay = response.data[0];
        final resimUrl =
            'https://source.unsplash.com/600x400/?${marka.toLowerCase()},${model.toLowerCase()}';
        return {'detay': detay, 'resim': resimUrl};
      } else {
        throw Exception('Araç bulunamadı.');
      }
    } on DioException catch (e) {
      throw Exception('API Hatası: ${e.message}');
    }
  }
}
