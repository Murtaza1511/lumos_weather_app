import 'package:geolocator/geolocator.dart';
import 'package:location/location.dart' as loc;
import '../../../../core/constants/app_strings.dart';

/// Service responsible for handling device location logic.
/// 
/// Uses both `location` and `geolocator` packages to ensure proper 
/// service enabling and permission handling across platforms.
class LocationService {
  /// Checks for location services and permissions, then returns the current position.
  /// 
  /// Throws an error message if:
  /// * Location service is disabled and the user refuses to enable it.
  /// * Location permission is denied or permanently denied.
  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    final location = loc.Location();

    // Check if service is enabled and request if not
    try {
      serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          return Future.error(AppStrings.locationDisabled);
        }
      }
    } catch (e) {
      // If status check fails on startup, try to request it directly or handle gracefully
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return Future.error(AppStrings.locationDisabled);
      }
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error(AppStrings.locationDenied);
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(AppStrings.locationPermanentlyDenied);
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
