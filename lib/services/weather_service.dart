import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  // Replace with your OpenWeatherMap API key
  // Get your free API key from: https://openweathermap.org/api
  static const String apiKey = '77ef805f4bac21fdc0322265982d828b';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel> getWeatherByLocation(
      double latitude, double longitude) async {
    try {
      final url =
          '$baseUrl?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final location =
            '${jsonData['name']}, ${jsonData['sys']['country']}';
        return WeatherModel.fromJson(jsonData, location);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your API key.');
      } else if (response.statusCode == 404) {
        throw Exception('Weather data not found for this location.');
      } else {
        throw Exception(
            'Failed to load weather data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Network error: ${e.toString()}');
    }
  }
}
