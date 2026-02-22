import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = '55fa9961e53a9781c954f56ab4f4aaf0';

  // Accept a cityName instead of looking up GPS coordinates
  Future<Weather> fetchWeather(String cityName) async {
    
    // Updated URL to use "q={cityName}" instead of lat/lon
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric'
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      // It's helpful to throw a more specific error if the city isn't found
      throw Exception('Failed to load weather data for $cityName');
    }
  }
}