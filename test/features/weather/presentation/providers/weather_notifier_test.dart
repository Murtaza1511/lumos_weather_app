import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lumos_weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:lumos_weather_app/features/weather/domain/repositories/weather_repository.dart';
import 'package:lumos_weather_app/features/weather/presentation/providers/weather_provider.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'weather_notifier_test.mocks.dart';

@GenerateMocks([WeatherRepository])
void main() {
  late ProviderContainer container;
  late MockWeatherRepository mockWeatherRepository;

  setUp(() {
    mockWeatherRepository = MockWeatherRepository();
    container = ProviderContainer(
      overrides: [
        weatherRepositoryProvider.overrideWithValue(mockWeatherRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  const tWeather = WeatherEntity(
    cityName: 'Test City',
    temperature: 25.0,
    description: 'clear sky',
    iconCode: '01d',
    humidity: 60,
    windSpeed: 5.0,
    feelsLike: 26.0,
  );

  test('initial state should be AsyncData(null)', () {
    final state = container.read(weatherNotifierProvider);
    expect(state, const AsyncData<WeatherEntity?>(null));
  });

  test('should emit loading and then data when fetching is successful', () async {
    // arrange
    when(mockWeatherRepository.getCurrentWeather())
        .thenAnswer((_) async => const Right(tWeather));

    // act
    final notifier = container.read(weatherNotifierProvider.notifier);
    final future = notifier.fetchWeather();

    // assert - loading state
    expect(container.read(weatherNotifierProvider), isA<AsyncLoading>());

    await future;

    // assert - success state
    expect(container.read(weatherNotifierProvider).value, tWeather);
  });

  test('should emit loading and then data when fetching by city is successful', () async {
    // arrange
    when(mockWeatherRepository.getWeatherByCity('London'))
        .thenAnswer((_) async => const Right(tWeather));

    // act
    final notifier = container.read(weatherNotifierProvider.notifier);
    final future = notifier.fetchWeatherByCity('London');

    // assert - loading state
    expect(container.read(weatherNotifierProvider), isA<AsyncLoading>());

    await future;

    // assert - success state
    expect(container.read(weatherNotifierProvider).value, tWeather);
  });
}
