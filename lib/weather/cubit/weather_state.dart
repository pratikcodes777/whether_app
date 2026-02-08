part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitialState extends WeatherState {}

final class WeatherLoadingState extends WeatherState {}

final class WeatherLoadedState extends WeatherState {
  final WeatherModel model;
  WeatherLoadedState(this.model);
}

final class WeatherErrorState extends WeatherState {
  final String message;
  WeatherErrorState(this.message);
}
