import 'package:demo_application/exports.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;

  // Static location (New Delhi)
  static const LatLng _defaultLocation = LatLng(28.6139, 77.2090);

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('delhi_marker'),
      position: _defaultLocation,
      infoWindow: InfoWindow(
        title: 'New Delhi',
        snippet: 'Capital of India',
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Map Demo'),
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _defaultLocation,
          zoom: 12,
        ),
        markers: _markers,
        onMapCreated: (controller) {
          _mapController = controller;
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
      ),
    );
  }
}
