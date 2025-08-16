import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Assignment extends StatefulWidget {
  const Assignment({super.key});

  @override
  State<Assignment> createState() => _AssignmentState();
}

class _AssignmentState extends State<Assignment> {
  Position? _liveLocation;
 final List<LatLng> _polyPoints= [];
 BitmapDescriptor? customIcon;


  Future<void> _loadCustomIcon() async {
    customIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(devicePixelRatio: 2.5),
      'assets/images/ruhul_pic_mar.png',
    );
    setState(() {});
  }














  // Check location permission
  Future<bool> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      return true;
    } else {
      return false;
    }
  }

  // Request location permission
  Future<bool> _requestLocationPermission() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      return true;
    } else {
      return false;
    }
  }

  // GPS status
  Future<bool> _checkIfGPSEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  Future<void> _listenCurrentLocation() async {
    if (await _checkLocationPermission()) {
      if (await _checkIfGPSEnabled()) {
        Geolocator.getPositionStream().listen((location) {
          LatLng current = LatLng(location.latitude, location.longitude);
          _liveLocation = location;
          _polyPoints.add(current);
          setState(() {});
        });
      } else {
        Geolocator.openLocationSettings();
      }
    } else {
      print('Permission is not available');
      if (await _requestLocationPermission()) {


      } else {
        Geolocator.openAppSettings();
      }
    }
  }





  @override
  void initState() {
    super.initState();
   // WidgetsBinding.instance.addPostFrameCallback((_) {

        _listenCurrentLocation();
          _loadCustomIcon();
        setState(() {

        });

   // });
  }

  @override
  void dispose() {
  //  positionStream?.cancel();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Location')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(

          // form home camera position
          target: LatLng(23.794768798292615, 90.42688352461742),
        ///  target: LatLng(23.794768798292615, 90.42688352461742),
          ///         // form office camera position
         // target: LatLng(23.76903190779703, 90.42196512105622),

          zoom: 16,
        ),

        markers: <Marker>{
          Marker(
            markerId: MarkerId('Starting from Here'),
          //  position:   LatLng(23.794768798292615, 90.42688352461742)   ,
             position: _polyPoints.isEmpty ? LatLng(23.794768798292615, 90.42688352461742) : _polyPoints[0] ,
            //(value?.length ?? 0) <= 6
           // position: _liveLocation != null? _polyPoints[0] : LatLng(23.794768798292615, 90.42688352461742),

            draggable: true,
            flat: false,
            onTap: () {
              print('Tapped on my office marker');
            },
            onDrag: (LatLng latLng) {
              // print(latLng);
            },
            onDragEnd: (LatLng latLng) {
              print(latLng);
            },
            onDragStart: (LatLng latLng) {
              print(latLng);
            },
            infoWindow: InfoWindow(
              title: 'Start from here',
              onTap: () {
                print('Tapped in starting point');
              },
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
          ),
          Marker(
            markerId: MarkerId('Ending in Here'),
            position: _liveLocation != null? LatLng(_liveLocation!.latitude, _liveLocation!.longitude) : LatLng(23.794768798292615, 90.42688352461742) ,
            draggable: true,
            flat: false,
            onTap: () {
              print('Ending Point');
            },
            onDrag: (LatLng latLng) {
              // print(latLng);
            },
            onDragEnd: (LatLng latLng) {
              print(latLng);
            },
            onDragStart: (LatLng latLng) {
              print(latLng);
            },
            infoWindow: InfoWindow(
              title: 'Ending point',
              onTap: () {
                print('Tapped in Ending point');
              },
            ),
            //  icon: BitmapDescriptor.defaultMarkerWithHue(
            //   BitmapDescriptor.hueGreen,
            // ),

              icon: customIcon ?? BitmapDescriptor.defaultMarker





          ),

        },

        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId('myRoad'),
            points: _polyPoints,
            width: 4,
            color: Colors.red,
            jointType: JointType.round,
            endCap: Cap.roundCap,
          ),
        },

    ),
      // floatingActionButton: SingleChildScrollView(
      //   child:  Column(
      //
      //       children: [
      //         FloatingActionButton(
      //           onPressed: () {
      //             _getCurrentLocation();
      //           },
      //           child:
      //           Icon(Icons.my_location_outlined),
      //         ),
      //
      //
      //         Text(
      //           'Lat:${_liveLocation?.latitude} Long:${_liveLocation?.longitude}',
      //         ),
      //         Text(_liveLocation?.isMocked.toString() ?? ''),
      //         Text('Live Location: $_liveLocation'),
      //
      //
      //
      //           FloatingActionButton(
      //             onPressed: () {
      //               _listenCurrentLocation();
      //             },
      //             child: const Icon(Icons.location_history),
      //           ),
      //
      //
      //
      //       ]
      //     ),
      //
      // ),
      //









    );
  }
}



