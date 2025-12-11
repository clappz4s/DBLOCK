// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

// Additional imports
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_compass/flutter_compass.dart';
import 'dart:convert';
import 'dart:async';
import 'dart:math' as math;

class PolylineMapReactive extends StatefulWidget {
  const PolylineMapReactive({
    super.key,
    required this.width,
    required this.height,
    required this.sourceLatitude,
    required this.sourceLongitude,
    required this.customerLatitude,
    required this.customerLongitude,
    required this.orderRef,
    required this.googleApiKey,
    this.showInfoCards = false,
  });

  final double width;
  final double height;
  final double sourceLatitude;
  final double sourceLongitude;
  final double customerLatitude;
  final double customerLongitude;
  final DocumentReference orderRef;
  final String googleApiKey;
  final bool showInfoCards;

  @override
  State<PolylineMapReactive> createState() => _PolylineMapReactiveState();
}

class _PolylineMapReactiveState extends State<PolylineMapReactive>
    with TickerProviderStateMixin {
  gmaps.GoogleMapController? _mapController;
  gmaps.LatLng? _driverLocation;
  double _driverHeading = 0.0;

  StreamSubscription<Position>? _gpsStream;
  StreamSubscription<CompassEvent>? _compassStream;
  StreamSubscription<DocumentSnapshot>? _orderStream;

  Set<gmaps.Polyline> _polylines = {};
  List<gmaps.LatLng> _polylineCoordinates = [];

  late AnimationController _driverPulseController;
  late AnimationController _sourcePulseController;
  late AnimationController _destinationPulseController;
  late AnimationController _infoCardController;

  late Animation<double> _driverPulse1;
  late Animation<double> _driverPulse2;
  late Animation<double> _driverPulse3;
  late Animation<double> _sourcePulse1;
  late Animation<double> _sourcePulse2;
  late Animation<double> _sourcePulse3;
  late Animation<double> _destinationPulse1;
  late Animation<double> _destinationPulse2;
  late Animation<double> _destinationPulse3;
  late Animation<double> _infoCardOffset;
  late Animation<double> _infoCardOpacity;
  late Animation<double> _infoCardScale;

  gmaps.ScreenCoordinate? _driverCoord;
  gmaps.ScreenCoordinate? _sourceCoord;
  gmaps.ScreenCoordinate? _destinationCoord;

  Timer? _screenUpdateTimer;
  bool _headingToCustomer = false;
  final gmaps.LatLng _defaultLocation = const gmaps.LatLng(51.5074, -0.1278);

  // Production-ready throttle variables
  gmaps.LatLng? _lastPolylineLocation;
  DateTime _lastPolylineFetch =
      DateTime.now().subtract(const Duration(seconds: 15));
  final double _polylineDistanceThreshold = 50.0; // meters
  String? _cachedPolylineEncoded;

  // Camera behavior configuration
  final double _defaultZoom = 14.0;
  final double _followZoom = 16.0;
  final double _mapPadding = 60.0; // padding when fitting bounds
  final double _cameraTilt = 45.0; // tilt for premium look (0..90)
  bool _autoFollowDriver = true; // when true, camera follows driver smoothly

  @override
  void initState() {
    super.initState();

    _initAnimations();
    _initDriverLocation();
    _listenOrderStatus();
    _startCompass();
  }

  void _initAnimations() {
    // Driver pulse
    _driverPulseController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
    _driverPulse1 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _driverPulseController,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut)));
    _driverPulse2 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _driverPulseController,
            curve: const Interval(0.2, 0.9, curve: Curves.easeOut)));
    _driverPulse3 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _driverPulseController,
            curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));

    // Source pulse
    _sourcePulseController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
    _sourcePulse1 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _sourcePulseController,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut)));
    _sourcePulse2 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _sourcePulseController,
            curve: const Interval(0.2, 0.9, curve: Curves.easeOut)));
    _sourcePulse3 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _sourcePulseController,
            curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));

    // Destination pulse
    _destinationPulseController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
    _destinationPulse1 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _destinationPulseController,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut)));
    _destinationPulse2 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _destinationPulseController,
            curve: const Interval(0.2, 0.9, curve: Curves.easeOut)));
    _destinationPulse3 = Tween<double>(begin: 8.0, end: 24.0).animate(
        CurvedAnimation(
            parent: _destinationPulseController,
            curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));

    // Info card animation
    _infoCardController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat(reverse: true);
    _infoCardOffset = Tween<double>(begin: 0, end: -6).animate(
        CurvedAnimation(parent: _infoCardController, curve: Curves.easeInOut));
    _infoCardOpacity = Tween<double>(begin: 0.7, end: 1.0).animate(
        CurvedAnimation(parent: _infoCardController, curve: Curves.easeInOut));
    _infoCardScale = Tween<double>(begin: 0.95, end: 1.05).animate(
        CurvedAnimation(parent: _infoCardController, curve: Curves.easeInOut));
  }

  void _startCompass() {
    _compassStream = FlutterCompass.events?.listen((event) {
      if (event.heading != null) {
        setState(() => _driverHeading = event.heading!);
      }
    });
  }

  void _listenOrderStatus() {
    _orderStream = widget.orderRef.snapshots().listen((snapshot) {
      final status = snapshot.get('status');
      setState(() => _headingToCustomer = status == "Motorista a caminho");
      if (_driverLocation != null) _fetchPolyline();
    });
  }

  Future<void> _initDriverLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _driverLocation = _defaultLocation);
        _fetchPolylineAndFit();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied)
        permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => _driverLocation = _defaultLocation);
        _fetchPolylineAndFit();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best);
      _driverLocation = gmaps.LatLng(position.latitude, position.longitude);
      _lastPolylineLocation = _driverLocation;
      _lastPolylineFetch = DateTime.now();

      _startGPS();
      _fetchPolylineAndFit();
      _startScreenUpdates();
    } catch (e) {
      setState(() => _driverLocation = _defaultLocation);
      _fetchPolylineAndFit();
    }
  }

  void _startGPS() {
    _gpsStream = Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
                accuracy: LocationAccuracy.best, distanceFilter: 1))
        .listen((pos) async {
      final newDriverLoc = gmaps.LatLng(pos.latitude, pos.longitude);

      // Update driver location
      _driverLocation = newDriverLoc;

      bool shouldFetch = false;

      if (_lastPolylineLocation == null)
        shouldFetch = true;
      else {
        double distance = Geolocator.distanceBetween(
            _lastPolylineLocation!.latitude,
            _lastPolylineLocation!.longitude,
            pos.latitude,
            pos.longitude);
        if (distance >= _polylineDistanceThreshold) shouldFetch = true;
      }

      if (DateTime.now().difference(_lastPolylineFetch).inSeconds >= 15)
        shouldFetch = true;

      if (shouldFetch) {
        _lastPolylineLocation = _driverLocation;
        _lastPolylineFetch = DateTime.now();
        if (_mapController != null) {
          await _fetchPolyline();
          await _fitBoundsToRoute(animate: true);
        }
      }

      // Smooth follow: animate camera to driver if enabled
      if (_autoFollowDriver) {
        await _animateToDriver();
      }

      setState(() {});
    });
  }

  // Compute the initial camera target: prefer driver, otherwise midpoint
  gmaps.LatLng _initialCameraTarget() {
    if (_driverLocation != null) return _driverLocation!;
    final midLat = (widget.sourceLatitude + widget.customerLatitude) / 2.0;
    final midLng = (widget.sourceLongitude + widget.customerLongitude) / 2.0;
    return gmaps.LatLng(midLat, midLng);
  }

  // Fetch polyline and then fit bounds (used on init and on significant movement)
  Future<void> _fetchPolylineAndFit() async {
    await _fetchPolyline();
    await _fitBoundsToRoute(animate: true);
  }

  Future<void> _updateCamera() async {
    // Keep for compatibility: animate to driver with zoom and tilt
    await _animateToDriver();
  }

  // Smoothly animate camera to driver's position
  Future<void> _animateToDriver() async {
    if (_mapController == null || _driverLocation == null) return;
    try {
      final cam = gmaps.CameraPosition(
        target: _driverLocation!,
        zoom: _followZoom,
        bearing: _driverHeading,
        tilt: _cameraTilt,
      );
      await _mapController!
          .animateCamera(gmaps.CameraUpdate.newCameraPosition(cam));
    } catch (_) {}
  }

  // Fit camera bounds to route + driver/source/destination with padding
  Future<void> _fitBoundsToRoute({bool animate = true}) async {
    if (_mapController == null) return;

    // Build a list of LatLngs to include in bounds
    final List<gmaps.LatLng> allPoints = [];

    if (_driverLocation != null) allPoints.add(_driverLocation!);
    allPoints.add(gmaps.LatLng(widget.sourceLatitude, widget.sourceLongitude));
    allPoints
        .add(gmaps.LatLng(widget.customerLatitude, widget.customerLongitude));
    allPoints.addAll(_polylineCoordinates);

    // If no points (shouldn't happen), fallback to initial target
    if (allPoints.isEmpty) return;

    double minLat = allPoints.first.latitude;
    double maxLat = allPoints.first.latitude;
    double minLng = allPoints.first.longitude;
    double maxLng = allPoints.first.longitude;

    for (final p in allPoints) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLng) minLng = p.longitude;
      if (p.longitude > maxLng) maxLng = p.longitude;
    }

    final southwest = gmaps.LatLng(minLat, minLng);
    final northeast = gmaps.LatLng(maxLat, maxLng);

    final bounds =
        gmaps.LatLngBounds(southwest: southwest, northeast: northeast);

    try {
      // <<-- FIX: pass double padding (not int)
      final update = gmaps.CameraUpdate.newLatLngBounds(bounds, _mapPadding);
      if (animate) {
        await _mapController!.animateCamera(update);
      } else {
        await _mapController!.moveCamera(update);
      }
    } catch (_) {
      // On some devices / map states, newLatLngBounds fails if the map is not laid out.
      // Fallback: center on initial target with default zoom.
      try {
        final center = _initialCameraTarget();
        final cam = gmaps.CameraPosition(
            target: center, zoom: _defaultZoom, tilt: _cameraTilt);
        if (animate) {
          await _mapController!
              .animateCamera(gmaps.CameraUpdate.newCameraPosition(cam));
        } else {
          await _mapController!
              .moveCamera(gmaps.CameraUpdate.newCameraPosition(cam));
        }
      } catch (_) {}
    }
  }

  Future<void> _fetchPolyline() async {
    if (_driverLocation == null) return;
    final destination = _headingToCustomer
        ? gmaps.LatLng(widget.customerLatitude, widget.customerLongitude)
        : gmaps.LatLng(widget.sourceLatitude, widget.sourceLongitude);

    // Use cached polyline if driver hasn't moved far
    if (_cachedPolylineEncoded != null && _lastPolylineLocation != null) {
      double distance = Geolocator.distanceBetween(
          _lastPolylineLocation!.latitude,
          _lastPolylineLocation!.longitude,
          destination.latitude,
          destination.longitude);
      if (distance < _polylineDistanceThreshold) {
        _updatePolyline(_cachedPolylineEncoded!);
        return;
      }
    }

    try {
      final uri = Uri.parse(
        'https://us-central1-jachegou-a9846.cloudfunctions.net/directionsAPIHTTP'
        '?origin=${_driverLocation!.latitude},${_driverLocation!.longitude}'
        '&destination=${destination.latitude},${destination.longitude}'
        '&key=${widget.googleApiKey}',
      );

      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final encoded = body['encodedPolyline'];
        if (encoded != null && encoded.isNotEmpty) {
          _cachedPolylineEncoded = encoded; // Cache it
          _updatePolyline(encoded);
        }
      }
    } catch (_) {}
  }

  void _updatePolyline(String encoded) {
    PolylinePoints polylinePoints = PolylinePoints();
    final points = polylinePoints.decodePolyline(encoded);
    _polylineCoordinates =
        points.map((p) => gmaps.LatLng(p.latitude, p.longitude)).toList();

    _polylines = {
      gmaps.Polyline(
        polylineId: const gmaps.PolylineId("route"),
        points: _polylineCoordinates,
        color: const Color(0xFF2A2BED),
        width: 5,
      )
    };
    setState(() {});
  }

  void _startScreenUpdates() {
    _screenUpdateTimer?.cancel();
    _screenUpdateTimer = Timer.periodic(
        const Duration(milliseconds: 50), (_) => _updateScreenCoordinates());
  }

  void _updateScreenCoordinates() async {
    if (_mapController == null || _driverLocation == null) return;

    try {
      final driver =
          await _mapController!.getScreenCoordinate(_driverLocation!);
      final source = await _mapController!.getScreenCoordinate(
          gmaps.LatLng(widget.sourceLatitude, widget.sourceLongitude));
      final dest = await _mapController!.getScreenCoordinate(
          gmaps.LatLng(widget.customerLatitude, widget.customerLongitude));

      setState(() {
        _driverCoord = driver;
        _sourceCoord = source;
        _destinationCoord = dest;
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _driverPulseController.dispose();
    _sourcePulseController.dispose();
    _destinationPulseController.dispose();
    _infoCardController.dispose();
    _gpsStream?.cancel();
    _compassStream?.cancel();
    _orderStream?.cancel();
    _screenUpdateTimer?.cancel();
    super.dispose();
  }

  // --- Marker builders ---
  Widget _buildDriverMarker() {
    if (_driverCoord == null) return const SizedBox();
    return AnimatedBuilder(
      animation: _driverPulseController,
      builder: (_, __) {
        Widget pulse(double s, double o) => Positioned(
              left: _driverCoord!.x - s,
              top: _driverCoord!.y - s,
              child: Container(
                width: s * 2,
                height: s * 2,
                decoration: BoxDecoration(
                    color: Colors.lightBlue.withOpacity(o),
                    shape: BoxShape.circle),
              ),
            );

        return Stack(children: [
          pulse(_driverPulse1.value, 0.2),
          pulse(_driverPulse2.value * 0.95, 0.15),
          pulse(_driverPulse3.value * 0.9, 0.1),
          Positioned(
            left: _driverCoord!.x - 12,
            top: _driverCoord!.y - 12,
            child: Transform.rotate(
              angle: _driverHeading * math.pi / 180,
              child: CustomPaint(
                size: const Size(24, 24),
                painter: _TrianglePainter(color: Colors.lightBlue),
              ),
            ),
          ),
        ]);
      },
    );
  }

  Widget _buildSourceMarker() {
    if (_sourceCoord == null || _headingToCustomer) return const SizedBox();
    double outer = 20, inner = 6;
    return AnimatedBuilder(
      animation:
          Listenable.merge([_sourcePulseController, _infoCardController]),
      builder: (_, __) {
        Widget pulse(double size, double opacity) => Positioned(
              left: _sourceCoord!.x - size,
              top: _sourceCoord!.y - size,
              child: Container(
                width: size * 2,
                height: size * 2,
                decoration: BoxDecoration(
                    color: Colors.black.withOpacity(opacity),
                    shape: BoxShape.circle),
              ),
            );
        return Stack(children: [
          pulse(_sourcePulse1.value, 0.15),
          pulse(_sourcePulse2.value * 0.95, 0.12),
          pulse(_sourcePulse3.value * 0.9, 0.1),
          Positioned(
              left: _sourceCoord!.x - outer / 2,
              top: _sourceCoord!.y - outer / 2,
              child:
                  Container(width: outer, height: outer, color: Colors.black)),
          Positioned(
              left: _sourceCoord!.x - inner / 2,
              top: _sourceCoord!.y - inner / 2,
              child:
                  Container(width: inner, height: inner, color: Colors.white)),
          if (widget.showInfoCards)
            Positioned(
              left: _sourceCoord!.x - 40,
              top: _sourceCoord!.y - 80 + _infoCardOffset.value,
              child: Opacity(
                  opacity: _infoCardOpacity.value,
                  child: Transform.scale(
                      scale: _infoCardScale.value,
                      child: _InfoCard(
                          title: "Coleta",
                          subtitle: "Segue a rota para pegar a entrega"))),
            )
        ]);
      },
    );
  }

  Widget _buildDestinationMarker() {
    if (!_headingToCustomer || _destinationCoord == null)
      return const SizedBox();
    return AnimatedBuilder(
      animation:
          Listenable.merge([_destinationPulseController, _infoCardController]),
      builder: (_, __) {
        Widget pulse(double s, double o) => Positioned(
              left: _destinationCoord!.x - s,
              top: _destinationCoord!.y - s,
              child: CustomPaint(
                size: Size(s * 2, s * 2),
                painter: _TrianglePainter(color: Colors.pink.withOpacity(o)),
              ),
            );
        return Stack(children: [
          pulse(_destinationPulse1.value, 0.2),
          pulse(_destinationPulse2.value * 0.95, 0.15),
          pulse(_destinationPulse3.value * 0.9, 0.12),
          Positioned(
            left: _destinationCoord!.x - 10,
            top: _destinationCoord!.y - 10,
            child: CustomPaint(
                size: const Size(20, 20),
                painter: _TrianglePainter(color: Colors.pink)),
          ),
          if (widget.showInfoCards)
            Positioned(
              left: _destinationCoord!.x - 40,
              top: _destinationCoord!.y - 80 + _infoCardOffset.value,
              child: Opacity(
                  opacity: _infoCardOpacity.value,
                  child: Transform.scale(
                      scale: _infoCardScale.value,
                      child: _InfoCard(
                          title: "Entrega",
                          subtitle: "Segue a rota para pegar a entrega"))),
            )
        ]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          gmaps.GoogleMap(
            onMapCreated: (controller) async {
              _mapController = controller;
              // Immediately attempt to fetch polyline and fit view if we already have a location
              if (_driverLocation != null) {
                await _fetchPolyline();
                await _fitBoundsToRoute(animate: false);
                _startScreenUpdates();
              } else {
                // If driver unknown, still start screen updates after small delay so the map can layout
                Future.delayed(
                    const Duration(milliseconds: 300), _startScreenUpdates);
              }
            },
            initialCameraPosition: gmaps.CameraPosition(
              target: _initialCameraTarget(),
              zoom: _defaultZoom,
              tilt: _cameraTilt,
            ),
            polylines: _polylines,
            markers: <gmaps.Marker>{},
            padding: EdgeInsets.only(bottom: _mapPadding),
            myLocationEnabled: false,
            zoomControlsEnabled: false,
            compassEnabled: false,
          ),
          _buildDriverMarker(),
          _buildSourceMarker(),
          _buildDestinationMarker(),
        ],
      ),
    );
  }
}

// --- Painters ---
class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const _InfoCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            const SizedBox(height: 2),
            Text(subtitle,
                style: const TextStyle(fontSize: 10),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
