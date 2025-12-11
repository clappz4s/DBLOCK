import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TrackingRecord extends FirestoreRecord {
  TrackingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "currentLocation" field.
  LatLng? _currentLocation;
  LatLng? get currentLocation => _currentLocation;
  bool hasCurrentLocation() => _currentLocation != null;

  // "destination" field.
  LatLng? _destination;
  LatLng? get destination => _destination;
  bool hasDestination() => _destination != null;

  // "customerRef" field.
  DocumentReference? _customerRef;
  DocumentReference? get customerRef => _customerRef;
  bool hasCustomerRef() => _customerRef != null;

  // "source" field.
  LatLng? _source;
  LatLng? get source => _source;
  bool hasSource() => _source != null;

  // "timeLeft" field.
  String? _timeLeft;
  String get timeLeft => _timeLeft ?? '';
  bool hasTimeLeft() => _timeLeft != null;

  // "distanceLeft" field.
  String? _distanceLeft;
  String get distanceLeft => _distanceLeft ?? '';
  bool hasDistanceLeft() => _distanceLeft != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "arrived" field.
  bool? _arrived;
  bool get arrived => _arrived ?? false;
  bool hasArrived() => _arrived != null;

  // "completed" field.
  bool? _completed;
  bool get completed => _completed ?? false;
  bool hasCompleted() => _completed != null;

  // "deliveryPin" field.
  String? _deliveryPin;
  String get deliveryPin => _deliveryPin ?? '';
  bool hasDeliveryPin() => _deliveryPin != null;

  // "orderRef" field.
  DocumentReference? _orderRef;
  DocumentReference? get orderRef => _orderRef;
  bool hasOrderRef() => _orderRef != null;

  // "lastUpdated" field.
  DateTime? _lastUpdated;
  DateTime? get lastUpdated => _lastUpdated;
  bool hasLastUpdated() => _lastUpdated != null;

  // "heading" field.
  double? _heading;
  double get heading => _heading ?? 0.0;
  bool hasHeading() => _heading != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _currentLocation = snapshotData['currentLocation'] as LatLng?;
    _destination = snapshotData['destination'] as LatLng?;
    _customerRef = snapshotData['customerRef'] as DocumentReference?;
    _source = snapshotData['source'] as LatLng?;
    _timeLeft = snapshotData['timeLeft'] as String?;
    _distanceLeft = snapshotData['distanceLeft'] as String?;
    _name = snapshotData['name'] as String?;
    _arrived = snapshotData['arrived'] as bool?;
    _completed = snapshotData['completed'] as bool?;
    _deliveryPin = snapshotData['deliveryPin'] as String?;
    _orderRef = snapshotData['orderRef'] as DocumentReference?;
    _lastUpdated = snapshotData['lastUpdated'] as DateTime?;
    _heading = castToType<double>(snapshotData['heading']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('tracking');

  static Stream<TrackingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TrackingRecord.fromSnapshot(s));

  static Future<TrackingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TrackingRecord.fromSnapshot(s));

  static TrackingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TrackingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TrackingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TrackingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TrackingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TrackingRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTrackingRecordData({
  DocumentReference? userRef,
  LatLng? currentLocation,
  LatLng? destination,
  DocumentReference? customerRef,
  LatLng? source,
  String? timeLeft,
  String? distanceLeft,
  String? name,
  bool? arrived,
  bool? completed,
  String? deliveryPin,
  DocumentReference? orderRef,
  DateTime? lastUpdated,
  double? heading,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'currentLocation': currentLocation,
      'destination': destination,
      'customerRef': customerRef,
      'source': source,
      'timeLeft': timeLeft,
      'distanceLeft': distanceLeft,
      'name': name,
      'arrived': arrived,
      'completed': completed,
      'deliveryPin': deliveryPin,
      'orderRef': orderRef,
      'lastUpdated': lastUpdated,
      'heading': heading,
    }.withoutNulls,
  );

  return firestoreData;
}

class TrackingRecordDocumentEquality implements Equality<TrackingRecord> {
  const TrackingRecordDocumentEquality();

  @override
  bool equals(TrackingRecord? e1, TrackingRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.currentLocation == e2?.currentLocation &&
        e1?.destination == e2?.destination &&
        e1?.customerRef == e2?.customerRef &&
        e1?.source == e2?.source &&
        e1?.timeLeft == e2?.timeLeft &&
        e1?.distanceLeft == e2?.distanceLeft &&
        e1?.name == e2?.name &&
        e1?.arrived == e2?.arrived &&
        e1?.completed == e2?.completed &&
        e1?.deliveryPin == e2?.deliveryPin &&
        e1?.orderRef == e2?.orderRef &&
        e1?.lastUpdated == e2?.lastUpdated &&
        e1?.heading == e2?.heading;
  }

  @override
  int hash(TrackingRecord? e) => const ListEquality().hash([
        e?.userRef,
        e?.currentLocation,
        e?.destination,
        e?.customerRef,
        e?.source,
        e?.timeLeft,
        e?.distanceLeft,
        e?.name,
        e?.arrived,
        e?.completed,
        e?.deliveryPin,
        e?.orderRef,
        e?.lastUpdated,
        e?.heading
      ]);

  @override
  bool isValidKey(Object? o) => o is TrackingRecord;
}
