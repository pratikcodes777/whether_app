import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/additional_info_card.dart';
import 'package:weather_app/hourly_card.dart';

import 'package:weather_app/new/new_page.dart';

import 'package:weather_app/weather/cubit/weather_cubit.dart';
import 'package:weather_app/weather/whether_model.dart';

class WeatherHome extends StatelessWidget {
  const WeatherHome({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WeatherCubit>(
      create: (context) => WeatherCubit()..getWeatherData(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Weather App",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            // GestureDetector(
            //   onTap: () {
            //     print("Refresh");
            //   },
            //   child: Icon(Icons.refresh_outlined),
            // ),
            // can use InkWell also instead of GestureDetector
            //instead i will use Icon button which will give me desired padding and splash effect
            IconButton(
              onPressed: () {
                // navigate to new page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SimplePage()),
                );
              },
              icon: const Icon(Icons.refresh_outlined),
            ),
          ],
        ),
        body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WeatherLoadedState) {
              final whether = state.model;
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // weather card
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        color: const Color.fromARGB(97, 70, 68, 68),
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                children: [
                                  Text(
                                    // "${weather?.temp} K",
                                    "${whether.temp} K",
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 10),
                                  Icon(
                                    whether.main == "Clouds" ||
                                            whether.main == "Rain"
                                        ? Icons.cloud
                                        : whether.main == "Clear"
                                        ? Icons.wb_cloudy_outlined
                                        : Icons.sunny,
                                    size: 50.0,
                                  ),

                                  SizedBox(height: 10),
                                  Text(
                                    " ${whether.main} ",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // forecast card
                    Text(
                      "Hourly Forcast",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // SingleChildScrollView(
                    //   scrollDirection: Axis.horizontal,
                    //   child: Row(
                    //     children: [
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //       HourlyCard(
                    //         icon: Icons.cloud,
                    //         time: "09:00",
                    //         value: "301.17°F",
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    SizedBox(
                      height: 130,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: whether.hourly.length,
                        itemBuilder: (context, index) {
                          final hour = whether.hourly[index];

                          return HourlyCard(
                            icon: hour.weather[0].main.isSunny
                                ? Icons.sunny
                                : hour.weather[0].main.isClear ||
                                      hour.weather[0].main.isRainy
                                ? Icons.wb_cloudy_outlined
                                : Icons.sunny,
                            time: "${hour.time.hour.toString()}:00",
                            value:
                                "${(hour.temp - 273.15).toStringAsFixed(1)}°C",
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 15),

                    // additional info card
                    Text(
                      "Additional Information",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          AdditionalInfoCard(
                            icon: Icons.water_drop,
                            title: "Humidity",
                            value: whether.humidity.toDouble(),
                          ),
                          AdditionalInfoCard(
                            icon: Icons.air_outlined,
                            title: "Wind Speed",
                            value: whether.windSpeed.toDouble(),
                          ),
                          AdditionalInfoCard(
                            icon: Icons.beach_access,
                            title: "Pressure",
                            value: whether.pressure.toDouble(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is WeatherErrorState) {
              return Center(child: Text(state.message));
            }
            return Text("hello");
          },
        ),
        // body: FutureBuilder<WeatherModel>(
        //   future: weather,
        //   builder: (context, snapshot) {
        //     if (snapshot.connectionState == ConnectionState.waiting) {
        //       return const Center(child: CircularProgressIndicator());
        //     }
        //     if (snapshot.hasError) {
        //       return Center(child: Text(snapshot.error.toString()));
        //     }

        //     final whether = snapshot.data!;
        //     final currentSky = whether.main;
        //     print(whether);
        //
        //   },
        // ),
      ),
    );
  }
}
