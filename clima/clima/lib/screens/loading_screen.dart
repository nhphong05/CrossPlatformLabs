import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../services/weather.dart';
import 'location_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final weatherService = WeatherService();

  @override
  void initState() {
    super.initState();
    getLocationWeather();
  }

  Future<void> getLocationWeather() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Hãy bật dịch vụ định vị');
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Không có quyền truy cập vị trí');
      }

      final position = await Geolocator.getCurrentPosition();
      final weather = await weatherService.getLocationWeather(
        position.latitude,
        position.longitude,
      );
      openLocationScreen(weather);
    } catch (error) {
      openLocationScreen(
        null,
        error.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void openLocationScreen(WeatherData? weather, [String? errorMessage]) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LocationScreen(
          weather: weather,
          weatherService: weatherService,
          initialError: errorMessage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
