import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'weather_model.dart';

class WeatherController extends GetxController {
  var isLoading = false.obs;
  var isInitial = true.obs;
  var weatherInfo = WeatherModel(
    name: '',
    tempC: 0.0,
    condition: '',
    icon: '',
    windKph: 0.0,
    humidity: 0.0,
    pressureMb: 0.0,
    forecast: [],
  ).obs;

  Future<void> fetchWeather(String cityName) async {
    try {
      isLoading(true);
      isInitial(false);
      final response = await http.get(Uri.parse(
          'http://api.weatherapi.com/v1/forecast.json?key=a8cb765240d54fc589595129242507&q=$cityName&days=7&aqi=no&alerts=no'));

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['error'] != null) {
          Get.snackbar('Error', 'City not found', duration: Duration(seconds: 6));
          weatherInfo.value = WeatherModel(
            name: '',
            tempC: 0.0,
            condition: '',
            icon: '',
            windKph: 0.0,
            humidity: 0.0,
            pressureMb: 0.0,
            forecast: [],
          );
        } else {
          weatherInfo(WeatherModel.fromJson(jsonResponse));
        }
      } else {
        Get.snackbar('Error', 'Failed to fetch weather data', duration: Duration(seconds: 6));
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e', duration: Duration(seconds: 6));
    } finally {
      isLoading(false);
    }
  }
}
