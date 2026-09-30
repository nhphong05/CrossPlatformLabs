import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

const apiKey = '[https://api.openweathermap.org/data/2.5/weather?lat=](https://api.openweathermap.org/data/2.5/weather?lat=){latitude}&lon={longitude}&appid={YOUR_API_KEY}&units=metric';

void main() => runApp(const ClimaApp());

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const LoadingScreen(),
    );
  }
}

// 1. Màn hình Loading để lấy GPS và tải dữ liệu từ Web
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    getLocationData();
  }

  // Hàm xử lý Bất đồng bộ (async/await) lấy tọa độ & gọi API
  void getLocationData() async {
    LocationPermission permission = await Geolocator.requestPermission();
    
    // Lấy vị trí hiện tại của thiết bị
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low,
    );

    // Gọi API thời tiết
    var url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey&units=metric',
    );
    
    http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      String data = response.body;
      var weatherData = jsonDecode(data);

      if (!mounted) return;
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return LocationScreen(locationWeather: weatherData);
      }));
    } else {
      print('Lỗi gọi API: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}

// 2. Màn hình hiển thị Thời tiết
class LocationScreen extends StatefulWidget {
  final dynamic locationWeather;
  const LocationScreen({super.key, this.locationWeather});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late int temperature;
  late String cityName;
  late String weatherIcon;

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationWeather);
  }

  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        weatherIcon = '❌';
        cityName = 'Không lấy được dữ liệu';
        return;
      }
      double temp = weatherData['main']['temp'];
      temperature = temp.round();
      int condition = weatherData['weather'][0]['id'];
      cityName = weatherData['name'];
      weatherIcon = getWeatherIcon(condition);
    });
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) return '🌩'; // Dông bão
    if (condition < 600) return '🌧'; // Mưa
    if (condition < 700) return '☃️'; // Tuyết
    if (condition < 800) return '🌫'; // Sương mù
    if (condition == 800) return '☀️'; // Trời nắng
    return '☁️'; // Có mây
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20.0),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  onPressed: () {
                    // Tải lại thời tiết theo vị trí
                  },
                  child: const Icon(Icons.near_me, size: 50.0, color: Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Row(
                  children: [
                    Text('$temperature°', style: const TextStyle(fontSize: 80.0, fontWeight: FontWeight.bold)),
                    Text(weatherIcon, style: const TextStyle(fontSize: 80.0)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: Text(
                  'Thời tiết hiện tại tại $cityName',
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}