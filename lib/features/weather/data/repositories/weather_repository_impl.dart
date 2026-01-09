import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../models/weather_model.dart';
import '../sources/location_service.dart';

/// Implementation of [WeatherRepository] that fetches weather data from OpenWeatherMap API.
/// 
/// It coordinates between [Dio] for network requests and [LocationService] for 
/// device location.
class WeatherRepositoryImpl implements WeatherRepository {
  final Dio _dio;
  final LocationService _locationService;

  WeatherRepositoryImpl(this._dio, this._locationService);

  /// Fetches the current weather for the user's current device location.
  /// 
  /// Returns a [Right] with [WeatherEntity] on success.
  /// Returns a [Left] with [Failure] if:
  /// * Location services are disabled or permissions denied.
  /// * The network request fails or returns a non-200 status code.
  /// * JSON parsing fails.
  @override
  Future<Either<Failure, WeatherEntity>> getCurrentWeather() async {
    try {
      final position = await _locationService.getCurrentPosition();
      
      final response = await _dio.get(
        ApiConstants.weatherByLocation(position.latitude, position.longitude),
      );

      if (response.statusCode == 200) {
        final weatherModel = WeatherModel.fromJson(response.data);
        return Right(weatherModel.toEntity());
      } else {
        return Left(ServerFailure('${AppStrings.failedToFetchWeather}: ${response.statusMessage}'));
      }
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? AppStrings.serverError));
    } catch (e) {
      if (e is String) {
        return Left(LocationFailure(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, WeatherEntity>> getWeatherByCity(String city) async {
    try {
      final response = await _dio.get(
        ApiConstants.weatherByCity(city),
      );

      if (response.statusCode == 200) {
        final weatherModel = WeatherModel.fromJson(response.data);
        return Right(weatherModel.toEntity());
      } else {
        return Left(ServerFailure('${AppStrings.failedToFetchWeather}: ${response.statusMessage}'));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return Left(ServerFailure(AppStrings.cityNotFound));
      }
      return Left(ServerFailure(e.message ?? AppStrings.serverError));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
