import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../state/ride_home_state.dart';
import '../../domain/promo.dart';
import '../../data/promo_repository.dart';
import '../../data/geocoding_service.dart';

final rideHomeControllerProvider =
    StateNotifierProvider<RideHomeController, RideHomeState>(
  (ref) => RideHomeController(),
);

class RideHomeController extends StateNotifier<RideHomeState> {
  final PromoRepository _promoRepository = PromoRepositoryImpl();
  final GeocodingService _geocoding = GeocodingService();

  static const _baseUrl = "http://10.0.2.2:8000";

  RideHomeController()
      : super(
          RideHomeReady(
            promo: Promo.empty, // make sure Promo.empty exists
            selectedTabIndex: 0,
          ),
        ) {
    _loadPromo();
  }

  RideHomeReady get _ready => state as RideHomeReady;

  Future<void> _loadPromo() async {
    try {
      final promo = await _promoRepository.fetchPromo();
      state = _ready.copyWith(promo: promo);
    } catch (_) {
      // ignore promo errors
    }
  }

  Future<void> findRide({
    required String pickupText,
    required String dropText,
  }) async {
    state = _ready.copyWith(
      isFindingDrivers: true,
      errorMessage: null,
    );

    try {
      if (pickupText.trim().isEmpty) {
        throw Exception("Please enter pickup location");
      }
      if (dropText.trim().isEmpty) {
        throw Exception("Please enter drop-off location");
      }

      final pickupLatLng = await _geocoding.getLatLngFromAddress(pickupText);

      if (pickupLatLng == null) {
        throw Exception("Pickup location not found");
      }

      final dropLatLng = await _geocoding.getLatLngFromAddress(dropText);

      if (dropLatLng == null) {
        throw Exception("Drop location not found");
      }

      final res = await http.post(
        Uri.parse("$_baseUrl/api/find-drivers"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "latitude": pickupLatLng.latitude,
          "longitude": pickupLatLng.longitude,
        }),
      );

      if (res.statusCode != 200) {
        throw Exception("API error ${res.statusCode}");
      }

      final json = jsonDecode(res.body) as Map<String, dynamic>;
      final drivers = (json['drivers'] as List).cast<Map<String, dynamic>>();

      state = _ready.copyWith(
        isFindingDrivers: false,
        drivers: drivers,
      );
    } catch (e) {
      state = _ready.copyWith(
        isFindingDrivers: false,
        errorMessage: e.toString(),
      );
    }
  }
}
