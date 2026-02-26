import 'dart:convert';
import 'package:http/http.dart' as http;

class GeocodingService {
  Future<LatLng?> getLatLngFromAddress(String address) async {
    final uri = Uri.parse(
      "https://nominatim.openstreetmap.org/search"
      "?q=${Uri.encodeComponent(address)}"
      "&format=json"
      "&limit=1",
    );

    final response = await http.get(
      uri,
      headers: {
        // REQUIRED by Nominatim usage policy
        "User-Agent": "local_ride_app",
      },
    );

    if (response.statusCode != 200) return null;

    final data = jsonDecode(response.body) as List;
    if (data.isEmpty) return null;

    return LatLng(
      latitude: double.parse(data[0]['lat']),
      longitude: double.parse(data[0]['lon']),
    );
  }
}

class LatLng {
  final double latitude;
  final double longitude;

  LatLng({required this.latitude, required this.longitude});
}