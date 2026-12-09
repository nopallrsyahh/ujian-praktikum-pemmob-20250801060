import 'package:geolocator/geolocator.dart';
import '../constants/app_constants.dart';

class LocationResult {
  final double latitude;
  final double longitude;
  final bool isFallback;

  const LocationResult({
    required this.latitude,
    required this.longitude,
    required this.isFallback,
  });
}

class LocationService {
  /// Mengambil titik koordinat GPS saat ini menggunakan geolocator.
  /// Jika layanan lokasi nonaktif atau izin ditolak emulator, mengembalikan
  /// koordinat fallback kampus.
  Future<LocationResult> getCurrentLocation() async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResult(
          latitude: AppConstants.fallbackLatitude,
          longitude: AppConstants.fallbackLongitude,
          isFallback: true,
        );
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const LocationResult(
            latitude: AppConstants.fallbackLatitude,
            longitude: AppConstants.fallbackLongitude,
            isFallback: true,
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationResult(
          latitude: AppConstants.fallbackLatitude,
          longitude: AppConstants.fallbackLongitude,
          isFallback: true,
        );
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        isFallback: false,
      );
    } catch (_) {
      return const LocationResult(
        latitude: AppConstants.fallbackLatitude,
        longitude: AppConstants.fallbackLongitude,
        isFallback: true,
      );
    }
  }
}
