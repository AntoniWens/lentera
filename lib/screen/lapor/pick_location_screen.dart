import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/screen/seperate/custom_button.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
import 'package:geolocator/geolocator.dart' as geolocator;

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});

  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen> {
  CameraOptions? _cameraOptions;
  bool _loading = true;

  MapboxMap? mapboxMap;

  double latitude = 0.0;
  double longitude = 0.0;
  String address = '';


  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _loading = false;
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _loading = false;
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _loading = false;
      });
      return;
    }

    geolocator.Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;
    address = await getAddress();
    setState(() {
      _loading = false;
    });

    _cameraOptions = CameraOptions(
      center: Point(
        coordinates: mapbox.Position(position.longitude, position.latitude),
      ),
      zoom: 15.0,
    );
    if (mapboxMap != null) {
      mapboxMap?.setCamera(_cameraOptions!);
    }
  }

  Future<String> getAddress() async {
    List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
    Placemark place = placemarks[0];
    return "${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}";
  }

  Future<void> getCurrentLocationM() async {
    geolocator.Position position = await Geolocator.getCurrentPosition();

    latitude = position.latitude;
    longitude = position.longitude;

    address = await getAddress();

    _cameraOptions = CameraOptions(
      center: Point(
        coordinates: mapbox.Position(position.longitude, position.latitude),
      ),
      zoom: 15.0,
    );
    mapboxMap?.setCamera(_cameraOptions!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Image.asset(
                    'assets/images/back-button.png',
                    width: 24,
                    height: 24,
                  ),
                ),
                Text(
                  'Cari Lokasi',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            Expanded(
              child: Stack(
                children: [
                  _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _cameraOptions == null
                      ? const Center(child: Text('Location not available'))
                      : MapWidget(
                    cameraOptions: _cameraOptions!,
                    onMapCreated: (map) {
                      mapboxMap = map;
                    },
                    onCameraChangeListener: (e) async{
                      latitude = e.cameraState.center.coordinates.lat.toDouble();
                      longitude = e.cameraState.center.coordinates.lng.toDouble();
                      address = await getAddress();
                    },
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: IconButton(
                      onPressed: () {
                        getCurrentLocationM();
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(
                            Colors.white),
                      ),
                      icon: Image.asset(
                        'assets/images/current_loc.png',
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                  Center(
                    child: Image.asset(
                      'assets/images/gps.png',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: CustomButton(onTap: () {
                      Navigator.pop(context, {
                        'latitude': latitude,
                        'longitude': longitude,
                        'address': address
                      });
                    }, text: 'Simpan'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
