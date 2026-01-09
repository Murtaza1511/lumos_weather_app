import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme_provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_info_card.dart';
import '../widgets/weather_shimmer.dart';

class WeatherView extends ConsumerStatefulWidget {
  const WeatherView({super.key});

  @override
  ConsumerState<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends ConsumerState<WeatherView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    // Use a small delay for the initial fetch to ensure location services are fully initialized
    Future.delayed(
      const Duration(milliseconds: 500),
      () => ref.read(weatherNotifierProvider.notifier).fetchWeather(),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Color> _getBackgroundColors(String? condition) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    if (condition == null) {
      return [
        Theme.of(context).colorScheme.primaryContainer,
        Theme.of(context).colorScheme.surface,
      ];
    }

    final cond = condition.toLowerCase();
    if (cond.contains('cloud')) {
      return isDarkMode 
          ? [AppColors.cloudyDarkStart, AppColors.cloudyDarkEnd]
          : [AppColors.cloudyLightStart, AppColors.cloudyLightEnd];
    } else if (cond.contains('rain') || cond.contains('drizzle')) {
      return isDarkMode
          ? [AppColors.rainDarkStart, AppColors.rainDarkEnd]
          : [AppColors.rainLightStart, AppColors.rainLightEnd];
    } else if (cond.contains('clear')) {
      return isDarkMode
          ? [AppColors.clearDarkStart, AppColors.clearDarkEnd]
          : [AppColors.clearLightStart, AppColors.clearLightEnd];
    } else if (cond.contains('sun')) {
      return [AppColors.sunnyStart, AppColors.sunnyEnd];
    } else {
      return [
        Theme.of(context).colorScheme.primaryContainer,
        Theme.of(context).colorScheme.surface,
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherNotifierProvider);
    final backgroundColors = _getBackgroundColors(
      weatherState.whenOrNull(data: (w) => w?.description),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextField(
            controller: _searchController,
            onSubmitted: (value) => ref
                .read(weatherNotifierProvider.notifier)
                .fetchWeatherByCity(value),
            style: const TextStyle(color: AppColors.white, fontSize: 14),
            decoration: const InputDecoration(
              hintText: AppStrings.searchCity,
              hintStyle: TextStyle(color: AppColors.white70, fontSize: 14),
              prefixIcon: Icon(Icons.search, size: 20, color: AppColors.white70),
              border: InputBorder.none,
              isCollapsed: true,
              contentPadding: EdgeInsets.only(top: 11),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                ref.read(themeNotifierProvider.notifier).toggleTheme(),
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(seconds: 1),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: backgroundColors,
          ),
        ),
        child: SafeArea(
          child: weatherState.when(
            data: (weather) {
              if (weather == null) {
                return const WeatherShimmer();
              }
              return RefreshIndicator(
                onRefresh: () =>
                    ref.read(weatherNotifierProvider.notifier).fetchWeather(),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeIn,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          weather.cityName,
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.currentLocation,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.white70,
                              ),
                        ),
                        const SizedBox(height: 40),
                        Image.network(
                          'https://openweathermap.org/img/wn/${weather.iconCode}@4x.png',
                          height: 150,
                          width: 150,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.wb_cloudy, size: 100, color: AppColors.white),
                        ),
                        Text(
                          '${weather.temperature.round()}°C',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.w200,
                                fontSize: 80,
                                color: AppColors.white,
                              ),
                        ),
                        Text(
                          weather.description.toUpperCase(),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                letterSpacing: 2.0,
                                fontWeight: FontWeight.w300,
                                color: AppColors.white,
                              ),
                        ),
                        const SizedBox(height: 60),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1.5,
                          children: [
                            WeatherInfoCard(
                              label: AppStrings.feelsLike,
                              value: '${weather.feelsLike.round()}°',
                              icon: Icons.thermostat,
                            ),
                            WeatherInfoCard(
                              label: AppStrings.humidity,
                              value: '${weather.humidity}%',
                              icon: Icons.water_drop,
                            ),
                            WeatherInfoCard(
                              label: AppStrings.wind,
                              value: '${weather.windSpeed} m/s',
                              icon: Icons.air,
                            ),
                            WeatherInfoCard(
                              label: AppStrings.condition,
                              value: weather.description,
                              icon: Icons.info_outline,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            loading: () => const WeatherShimmer(),
            error: (error, stack) => Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.location_off_outlined,
                        size: 80,
                        color: AppColors.white70,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      error.toString().contains(AppStrings.cityNotFound) 
                          ? AppStrings.oopsCityNotFound 
                          : AppStrings.somethingWentWrong,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      error.toString().contains(AppStrings.cityNotFound)
                          ? AppStrings.citySearchErrorDescription
                          : error.toString(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white70,
                          ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        ref.read(weatherNotifierProvider.notifier).fetchWeather();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: Theme.of(context).colorScheme.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(Icons.my_location),
                      label: const Text(AppStrings.tryCurrentLocation),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
