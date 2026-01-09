import 'package:assignment_lumos_logic/models/weather_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WeatherModel', () {
    test('should create WeatherModel from JSON correctly', () {
      // Arrange
      final json = {
        'main': {
          'temp': 25.5,
          'feels_like': 26.0,
          'humidity': 65.0,
          'pressure': 1013,
        },
        'weather': [
          {
            'description': 'clear sky',
            'icon': '01d',
          }
        ],
        'wind': {
          'speed': 3.5,
        },
      };
      const location = 'London, GB';

      // Act
      final weatherModel = WeatherModel.fromJson(json, location);

      // Assert
      expect(weatherModel.location, equals(location));
      expect(weatherModel.temperature, equals(25.5));
      expect(weatherModel.feelsLike, equals(26.0));
      expect(weatherModel.description, equals('clear sky'));
      expect(weatherModel.icon, equals('01d'));
      expect(weatherModel.humidity, equals(65.0));
      expect(weatherModel.windSpeed, equals(3.5));
      expect(weatherModel.pressure, equals(1013));
    });
  });
}
