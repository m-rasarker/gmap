// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
//
// class LivePolylineMap extends StatefulWidget {
//   @override
//   _LivePolylineMapState createState() => _LivePolylineMapState();
// }
//
// class _LivePolylineMapState extends State<LivePolylineMap> {
//   GoogleMapController? _mapController;
//   final List<LatLng> _polyPoints = [];
//   StreamSubscription<Position>? _positionStream;
//
//
//   // Future<double> GetDistanceCalculate() async {
//   //   // Example coordinates: San Francisco to Los Angeles
//   //   double sfLat = 37.7749,
//   //       sfLng = -122.4194;
//   //   double laLat = 34.0522,
//   //       laLng = -118.2437;
//   //
//   //   // Using Geolocator plugin
//   //   double distanceMeters = Geolocator.distanceBetween(
//   //     sfLat, sfLng,
//   //     laLat, laLng,
//   //   );
//   //   return distanceMeters;
//   // }
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     _startLiveTracking();
//   }
//
//   void _startLiveTracking() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       await Geolocator.openLocationSettings();
//       return;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return;
//     }
//
//     final locationSettings = LocationSettings(
//       accuracy: LocationAccuracy.high,
//       distanceFilter: 10,
//     );
//
//     _positionStream = Geolocator.getPositionStream(
//       locationSettings: locationSettings,
//     ).listen((Position pos) {
//       LatLng current = LatLng(pos.latitude, pos.longitude);
//
//       _mapController?.animateCamera(
//         CameraUpdate.newLatLng(current),
//       );
//
//       setState(() {
//         _polyPoints.add(current);
//       });
//     });
//   }
//
//
//
//   @override
//   void dispose() {
//     _positionStream?.cancel();
//     super.dispose();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: _polyPoints.isNotEmpty ? _polyPoints.first : LatLng(0, 0),
//           zoom: 15,
//         ),
//         polylines: <Polyline>{
//           Polyline(
//             polylineId: PolylineId('myRoad'),
//             points: _polyPoints,
//             width: 4,
//             color: Colors.red,
//             jointType: JointType.round,
//             endCap: Cap.roundCap,
//           ),
//         },
//         onMapCreated: (controller) => _mapController = controller,
//         myLocationEnabled: true,
//       ),
//
//       floatingActionButton: SingleChildScrollView(
//         child:  Column(
//
//             children: [
//
//
//
//               FloatingActionButton(
//                 onPressed: () {
//                             _startLiveTracking();
//                             print(_polyPoints);
//                           },
//                 child: const Icon(Icons.location_history),
//               ),
//
//
//
//             ]
//         ),
//
//       ),
//
//     );
//   }
//
//
//
//
//   }
