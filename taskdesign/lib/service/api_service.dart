import 'package:dio/dio.dart';
import 'package:taskdesign/models/post_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.openweathermap.org/data/2.5',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  // ملاحظة: يجب استخدام مفتاح API حقيقي هنا. سأستخدم مفتاحاً تجريبياً أو أترك مكاناً للمستخدم.
  final String _apiKey = '3bb648b72d8d0b421df34322a97c9dff';

  Future<Weather> fetchWeather(String city) async {
    try {
      final response = await _dio.get(
        '/weather',
        queryParameters: {
          'q': city,
          'appid': _apiKey,
          'units': 'metric', // للحصول على درجة الحرارة بالمئوية
        },
      );

      if (response.statusCode == 200) {
        return Weather.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather');
      }
    } on DioException catch (e) {
      String errorMessage = 'Unexpected error occurred';
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = 'Connection Timeout';
      } else if (e.response?.statusCode == 404) {
        errorMessage = 'City not found';
      } else if (e.response?.statusCode == 401) {
        errorMessage = 'Invalid API Key';
      }
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
