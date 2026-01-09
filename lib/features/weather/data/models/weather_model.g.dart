// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeatherModelImpl _$$WeatherModelImplFromJson(Map<String, dynamic> json) =>
    _$WeatherModelImpl(
      main: MainModel.fromJson(json['main'] as Map<String, dynamic>),
      weather: (json['weather'] as List<dynamic>)
          .map(
            (e) => WeatherDescriptionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      name: json['name'] as String,
      wind: WindModel.fromJson(json['wind'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WeatherModelImplToJson(_$WeatherModelImpl instance) =>
    <String, dynamic>{
      'main': instance.main,
      'weather': instance.weather,
      'name': instance.name,
      'wind': instance.wind,
    };

_$MainModelImpl _$$MainModelImplFromJson(Map<String, dynamic> json) =>
    _$MainModelImpl(
      temp: (json['temp'] as num).toDouble(),
      feelsLike: (json['feels_like'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
    );

Map<String, dynamic> _$$MainModelImplToJson(_$MainModelImpl instance) =>
    <String, dynamic>{
      'temp': instance.temp,
      'feels_like': instance.feelsLike,
      'humidity': instance.humidity,
    };

_$WeatherDescriptionModelImpl _$$WeatherDescriptionModelImplFromJson(
  Map<String, dynamic> json,
) => _$WeatherDescriptionModelImpl(
  description: json['description'] as String,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$$WeatherDescriptionModelImplToJson(
  _$WeatherDescriptionModelImpl instance,
) => <String, dynamic>{
  'description': instance.description,
  'icon': instance.icon,
};

_$WindModelImpl _$$WindModelImplFromJson(Map<String, dynamic> json) =>
    _$WindModelImpl(speed: (json['speed'] as num).toDouble());

Map<String, dynamic> _$$WindModelImplToJson(_$WindModelImpl instance) =>
    <String, dynamic>{'speed': instance.speed};
