import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'weather_controller.dart';

class WeatherPage extends StatelessWidget {
  final WeatherController weatherController = Get.put(WeatherController());
  final TextEditingController cityController = TextEditingController();

  WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue.shade300,
        title: const Text('Weather', style: TextStyle(fontFamily: 'Schuyler',color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                labelText: 'Enter city name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(
                    width: 2.0,
                    color: Colors.blue.shade300,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                weatherController.fetchWeather(cityController.text);
              },
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Get Weather'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Obx(() {
                    if (weatherController.isInitial.value) {
                      return const Center(
                        child: Text(
                          'No result yet',
                          style: TextStyle(
                            color: Colors.grey,
                            fontFamily: 'Schuyler',
                            fontSize: 24,
                          ),
                        ),
                      );
                    } else if (weatherController.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (weatherController.weatherInfo.value.name == '') {
                      return const Center(
                        child: Text(
                          'City not found',
                          style: TextStyle(
                            color: Colors.red,
                            fontFamily: 'Schuyler',
                            fontSize: 24,
                          ),
                        ),
                      );
                    } else {
                      return Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.network(
                                      'https:${weatherController.weatherInfo.value.icon}',
                                      height: screenHeight * 0.1, // حجم الأيقونة
                                      width: screenHeight * 0.1, // حجم الأيقونة
                                    ),
                                    const SizedBox(width: 10),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${weatherController.weatherInfo.value.name}, ${weatherController.weatherInfo.value.condition}',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: screenWidth * 0.06,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            '${weatherController.weatherInfo.value.tempC}°C',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: screenWidth * 0.12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Column(
                                      children: [
                                        Icon(Icons.air, color: Colors.white), // أيقونة الرياح
                                        Text(
                                          'Wind',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                        Text(
                                          '${weatherController.weatherInfo.value.windKph} kph',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Icon(Icons.water_drop, color: Colors.white), // أيقونة الرطوبة
                                        Text(
                                          'Humidity',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                        Text(
                                          '${weatherController.weatherInfo.value.humidity}%',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Icon(Icons.speed, color: Colors.white), // أيقونة الضغط
                                        Text(
                                          'Pressure',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                        Text(
                                          '${weatherController.weatherInfo.value.pressureMb} mb',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth * 0.04,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Next 3 Days',
                            style: TextStyle(
                              fontSize: screenWidth * 0.06,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: screenHeight * 0.25, //
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: weatherController
                                  .weatherInfo.value.forecast.length,
                              itemBuilder: (context, index) {
                                var day = weatherController
                                    .weatherInfo.value.forecast[index];
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.01),
                                  child: Card(
                                    elevation: 20, // 
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          screenWidth * 0.025),
                                    ),
                                    child: Container(
                                      width: screenWidth * 0.3,
                                      padding:
                                          EdgeInsets.all(screenWidth * 0.02),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(day.date),
                                          Image.network(
                                            'https:${day.icon}',
                                            height: screenHeight * 0.08, //
                                            width: screenHeight * 0.08, // 
                                          ),
                                          Text(
                                              '${day.maxTemp}°C / ${day.minTemp}°C'),
                                          Text(day.condition),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    }
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
