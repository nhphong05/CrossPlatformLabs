import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../services/weather.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({
    super.key,
    required this.weather,
    required this.weatherService,
    this.initialError,
  });

  final WeatherData? weather;
  final WeatherService weatherService;
  final String? initialError;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  WeatherData? weather;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    weather = widget.weather;
    if (widget.initialError != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showError(widget.initialError!);
      });
    }
  }

  Future<void> updateByLocation() async {
    setState(() => isLoading = true);
    try {
      final permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Không có quyền truy cập vị trí');
      }
      final position = await Geolocator.getCurrentPosition();
      final result = await widget.weatherService.getLocationWeather(
        position.latitude,
        position.longitude,
      );
      setState(() => weather = result);
    } catch (error) {
      showError(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> openCityScreen() async {
    final cityName = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CityScreen()),
    );
    if (cityName == null || cityName.trim().isEmpty) return;

    setState(() => isLoading = true);
    try {
      final result = await widget.weatherService.getCityWeather(
        cityName.trim(),
      );
      setState(() => weather = result);
    } catch (error) {
      showError(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final temperature = weather?.temperature;
    final cityName = weather?.cityName ?? 'Chưa có dữ liệu';
    final icon = weather == null
        ? '🌤'
        : widget.weatherService.getWeatherIcon(weather!.condition);
    final message = temperature == null
        ? 'Thêm API key để xem thời tiết'
        : widget.weatherService.getMessage(temperature);

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF74BEF2), Color(0xFF1B78C6)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.near_me, size: 38),
                    onPressed: isLoading ? null : updateByLocation,
                  ),
                  IconButton(
                    icon: const Icon(Icons.location_city, size: 38),
                    onPressed: isLoading ? null : openCityScreen,
                  ),
                ],
              ),
              if (isLoading)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(icon, style: const TextStyle(fontSize: 72)),
                      Text(
                        temperature == null ? '--°' : '${temperature.round()}°',
                        style: const TextStyle(
                          fontSize: 92,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$message trong $cityName',
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 26),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
