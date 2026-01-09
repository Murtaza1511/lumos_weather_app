import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../data/sources/location_service.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';

part 'weather_provider.g.dart';

@riverpod
Dio dio(Ref ref) {
  return Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
}

@riverpod
LocationService locationService(Ref ref) {
  return LocationService();
}

@riverpod
WeatherRepository weatherRepository(Ref ref) {
  final dioClient = ref.watch(dioProvider);
  final locationService = ref.watch(locationServiceProvider);
  return WeatherRepositoryImpl(dioClient, locationService);
}

@riverpod
class WeatherNotifier extends _$WeatherNotifier {
  @override
  FutureOr<WeatherEntity?> build() => null;

  Future<void> fetchWeather() async {
    debugPrint('WeatherNotifier: Fetching weather data...');
    state = const AsyncValue.loading();
    final repository = ref.read(weatherRepositoryProvider);
    final result = await repository.getCurrentWeather();
    
    state = result.fold(
      (failure) {
        debugPrint('WeatherNotifier: Failed to fetch weather - ${failure.message}');
        return AsyncValue.error(failure.message, StackTrace.current);
      },
      (weather) {
        debugPrint('WeatherNotifier: Successfully fetched weather for ${weather.cityName}');
        return AsyncValue.data(weather);
      },
    );
  }

  Future<void> fetchWeatherByCity(String city) async {
    if (city.isEmpty) return;
    
    debugPrint('WeatherNotifier: Searching weather for city: $city');
    state = const AsyncValue.loading();
    final repository = ref.read(weatherRepositoryProvider);
    final result = await repository.getWeatherByCity(city);
    
    state = result.fold(
      (failure) {
        debugPrint('WeatherNotifier: Failed to search city - ${failure.message}');
        return AsyncValue.error(failure.message, StackTrace.current);
      },
      (weather) {
        debugPrint('WeatherNotifier: Found weather for ${weather.cityName}');
        return AsyncValue.data(weather);
      },
    );
  }
}
