// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

// Custom imports
import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

/// -------------------- UTILITIES --------------------
double _rad(double deg) => deg * pi / 180;
double _distance(double lat1, double lon1, double lat2, double lon2) {
  const R = 6371000.0;
  final dLat = _rad(lat2 - lat1);
  final dLon = _rad(lon2 - lon1);
  final a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_rad(lat1)) * cos(_rad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
  return R * 2 * atan2(sqrt(a), sqrt(1 - a));
}

/// -------------------- OFFLINE QUEUE --------------------
late Box<Map<String, dynamic>> _queueBox;
bool _isProcessingQueue = false;
bool _isQueueInitialized = false;
final Completer<void> _queueInitCompleter = Completer<void>();

class _QueuedUpdate {
  final String trackingPath;
  final double lat;
  final double lon;
  final double heading;

  _QueuedUpdate(this.trackingPath, this.lat, this.lon, this.heading);

  Map<String, dynamic> toMap() => {
        'trackingPath': trackingPath,
        'lat': lat,
        'lon': lon,
        'heading': heading,
      };

  static _QueuedUpdate fromMap(Map<String, dynamic> data) {
    return _QueuedUpdate(
      data['trackingPath'] as String,
      (data['lat'] as num).toDouble(),
      (data['lon'] as num).toDouble(),
      (data['heading'] as num).toDouble(),
    );
  }
}

Future<void> _initQueue() async {
  if (_isQueueInitialized) return _queueInitCompleter.future;
  if (kIsWeb) {
    _isQueueInitialized = true;
    _queueInitCompleter.complete();
    return _queueInitCompleter.future;
  }

  final dir = await getApplicationDocumentsDirectory();
  Hive.init(dir.path);
  _queueBox = await Hive.openBox<Map<String, dynamic>>('trackingQueue');
  _isQueueInitialized = true;
  _queueInitCompleter.complete();
  _processQueue();
  return _queueInitCompleter.future;
}

Future<void> _enqueueUpdate(DocumentReference trackingRef, double lat,
    double lon, double heading) async {
  await _initQueue();
  if (kIsWeb) {
    await _updateTrackingWithRetry(trackingRef, lat, lon, heading);
    return;
  }
  final update = _QueuedUpdate(trackingRef.path, lat, lon, heading);
  await _queueBox.add(update.toMap());
  _processQueue();
}

Future<void> _processQueue() async {
  if (kIsWeb) return;
  if (_isProcessingQueue) return;
  _isProcessingQueue = true;

  while (_queueBox.isNotEmpty) {
    final key = _queueBox.keyAt(0);
    final data = _queueBox.get(key)!;
    final update = _QueuedUpdate.fromMap(Map<String, dynamic>.from(data));
    try {
      final ref = FirebaseFirestore.instance.doc(update.trackingPath);
      await _updateTrackingWithRetry(
          ref, update.lat, update.lon, update.heading);
      await _queueBox.delete(key);
    } catch (e) {
      // transient error -> wait then retry
      await Future.delayed(const Duration(seconds: 2));
    }
  }

  _isProcessingQueue = false;
}

/// -------------------- CUSTOM ACTION ENTRY --------------------
/// Call this from FlutterFlow with trackingRef and stationaryThreshold (meters)
Future<void> advancedTrackingService(
    DocumentReference trackingRef, double stationaryThreshold) async {
  await _initQueue();

  if (kIsWeb) {
    _startWebTracking(trackingRef, stationaryThreshold);
    return;
  }

  // Platform-specific handling (avoid dart:io import to stay web-safe)
  if (defaultTargetPlatform == TargetPlatform.android) {
    // Android: keep using flutter_foreground_task
    FlutterForegroundTask.initCommunicationPort();
    _initForegroundTask(trackingRef, stationaryThreshold);
  } else if (defaultTargetPlatform == TargetPlatform.iOS) {
    // iOS: start a Geolocator stream with Apple settings (allow background updates)
    _startIosTracking(trackingRef, stationaryThreshold);
  } else {
    // Fallback: start stream similarly to web
    _startWebTracking(trackingRef, stationaryThreshold);
  }
}

/// -------------------- WEB / GENERIC TRACKING --------------------
Future<void> _startWebTracking(
    DocumentReference trackingRef, double stationaryThreshold) async {
  final permission = await Geolocator.requestPermission();
  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) return;

  GeoPoint? lastPos;
  DateTime lastWrite = DateTime.now().subtract(const Duration(seconds: 5));

  Geolocator.getPositionStream(
    locationSettings: LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: max(stationaryThreshold.toInt(), 5),
    ),
  ).listen((pos) async {
    final lat = pos.latitude;
    final lon = pos.longitude;
    final heading = pos.heading.isNaN ? 0.0 : pos.heading;
    final now = DateTime.now();

    if (lastPos != null) {
      final distanceMoved =
          _distance(lat, lon, lastPos!.latitude, lastPos!.longitude);
      if (distanceMoved < stationaryThreshold &&
          now.difference(lastWrite) < const Duration(seconds: 30)) return;
    }

    lastPos = GeoPoint(lat, lon);
    lastWrite = now;

    await _enqueueUpdate(trackingRef, lat, lon, heading);
  });
}

/// -------------------- iOS-SPECIFIC TRACKING --------------------
/// Uses Geolocator.getPositionStream with AppleSettings to request background updates.
/// IMPORTANT: iOS will stop updates if user revokes "Always" or kills the app.
StreamSubscription<Position>? _iosPositionSub;
Future<void> _startIosTracking(
    DocumentReference trackingRef, double stationaryThreshold) async {
  // Request permission: we want 'Always' for background tracking.
  final permission = await Geolocator.requestPermission();
  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) {
    return;
  }

  // For iOS we ask for "WhenInUse" then "Always" if possible (some OS versions prompt differently).
  if (permission == LocationPermission.whileInUse) {
    // Try to request "always" (note: behaviour depends on iOS version)
    await Geolocator.requestPermission();
  }

  // Unsubscribe any previous subscription
  await _iosPositionSub?.cancel();

  GeoPoint? lastPos;
  DateTime lastWrite = DateTime.now().subtract(const Duration(seconds: 5));
  double? lastHeading;

  // Use AppleSettings when available to set allowBackgroundLocationUpdates.
  // If your geolocator version doesn't have AppleSettings, replace with LocationSettings but ensure allowBackgroundLocationUpdates
  try {
    _iosPositionSub = Geolocator.getPositionStream(
      locationSettings: AppleSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: max(stationaryThreshold.toInt(), 5),
        activityType: ActivityType.otherNavigation,
        pauseLocationUpdatesAutomatically: false,
        showBackgroundLocationIndicator: true,
        // IMPORTANT: This must be true for background updates to continue when app in background
        allowBackgroundLocationUpdates: true,
      ),
    ).listen((pos) async {
      final lat = pos.latitude;
      final lon = pos.longitude;
      final heading = pos.heading.isNaN ? 0.0 : pos.heading;
      final now = DateTime.now();

      if (lastPos != null) {
        final distanceMoved =
            _distance(lat, lon, lastPos!.latitude, lastPos!.longitude);
        if (distanceMoved < stationaryThreshold &&
            (heading - (lastHeading ?? heading)).abs() < 5 &&
            now.difference(lastWrite) < const Duration(seconds: 30)) {
          return;
        }
      }

      lastPos = GeoPoint(lat, lon);
      lastHeading = heading;
      lastWrite = now;

      // Use queue so we persist updates and retry on network errors
      await _enqueueUpdate(trackingRef, lat, lon, heading);
    }, onError: (e) {
      // swallow but you can log or write to local DB if needed
    });
  } catch (e) {
    // Fallback if AppleSettings not available in this geolocator version
    _iosPositionSub = Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: max(stationaryThreshold.toInt(), 5),
      ),
    ).listen((pos) async {
      final lat = pos.latitude;
      final lon = pos.longitude;
      final heading = pos.heading.isNaN ? 0.0 : pos.heading;
      final now = DateTime.now();

      if (lastPos != null) {
        final distanceMoved =
            _distance(lat, lon, lastPos!.latitude, lastPos!.longitude);
        if (distanceMoved < stationaryThreshold &&
            now.difference(lastWrite) < const Duration(seconds: 30)) return;
      }

      lastPos = GeoPoint(lat, lon);
      lastWrite = now;
      await _enqueueUpdate(trackingRef, lat, lon, heading);
    });
  }
}

/// -------------------- MOBILE FOREGROUND TASK (ANDROID) --------------------
void _initForegroundTask(
    DocumentReference trackingRef, double stationaryThreshold) {
  FlutterForegroundTask.init(
    androidNotificationOptions: AndroidNotificationOptions(
      channelId: 'tracking_channel',
      channelName: 'Tracking Service',
      channelDescription: 'Updates delivery location',
      channelImportance: NotificationChannelImportance.DEFAULT,
    ),
    iosNotificationOptions: const IOSNotificationOptions(
      showNotification: true,
      playSound: true,
    ),
    foregroundTaskOptions: ForegroundTaskOptions(
      eventAction: ForegroundTaskEventAction.repeat(5000),
      autoRunOnBoot: true,
      autoRunOnMyPackageReplaced: true,
      allowWakeLock: true,
      allowWifiLock: true,
    ),
  );

  FlutterForegroundTask.startService(
    notificationTitle: 'Tracking Active',
    notificationText: 'Updating delivery location',
    callback: () =>
        LocationUpdateTaskHandler(trackingRef.path, stationaryThreshold),
  );
}

/// -------------------- TASK HANDLER (ANDROID) --------------------
class LocationUpdateTaskHandler extends TaskHandler {
  final String trackingPath;
  final double stationaryThreshold;

  GeoPoint? lastPos;
  double? lastHeading;
  DateTime lastWrite = DateTime.now().subtract(const Duration(seconds: 30));

  LocationUpdateTaskHandler(this.trackingPath, this.stationaryThreshold);

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) {
    _updateLocation();
  }

  Future<void> _updateLocation() async {
    try {
      final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      final lat = pos.latitude;
      final lon = pos.longitude;
      final heading = pos.heading.isNaN ? 0.0 : pos.heading;
      final now = DateTime.now();

      final movedDistance = lastPos == null
          ? double.infinity
          : _distance(lat, lon, lastPos!.latitude, lastPos!.longitude);

      final headingChanged =
          lastHeading == null ? true : ((heading - lastHeading!).abs() >= 5);

      final shouldUpdate = lastPos == null ||
          movedDistance >= 1 ||
          headingChanged ||
          now.difference(lastWrite) >= const Duration(seconds: 30);

      if (!shouldUpdate) return;

      lastPos = GeoPoint(lat, lon);
      lastHeading = heading;
      lastWrite = now;

      await _initQueue();
      await _queueBox
          .add(_QueuedUpdate(trackingPath, lat, lon, heading).toMap());
      _processQueue();
    } catch (_) {}
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {}

  @override
  void onNotificationButtonPressed(String id) {}

  @override
  void onNotificationPressed() {}
}

/// -------------------- FIRESTORE UPDATE --------------------
Future<void> _updateTrackingWithRetry(DocumentReference trackingRef, double lat,
    double lon, double heading) async {
  const maxRetries = 5;
  int attempt = 0;
  int delayMillis = 500;

  while (attempt < maxRetries) {
    try {
      await _updateTracking(trackingRef, lat, lon, heading);
      return;
    } catch (_) {
      attempt++;
      await Future.delayed(Duration(milliseconds: delayMillis));
      delayMillis *= 2;
    }
  }
}

Future<void> _updateTracking(DocumentReference trackingRef, double lat,
    double lon, double heading) async {
  final snap = await trackingRef.get();
  final data = snap.data() as Map<String, dynamic>?;

  if (data == null || data['completed'] == true) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      // stop Android service if tracking completed
      FlutterForegroundTask.stopService();
    }
    return;
  }

  final GeoPoint? current = data['currentLocation'] as GeoPoint?;
  final double? oldHeading = (data['heading'] as num?)?.toDouble();
  final DateTime? lastUpdated = (data['lastUpdated'] as Timestamp?)?.toDate();
  final now = DateTime.now();

  final shouldUpdate = current == null ||
      lastUpdated == null ||
      _distance(lat, lon, current.latitude, current.longitude) >= 1 ||
      oldHeading == null ||
      (heading - oldHeading).abs() >= 5 ||
      (now.difference(lastUpdated) >= const Duration(seconds: 30));

  if (!shouldUpdate) return;

  final batch = FirebaseFirestore.instance.batch();
  batch.update(trackingRef, {
    'currentLocation': GeoPoint(lat, lon),
    'heading': heading,
    'lastUpdated': now,
  });

  if (data['source'] is GeoPoint) {
    final src = data['source'] as GeoPoint;
    if (_distance(lat, lon, src.latitude, src.longitude) <= 50) {
      try {
        FFAppState().update(() {
          FFAppState().pickupPopupVisible = true;
          FFAppState().hasShownPickupPopup = true;
        });
      } catch (_) {}
    }
  }

  if (data['destination'] is GeoPoint) {
    final dest = data['destination'] as GeoPoint;
    if (_distance(lat, lon, dest.latitude, dest.longitude) <= 50) {
      batch.update(trackingRef, {'arrived': true});
    }
  }

  await batch.commit();
}
