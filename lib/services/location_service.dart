import 'package:geolocator/geolocator.dart';
import 'dart:developer' as developer;

/// Model for location data
class LocationData {
  final double latitude;
  final double longitude;

  LocationData({
    required this.latitude,
    required this.longitude,
  });

  @override
  String toString() => 'Lat: ${latitude.toStringAsFixed(6)}, Lng: ${longitude.toStringAsFixed(6)}';
}

/// Service for handling GPS location operations
class LocationService {
  static final LocationService _instance = LocationService._internal();

  factory LocationService() {
    return _instance;
  }

  LocationService._internal();

  /// Request location permission
  Future<LocationPermission> _requestLocationPermission() async {
    return await Geolocator.requestPermission();
  }

  /// Check current location permission status
  Future<LocationPermission> _checkLocationPermission() async {
    return await Geolocator.checkPermission();
  }

  /// Get current GPS position
  Future<LocationData?> getCurrentLocation() async {
    try {
      // Check permission status
      LocationPermission permission = await _checkLocationPermission();

      // Request permission if denied
      if (permission == LocationPermission.denied) {
        permission = await _requestLocationPermission();
      }

      // Handle permanent denial
      if (permission == LocationPermission.deniedForever) {
        developer.log('Location permission denied forever');
        return null;
      }

      // Handle denial
      if (permission == LocationPermission.denied) {
        developer.log('Location permission denied');
        return null;
      }

      // Handle whileInUse on iOS
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        try {
          final position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
            timeLimit: const Duration(seconds: 10),
          );

          final location = LocationData(
            latitude: position.latitude,
            longitude: position.longitude,
          );

          developer.log('Location obtained: $location');
          return location;
        } catch (e) {
          developer.log('Error getting position: $e');
          return null;
        }
      }

      developer.log('Unhandled permission status: $permission');
      return null;
    } catch (e) {
      developer.log('Error in getCurrentLocation: $e');
      return null;
    }
  }

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Open location settings
  Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  /// Open app settings
  Future<bool> openAppSettings() async {
    return await Geolocator.openAppSettings();
  }
}
