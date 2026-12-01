import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherData {
  final double temperature;
  final int condition;
  final String cityName;

  const WeatherData({
    required this.temperature,
    required this.condition,
    required this.cityName,
  });
}

class WeatherService {
  static const _apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

  Future<WeatherData> getLocationWeather(
    double latitude,
    double longitude,
  ) async {
    return _getWeather('lat=$latitude&lon=$longitude');
  }

  Future<WeatherData> getCityWeather(String cityName) async {
    return _getWeather('q=$cityName');
  }

  Future<WeatherData> _getWeather(String location) async {
    if (_apiKey.isEmpty) {
      throw Exception(
        'Thiếu API key. Chạy app bằng --dart-define=OPENWEATHER_API_KEY=YOUR_KEY',
      );
    }

    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      ..._parseLocation(location),
      'appid': _apiKey,
      'units': 'metric',
    });

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final message = data['message'] as String? ?? 'Không thể tải dữ liệu';
      throw Exception(message);
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherData(
      temperature: (data['main']['temp'] as num).toDouble(),
      condition: data['weather'][0]['id'] as int,
      cityName: data['name'] as String,
    );
  }

  Map<String, String> _parseLocation(String location) {
    if (location.startsWith('lat=')) {
      final coordinates = location.split('&');
      if (coordinates.length == 2) {
        final lat = coordinates[0].substring('lat='.length);
        final lon = coordinates[1].substring('lon='.length);
        return {'lat': lat, 'lon': lon};
      }
      return {};
    }
    if (location.startsWith('q=')) {
      return {'q': location.substring('q='.length)};
    }
    return {};
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) return '🌩';
    if (condition < 400) return '🌧';
    if (condition < 600) return '☔️';
    if (condition < 700) return '☃️';
    if (condition < 800) return '🌫';
    if (condition == 800) return '☀️';
    if (condition <= 804) return '☁️';
    return '❓';
  }

  String getMessage(double temperature) {
    if (temperature > 25) return 'Nên đi dạo dưới nắng!';
    if (temperature > 20) return 'Thời tiết khá dễ chịu';
    if (temperature < 10) return 'Mang theo áo khoác';
    return 'Bạn sẽ cần áo khoác';
  }
}
