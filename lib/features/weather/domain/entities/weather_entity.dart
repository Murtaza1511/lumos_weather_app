import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_entity.freezed.dart';

@freezed
class WeatherEntity with _$WeatherEntity {
  const factory WeatherEntity({
    required double temperature,
    required String description,
    required String cityName,
    required String iconCode,
    required double feelsLike,
    required int humidity,
    required double windSpeed,
  }) = _WeatherEntity;
}
