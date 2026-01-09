import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/weather_entity.dart';

part 'weather_model.freezed.dart';
part 'weather_model.g.dart';

@freezed
class WeatherModel with _$WeatherModel {
  const factory WeatherModel({
    required MainModel main,
    required List<WeatherDescriptionModel> weather,
    required String name,
    required WindModel wind,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);

  const WeatherModel._();

  WeatherEntity toEntity() {
    return WeatherEntity(
      temperature: main.temp,
      description: weather.first.description,
      cityName: name,
      iconCode: weather.first.icon,
      feelsLike: main.feelsLike,
      humidity: main.humidity,
      windSpeed: wind.speed,
    );
  }
}

@freezed
class MainModel with _$MainModel {
  const factory MainModel({
    required double temp,
    @JsonKey(name: 'feels_like') required double feelsLike,
    required int humidity,
  }) = _MainModel;

  factory MainModel.fromJson(Map<String, dynamic> json) =>
      _$MainModelFromJson(json);
}

@freezed
class WeatherDescriptionModel with _$WeatherDescriptionModel {
  const factory WeatherDescriptionModel({
    required String description,
    required String icon,
  }) = _WeatherDescriptionModel;

  factory WeatherDescriptionModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherDescriptionModelFromJson(json);
}

@freezed
class WindModel with _$WindModel {
  const factory WindModel({
    required double speed,
  }) = _WindModel;

  factory WindModel.fromJson(Map<String, dynamic> json) =>
      _$WindModelFromJson(json);
}
