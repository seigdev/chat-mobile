import 'dart:async';
import 'package:location/location.dart';

class LocationService {
  static Location location = Location();

  double longitude = 0;

  double latitude = 0;

  static Future<bool> requestLocationPermission() async {
    var serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return false;
      }
    }
    var permissionStatus = await location.hasPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        // Permission denied by user
        return false;
      }
    }

    return permissionStatus == PermissionStatus.granted;
  }

  Future<void> getCurrentLocation() async {
    if (await requestLocationPermission()) {
      final locationData = await location.getLocation();
      longitude = locationData.longitude ?? 0.0;
      latitude = locationData.latitude ?? 0.0;
    } else {
      requestLocationPermission();
      final locationData = await location.getLocation();
      longitude = locationData.longitude ?? 0.0;
      latitude = locationData.latitude ?? 0.0;
    }
  }
}
