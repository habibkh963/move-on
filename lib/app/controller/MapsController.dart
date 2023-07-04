import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapsController extends GetxController {
  late Position _position;
  bool SorD = false;
  void SorDupdate() {
    SorD = !SorD;
    update();
  }

  Set<Marker> _markers = {};

  Set<Marker> get marker => _markers;
  Future<Position> getLocation() async {
    bool _serviceEnabled;

    LocationPermission _permissionGranted;

    _serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await Geolocator.openLocationSettings();
    }
    if (!_serviceEnabled) {
      throw Exception();
    }
    _permissionGranted = await Geolocator.checkPermission();
    if (_permissionGranted == LocationPermission.denied) {
      _permissionGranted = await Geolocator.requestPermission();
    }
    if (_permissionGranted == LocationPermission.deniedForever) {
      throw Exception();
    }
    _position = await Geolocator.getCurrentPosition();
    return _position;
  }

  BitmapDescriptor pinIcon = BitmapDescriptor.defaultMarkerWithHue(0.5);
  void setPinicon() {
    BitmapDescriptor.fromAssetImage(ImageConfiguration(size: Size(10, 10)),
            'assets/1486164730-114_79711.png')
        .then((value) => pinIcon = value);
  }

  String? mapStyle;
  void setStyle() {
    rootBundle.loadString('assets/style/map_style.txt').then((string) {
      mapStyle = string;
    });
  }

  Future<void> setsourcemarker(LatLng location) async {
    _markers
        .add(Marker(markerId: MarkerId('0'), onTap: () {}, position: location));

    update();
  }

  Future<void> setdestinationmarker(LatLng location) async {
    _markers
        .add(Marker(markerId: MarkerId('1'), onTap: () {}, position: location));

    update();
  }

  @override
  void onInit() async {
    setPinicon();
    getLocation();
    setStyle();

    super.onInit();
  }
}
