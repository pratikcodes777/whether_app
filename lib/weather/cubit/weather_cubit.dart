import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/weather/repo.dart';
import 'package:weather_app/weather/whether_model.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitialState());

  Future<void> getWeatherData() async {
    try {
      emit(WeatherLoadingState());
      final repo = Repo();

      final response = await repo.getWeather();
      emit(WeatherLoadedState(response));
    } catch (e) {
      emit(WeatherErrorState(e.toString()));
    }
  }
}
