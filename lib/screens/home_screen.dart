import 'package:flutter/material.dart';
import '../services/weather_api_service.dart';
import '../models/weather_model.dart';
import '../widgets/weather_info_card.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Weather> weatherFuture;
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    weatherFuture = _weatherService.fetchWeather('London');
  }

  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/lottie/sunny.json';
    switch (mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return 'assets/lottie/cloudy.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return 'assets/lottie/rainy.json';
      case 'thunderstorm':
        return 'assets/lottie/thunder.json';
      case 'clear':
        return 'assets/lottie/sunny.json';
      default:
        return 'assets/lottie/sunny.json';
    }
  }

  void _searchCity() {
    if (_searchController.text.isNotEmpty) {
      setState(() {
        weatherFuture = _weatherService.fetchWeather(_searchController.text.trim());
      });
      _searchController.clear();
      FocusScope.of(context).unfocus(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blueGrey[900]!, Colors.black],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // --- SEARCH BAR ---
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _searchCity(),
                  decoration: InputDecoration(
                    hintText: "Search City...",
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.1),
                    prefixIcon: const Icon(Icons.search, color: Colors.white70),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white70, size: 20),
                      onPressed: _searchCity,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // --- CONTENT AREA ---
              Expanded(
                child: FutureBuilder<Weather>(
                  future: weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
                    }
                    if (snapshot.hasError) {
                      return const Center(
                        child: Text("City not found. Try again!", 
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                      );
                    }

                    final weather = snapshot.data!;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          Text(
                            weather.cityName.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 28, // Reduced slightly
                              fontWeight: FontWeight.w300,
                              letterSpacing: 4,
                              color: Colors.white,
                            ),
                          ),
                          
                          // 🔹 Resized Lottie Icon
                          SizedBox(
                            height: 200, 
                            width: 200,
                            child: Lottie.asset(
                              getWeatherAnimation(weather.mainCondition),
                              fit: BoxFit.contain, 
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.cloud, size: 80, color: Colors.white);
                              },
                            ),
                          ),

                          Text(
                            '${weather.temperature.toStringAsFixed(1)}°',
                            style: const TextStyle(
                              fontSize: 72, // Hero element
                              fontWeight: FontWeight.w200,
                              color: Colors.white,
                            ),
                          ),
                          
                          Text(
                            weather.description.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white60,
                              letterSpacing: 2,
                            ),
                          ),
                          
                          const SizedBox(height: 40),
                          
                          WeatherInfoCard(weather: weather),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}