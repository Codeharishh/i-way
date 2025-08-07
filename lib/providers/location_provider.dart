import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../models/order_model.dart';

class LocationProvider extends ChangeNotifier {
  Position? _currentPosition;
  Address? _selectedPickupAddress;
  Address? _selectedDeliveryAddress;
  bool _isLoading = false;
  String? _error;
  bool _locationPermissionGranted = false;

  Position? get currentPosition => _currentPosition;
  Address? get selectedPickupAddress => _selectedPickupAddress;
  Address? get selectedDeliveryAddress => _selectedDeliveryAddress;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get locationPermissionGranted => _locationPermissionGranted;

  Future<void> checkLocationPermission() async {
    try {
      _isLoading = true;
      notifyListeners();

      LocationPermission permission = await Geolocator.checkPermission();
      
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      _locationPermissionGranted = permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;

      if (_locationPermissionGranted) {
        await getCurrentLocation();
      } else {
        _error = 'Location permission denied';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Address?> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        return Address(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          address: '${placemark.street}, ${placemark.subLocality}',
          city: placemark.locality ?? '',
          state: placemark.administrativeArea ?? '',
          pincode: placemark.postalCode ?? '',
          latitude: latitude,
          longitude: longitude,
          landmark: placemark.name,
        );
      }
      return null;
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Address>> searchAddresses(String query) async {
    try {
      _isLoading = true;
      notifyListeners();

      List<Location> locations = await locationFromAddress(query);
      List<Address> addresses = [];

      for (Location location in locations) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          final placemark = placemarks.first;
          addresses.add(Address(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            address: '${placemark.street}, ${placemark.subLocality}',
            city: placemark.locality ?? '',
            state: placemark.administrativeArea ?? '',
            pincode: placemark.postalCode ?? '',
            latitude: location.latitude,
            longitude: location.longitude,
            landmark: placemark.name,
          ));
        }
      }

      return addresses;
    } catch (e) {
      _error = e.toString();
      return [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setPickupAddress(Address address) {
    _selectedPickupAddress = address;
    notifyListeners();
  }

  void setDeliveryAddress(Address address) {
    _selectedDeliveryAddress = address;
    notifyListeners();
  }

  void clearPickupAddress() {
    _selectedPickupAddress = null;
    notifyListeners();
  }

  void clearDeliveryAddress() {
    _selectedDeliveryAddress = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  double? calculateDistance(Address? address1, Address? address2) {
    if (address1 == null || address2 == null) return null;

    return Geolocator.distanceBetween(
      address1.latitude,
      address1.longitude,
      address2.latitude,
      address2.longitude,
    );
  }

  double? calculateDistanceFromCurrent(Address? address) {
    if (_currentPosition == null || address == null) return null;

    return Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      address.latitude,
      address.longitude,
    );
  }
}