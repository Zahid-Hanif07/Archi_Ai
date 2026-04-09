// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:http/http.dart' as http;

// // ─── Place suggestion model ───────────────────────────────────────────────────
// class PlaceSuggestion {
//   const PlaceSuggestion({
//     required this.placeId,
//     required this.mainText,
//     required this.secondaryText,
//     required this.fullText,
//   });

//   final String placeId;
//   final String mainText;
//   final String secondaryText;
//   final String fullText;
// }

// // ─── Selected location model ──────────────────────────────────────────────────
// class SelectedLocation {
//   const SelectedLocation({
//     required this.latLng,
//     required this.address,
//     required this.shortAddress,
//   });

//   final LatLng latLng;
//   final String address;
//   final String shortAddress;
// }

// // ─── Location Controller ──────────────────────────────────────────────────────
// class LocationController extends ChangeNotifier {
//   // ── Map controller ──────────────────────────────────────────────────────────
//   GoogleMapController? _mapController;

//   // ── State ────────────────────────────────────────────────────────────────────
//   SelectedLocation? _selected;
//   LatLng? _markerPosition;
//   Set<Marker> _markers = {};
//   bool _isLoadingLoc = false;
//   bool _isSearching = false;
//   String _searchQuery = '';
//   List<PlaceSuggestion> _suggestions = [];
//   String? _errorMessage;
//   bool _showSuggestions = false;

//   // Default camera — Pakistan center
//   static const CameraPosition kDefaultCamera = CameraPosition(
//     target: LatLng(30.3753, 69.3451),
//     zoom: 5.5,
//   );

//   // ── Getters ──────────────────────────────────────────────────────────────────
//   SelectedLocation? get selected => _selected;
//   LatLng? get markerPosition => _markerPosition;
//   Set<Marker> get markers => _markers;
//   bool get isLoadingLoc => _isLoadingLoc;
//   bool get isSearching => _isSearching;
//   String get searchQuery => _searchQuery;
//   List<PlaceSuggestion> get suggestions => _suggestions;
//   String? get errorMessage => _errorMessage;
//   bool get showSuggestions => _showSuggestions;
//   bool get hasSelection => _selected != null;

//    // ── MapController stream for moving camera ───────────────────────────────
//   // flutter_map uses MapController — we expose a stream
//   final StreamController<_MapMove> _mapMoveStream = StreamController.broadcast();
//   Stream<_MapMove> get mapMoveStream => _mapMoveStream.stream;

//   // ── Search debounce ──────────────────────────────────────────────────────────
//   Timer? _debounce;

//   // // ── Map controller init ───────────────────────────────────────────────────────
//   // void onMapCreated(GoogleMapController controller) {
//   //   _mapController = controller;
//   // }

//   // ── Search query handler ─────────────────────────────────────────────────────
//   void onSearchChanged(String query) {
//     _searchQuery = query;
//     _showSuggestions = query.isNotEmpty;
//     _debounce?.cancel();

//     if (query.isEmpty) {
//       _suggestions = [];
//       _showSuggestions = false;
//       notifyListeners();
//       return;
//     }

//     setState(() => _isSearching = true);

//     _debounce = Timer(const Duration(milliseconds: 500), () {
//       _fetchSuggestions(query);
//     });
//   }

//   // ── Nominatim Search (FREE — No API Key) ─────────────────────────────────
//   Future<void> _fetchSuggestions(String query) async {
//     try {
//       final uri = Uri.parse(
//         'https://nominatim.openstreetmap.org/search'
//         '?q=${Uri.encodeComponent(query)}'
//         '&format=json'
//         '&addressdetails=1'
//         '&limit=6'
//         '&accept-language=en',
//       );

//       final response = await http.get(uri, headers: {
//         'User-Agent': 'ArchiAI-App/1.0',  // Nominatim requires User-Agent
//       });

//       if (response.statusCode == 200) {
//         final List data = jsonDecode(response.body);
//         _suggestions = data.map((item) {
//           final address = item['address'] as Map<String, dynamic>? ?? {};
//           // Build short name from address parts
//           final city    = address['city']     ??
//                           address['town']     ??
//                           address['village']  ??
//                           address['county']   ?? '';
//           final country = address['country']  ?? '';
//           final road    = address['road']     ??
//                           address['suburb']   ??
//                           address['neighbourhood'] ?? '';

//           String shortName = '';
//           if (road.isNotEmpty)   shortName += '$road, ';
//           if (city.isNotEmpty)   shortName += city;
//           if (shortName.isEmpty) shortName = item['display_name'].toString().split(',').take(2).join(',');

//           return PlaceSuggestion(
//             displayName: item['display_name'] ?? '',
//             shortName:   shortName.trim().replaceAll(RegExp(r',\s*$'), ''),
//             lat:         double.parse(item['lat'].toString()),
//             lng:         double.parse(item['lon'].toString()),
//           );
//         }).toList();
//       } else {
//         _suggestions = [];
//       }
//     } catch (e) {
//       _suggestions  = [];
//       _errorMessage = 'Search failed. Check internet connection.';
//     } finally {
//       _isSearching = false;
//       notifyListeners();
//     }
//   }

//   // ── Fetch Places Autocomplete ─────────────────────────────────────────────────
//   Future<void> _fetchSuggestions(String query) async {
//     try {
//       final uri = Uri.parse(
//         'https://maps.googleapis.com/maps/api/place/autocomplete/json'
//         '?input=${Uri.encodeComponent(query)}'
//         '&key=$kGoogleApiKey'
//         '&language=en'
//         '&components=country:pk', // limit to Pakistan — change if needed
//       );

//       final response = await http.get(uri);
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'OK') {
//           _suggestions = (data['predictions'] as List).map((p) {
//             final terms = p['terms'] as List? ?? [];
//             return PlaceSuggestion(
//               placeId: p['place_id'],
//               mainText: p['structured_formatting']?['main_text'] ?? query,
//               secondaryText:
//                   p['structured_formatting']?['secondary_text'] ?? '',
//               fullText: p['description'],
//             );
//           }).toList();
//         } else {
//           _suggestions = [];
//         }
//       }
//     } catch (e) {
//       _suggestions = [];
//       _errorMessage = 'Search failed. Check your API key.';
//     } finally {
//       setState(() => _isSearching = false);
//     }
//   }

//   // ── Select suggestion → get details → move camera ────────────────────────────
//   Future<void> selectSuggestion(PlaceSuggestion suggestion) async {
//     _showSuggestions = false;
//     _searchQuery = suggestion.fullText;
//     setState(() => _isLoadingLoc = true);

//     try {
//       final uri = Uri.parse(
//         'https://maps.googleapis.com/maps/api/place/details/json'
//         '?place_id=${suggestion.placeId}'
//         '&fields=geometry,formatted_address'
//         '&key=$kGoogleApiKey',
//       );

//       final response = await http.get(uri);
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final result = data['result'];
//         final loc = result['geometry']['location'];

//         final latLng = LatLng(loc['lat'], loc['lng']);
//         final address = result['formatted_address'] ?? suggestion.fullText;

//         await _setLocation(latLng, address, suggestion.mainText);
//       }
//     } catch (e) {
//       _errorMessage = 'Failed to get place details.';
//     } finally {
//       setState(() => _isLoadingLoc = false);
//     }
//   }

//   // ── Tap on map ────────────────────────────────────────────────────────────────
//   Future<void> onMapTap(LatLng latLng) async {
//     _showSuggestions = false;
//     setState(() => _isLoadingLoc = true);

//     try {
//       final address = await _reverseGeocode(latLng);
//       await _setLocation(latLng, address, _shortAddress(address));
//     } catch (e) {
//       // Even if reverse geocoding fails, still pin the marker
//       await _setLocation(
//         latLng,
//         'Lat: ${latLng.latitude.toStringAsFixed(5)}, '
//             'Lng: ${latLng.longitude.toStringAsFixed(5)}',
//         'Custom Location',
//       );
//     } finally {
//       setState(() => _isLoadingLoc = false);
//     }
//   }

//   // ── Current location ───────────────────────────────────────────────────────────
//   Future<void> getCurrentLocation() async {
//     setState(() => _isLoadingLoc = true);
//     _errorMessage = null;

//     try {
//       // Check permissions
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.denied) {
//           _errorMessage = 'Location permission denied.';
//           setState(() => _isLoadingLoc = false);
//           return;
//         }
//       }
//       if (permission == LocationPermission.deniedForever) {
//         _errorMessage =
//             'Location permission permanently denied. Enable in settings.';
//         setState(() => _isLoadingLoc = false);
//         return;
//       }

//       final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//         timeLimit: const Duration(seconds: 10),
//       );

//       final latLng = LatLng(position.latitude, position.longitude);
//       final address = await _reverseGeocode(latLng);
//       await _setLocation(latLng, address, _shortAddress(address));
//     } on TimeoutException {
//       _errorMessage = 'Location timeout. Try again.';
//     } catch (e) {
//       _errorMessage = 'Could not get location: $e';
//     } finally {
//       setState(() => _isLoadingLoc = false);
//     }
//   }

//   // ── Reverse geocode lat/lng → address ─────────────────────────────────────────
//   Future<String> _reverseGeocode(LatLng latLng) async {
//     try {
//       final uri = Uri.parse(
//         'https://maps.googleapis.com/maps/api/geocode/json'
//         '?latlng=${latLng.latitude},${latLng.longitude}'
//         '&key=$kGoogleApiKey'
//         '&language=en',
//       );
//       final response = await http.get(uri);
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'OK' && data['results'].isNotEmpty) {
//           return data['results'][0]['formatted_address'];
//         }
//       }
//     } catch (_) {}
//     return 'Lat: ${latLng.latitude.toStringAsFixed(5)}, '
//         'Lng: ${latLng.longitude.toStringAsFixed(5)}';
//   }

//   // ── Internal: set selected location + move camera + place marker ──────────────
//   Future<void> _setLocation(
//       LatLng latLng, String address, String shortAddr) async {
//     _markerPosition = latLng;
//     _selected = SelectedLocation(
//       latLng: latLng,
//       address: address,
//       shortAddress: shortAddr,
//     );

//     // Update marker
//     _markers = {
//       Marker(
//         markerId: const MarkerId('selected'),
//         position: latLng,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
//         infoWindow: InfoWindow(
//           title: shortAddr,
//           snippet: address,
//         ),
//       ),
//     };

//     // Animate camera
//     _mapController?.animateCamera(
//       CameraUpdate.newCameraPosition(
//         CameraPosition(target: latLng, zoom: 15.5),
//       ),
//     );

//     notifyListeners();
//   }

//   // ── Clear selection ────────────────────────────────────────────────────────────
//   void clearSelection() {
//     _selected = null;
//     _markerPosition = null;
//     _markers = {};
//     _searchQuery = '';
//     _suggestions = [];
//     _showSuggestions = false;
//     notifyListeners();
//   }

//   // ── Hide suggestions ──────────────────────────────────────────────────────────
//   void hideSuggestions() {
//     _showSuggestions = false;
//     notifyListeners();
//   }

//   // ── Helper ────────────────────────────────────────────────────────────────────
//   String _shortAddress(String full) {
//     final parts = full.split(',');
//     return parts.take(2).join(',').trim();
//   }

//   void setState(VoidCallback fn) {
//     fn();
//     notifyListeners();
//   }

//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _mapController?.dispose();
//     super.dispose();
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

// ─────────────────────────────────────────────────────────────────────────────
// LocationController — ChangeNotifier
// Sara state yahan hai. Koi StatefulWidget nahi.
// Nominatim (OpenStreetMap) — Bilkul Free, Koi API Key Nahi!
// ─────────────────────────────────────────────────────────────────────────────

// ─── Place Suggestion Model ───────────────────────────────────────────────────
class PlaceSuggestion {
  const PlaceSuggestion({
    required this.displayName,
    required this.shortName,
    required this.lat,
    required this.lng,
  });
  final String displayName;
  final String shortName;
  final double lat;
  final double lng;
}

// ─── Selected Location Model ──────────────────────────────────────────────────
class SelectedLocation {
  const SelectedLocation({
    required this.latLng,
    required this.address,
    required this.shortAddress,
  });
  final LatLng latLng;
  final String address;
  final String shortAddress;
}

// ─── Location Controller ──────────────────────────────────────────────────────
class LocationController extends ChangeNotifier {
  // ── MapController (flutter_map) — yahan rakha hai controller mein ─────────
  final MapController mapController = MapController();

  // ── TextEditingController + FocusNode — yahan rakha, StatelessWidget mein nahi
  final TextEditingController searchTextController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  // ── Default Position — Pakistan ───────────────────────────────────────────
  static const LatLng kDefaultCenter = LatLng(30.3753, 69.3451);
  static const double kDefaultZoom = 5.5;

  // ── Private State ─────────────────────────────────────────────────────────
  SelectedLocation? _selected;
  LatLng? _markerPosition;
  bool _isLoadingLoc = false;
  bool _isSearching = false;
  String _searchQuery = '';
  List<PlaceSuggestion> _suggestions = [];
  String? _errorMessage;
  bool _showSuggestions = false;

  // ── Getters ───────────────────────────────────────────────────────────────
  SelectedLocation? get selected => _selected;
  LatLng? get markerPosition => _markerPosition;
  bool get isLoadingLoc => _isLoadingLoc;
  bool get isSearching => _isSearching;
  String get searchQuery => _searchQuery;
  List<PlaceSuggestion> get suggestions => _suggestions;
  String? get errorMessage => _errorMessage;
  bool get showSuggestions => _showSuggestions;
  bool get hasSelection => _selected != null;

  // ── Debounce Timer ────────────────────────────────────────────────────────
  Timer? _debounce;

  // ── Search Changed ────────────────────────────────────────────────────────
  void onSearchChanged(String query) {
    _searchQuery = query;
    _showSuggestions = query.isNotEmpty;
    _debounce?.cancel();

    if (query.isEmpty) {
      _suggestions = [];
      _showSuggestions = false;
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    _debounce = Timer(const Duration(milliseconds: 600), () {
      _fetchSuggestions(query);
    });
  }

  // ── Clear Search ──────────────────────────────────────────────────────────
  void clearSearch() {
    searchTextController.clear();
    _searchQuery = '';
    _suggestions = [];
    _showSuggestions = false;
    notifyListeners();
  }

  // ── Hide Suggestions ──────────────────────────────────────────────────────
  void hideSuggestions() {
    _showSuggestions = false;
    notifyListeners();
  }

  // ── Nominatim Autocomplete Search (FREE) ──────────────────────────────────
  Future<void> _fetchSuggestions(String query) async {
    try {
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/search'
        '?q=${Uri.encodeComponent(query)}'
        '&format=json'
        '&addressdetails=1'
        '&limit=6'
        '&accept-language=en',
      );

      final response = await http.get(uri, headers: {
        'User-Agent': 'ArchiAI-App/1.0',
      });

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        _suggestions = data.map((item) {
          final address = item['address'] as Map<String, dynamic>? ?? {};
          final city = address['city'] ??
              address['town'] ??
              address['village'] ??
              address['county'] ??
              '';
          final road = address['road'] ??
              address['suburb'] ??
              address['neighbourhood'] ??
              '';

          String shortName = '';
          if (road.isNotEmpty) shortName += '$road, ';
          if (city.isNotEmpty) shortName += city;
          if (shortName.isEmpty) {
            shortName =
                (item['display_name'] as String).split(',').take(2).join(',');
          }

          return PlaceSuggestion(
            displayName: item['display_name'] ?? '',
            shortName: shortName.trim().replaceAll(RegExp(r',\s*$'), ''),
            lat: double.parse(item['lat'].toString()),
            lng: double.parse(item['lon'].toString()),
          );
        }).toList();
      } else {
        _suggestions = [];
      }
    } catch (e) {
      _suggestions = [];
      _errorMessage = 'Search nahi ho saka. Internet check karein.';
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  // ── Suggestion Select ─────────────────────────────────────────────────────
  Future<void> selectSuggestion(PlaceSuggestion suggestion) async {
    _showSuggestions = false;
    _searchQuery = suggestion.shortName;
    searchTextController.text = suggestion.shortName;
    searchFocusNode.unfocus();
    _isLoadingLoc = true;
    notifyListeners();

    final latLng = LatLng(suggestion.lat, suggestion.lng);
    await _setLocation(latLng, suggestion.displayName, suggestion.shortName);

    _isLoadingLoc = false;
    notifyListeners();
  }

  // ── Map Tap ───────────────────────────────────────────────────────────────
  Future<void> onMapTap(LatLng latLng) async {
    _showSuggestions = false;
    searchFocusNode.unfocus();
    _isLoadingLoc = true;
    notifyListeners();

    try {
      final address = await _reverseGeocode(latLng);
      await _setLocation(latLng, address, _shortAddress(address));
    } catch (_) {
      await _setLocation(
        latLng,
        'Lat: ${latLng.latitude.toStringAsFixed(5)}, '
            'Lng: ${latLng.longitude.toStringAsFixed(5)}',
        'Custom Location',
      );
    } finally {
      _isLoadingLoc = false;
      notifyListeners();
    }
  }

  // ── Current Location (GPS) ────────────────────────────────────────────────
  Future<void> getCurrentLocation() async {
    _isLoadingLoc = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // GPS service check
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _errorMessage = 'GPS band hai. Phone mein location ON karein.';
        _isLoadingLoc = false;
        notifyListeners();
        return;
      }

      // Permission check
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _errorMessage = 'Location permission deny ho gai.';
          _isLoadingLoc = false;
          notifyListeners();
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _errorMessage = 'Permission permanently deny hai. Settings mein jao.';
        _isLoadingLoc = false;
        notifyListeners();
        return;
      }

      // Get GPS position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      final latLng = LatLng(position.latitude, position.longitude);
      final address = await _reverseGeocode(latLng);
      await _setLocation(latLng, address, _shortAddress(address));
    } on TimeoutException {
      _errorMessage = 'Location timeout. Dobara try karein.';
    } catch (e) {
      _errorMessage = 'Location nahi mili. Dobara try karein.';
    } finally {
      _isLoadingLoc = false;
      notifyListeners();
    }
  }

  // ── Zoom In ───────────────────────────────────────────────────────────────
  void zoomIn() {
    final z = mapController.camera.zoom;
    if (z < 18) mapController.move(mapController.camera.center, z + 1);
  }

  // ── Zoom Out ──────────────────────────────────────────────────────────────
  void zoomOut() {
    final z = mapController.camera.zoom;
    if (z > 3) mapController.move(mapController.camera.center, z - 1);
  }

  // ── Clear Selection ───────────────────────────────────────────────────────
  void clearSelection() {
    _selected = null;
    _markerPosition = null;
    _searchQuery = '';
    _showSuggestions = false;
    searchTextController.clear();
    notifyListeners();
  }

  // ── Clear Error ───────────────────────────────────────────────────────────
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // ── Reverse Geocode — Nominatim (FREE) ───────────────────────────────────
  Future<String> _reverseGeocode(LatLng latLng) async {
    try {
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse'
        '?lat=${latLng.latitude}'
        '&lon=${latLng.longitude}'
        '&format=json'
        '&accept-language=en',
      );

      final response = await http.get(uri, headers: {
        'User-Agent': 'ArchiAI-App/1.0',
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['display_name'] ?? _fallbackAddress(latLng);
      }
    } catch (_) {}
    return _fallbackAddress(latLng);
  }

  // ── Set Location + Move Camera ────────────────────────────────────────────
  Future<void> _setLocation(
      LatLng latLng, String address, String shortAddr) async {
    _markerPosition = latLng;
    _selected = SelectedLocation(
      latLng: latLng,
      address: address,
      shortAddress: shortAddr,
    );

    // Camera move — mapController yahan hai, StatelessWidget mein nahi!
    mapController.move(latLng, 15.5);
    notifyListeners();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────
  String _shortAddress(String full) {
    final parts = full.split(',');
    return parts.take(2).join(',').trim();
  }

  String _fallbackAddress(LatLng l) => 'Lat: ${l.latitude.toStringAsFixed(5)}, '
      'Lng: ${l.longitude.toStringAsFixed(5)}';

  @override
  void dispose() {
    _debounce?.cancel();
    mapController.dispose();
    searchTextController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }
}
