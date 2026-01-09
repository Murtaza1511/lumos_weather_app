
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lumos_weather_app/core/error/failures.dart';
import 'package:lumos_weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:lumos_weather_app/features/weather/data/sources/location_service.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'weather_repository_test.mocks.dart';

@GenerateMocks([Dio, LocationService])
void main() {
  late WeatherRepositoryImpl repository;
  late MockDio mockDio;
  late MockLocationService mockLocationService;

  setUp(() {
    mockDio = MockDio();
    mockLocationService = MockLocationService();
    repository = WeatherRepositoryImpl(mockDio, mockLocationService);
  });

  final tPosition = Position(
    latitude: 0,
    longitude: 0,
    timestamp: DateTime.now(),
    accuracy: 0,
    altitude: 0,
    heading: 0,
    speed: 0,
    speedAccuracy: 0,
    altitudeAccuracy: 0,
    headingAccuracy: 0,
  );

  final tWeatherJson = {
    'name': 'Test City',
    'main': {
      'temp': 25.0,
      'feels_like': 26.0,
      'humidity': 60,
    },
    'weather': [
      {'description': 'clear sky', 'icon': '01d'}
    ],
    'wind': {'speed': 5.0},
  };

  test('should return WeatherEntity when API call is successful', () async {
    // arrange
    when(mockLocationService.getCurrentPosition()).thenAnswer((_) async => tPosition);
    when(mockDio.get(any)).thenAnswer(
      (_) async => Response(
        data: tWeatherJson,
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      ),
    );

    // act
    final result = await repository.getCurrentWeather();

    // assert
    expect(result.isRight(), true);
    result.fold(
      (l) => fail('Should not return failure'),
      (r) => expect(r.cityName, 'Test City'),
    );
  });

  test('should return ServerFailure when API call fails', () async {
    // arrange
    when(mockLocationService.getCurrentPosition()).thenAnswer((_) async => tPosition);
    when(mockDio.get(any)).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: ''),
        message: 'Server Error',
      ),
    );

    // act
    final result = await repository.getCurrentWeather();

    // assert
    expect(result.isLeft(), true);
    result.fold(
      (l) => expect(l, isA<ServerFailure>()),
      (r) => fail('Should not return weather'),
    );
  });

  test('should return WeatherEntity when fetching by city is successful', () async {
    // arrange
    when(mockDio.get(any)).thenAnswer(
      (_) async => Response(
        data: tWeatherJson,
        statusCode: 200,
        requestOptions: RequestOptions(path: ''),
      ),
    );

    // act
    final result = await repository.getWeatherByCity('London');

    // assert
    expect(result.isRight(), true);
    result.fold(
      (l) => fail('Should not return failure'),
      (r) => expect(r.cityName, 'Test City'),
    );
  });
}
