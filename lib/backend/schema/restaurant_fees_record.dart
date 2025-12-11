import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RestaurantFeesRecord extends FirestoreRecord {
  RestaurantFeesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "smallOrderThreshold" field.
  double? _smallOrderThreshold;
  double get smallOrderThreshold => _smallOrderThreshold ?? 0.0;
  bool hasSmallOrderThreshold() => _smallOrderThreshold != null;

  // "smallOrderFee" field.
  double? _smallOrderFee;
  double get smallOrderFee => _smallOrderFee ?? 0.0;
  bool hasSmallOrderFee() => _smallOrderFee != null;

  // "serviceFeePercent" field.
  int? _serviceFeePercent;
  int get serviceFeePercent => _serviceFeePercent ?? 0;
  bool hasServiceFeePercent() => _serviceFeePercent != null;

  // "serviceFeeMin" field.
  double? _serviceFeeMin;
  double get serviceFeeMin => _serviceFeeMin ?? 0.0;
  bool hasServiceFeeMin() => _serviceFeeMin != null;

  // "serviceFeeMax" field.
  double? _serviceFeeMax;
  double get serviceFeeMax => _serviceFeeMax ?? 0.0;
  bool hasServiceFeeMax() => _serviceFeeMax != null;

  void _initializeFields() {
    _smallOrderThreshold =
        castToType<double>(snapshotData['smallOrderThreshold']);
    _smallOrderFee = castToType<double>(snapshotData['smallOrderFee']);
    _serviceFeePercent = castToType<int>(snapshotData['serviceFeePercent']);
    _serviceFeeMin = castToType<double>(snapshotData['serviceFeeMin']);
    _serviceFeeMax = castToType<double>(snapshotData['serviceFeeMax']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('restaurantFees');

  static Stream<RestaurantFeesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RestaurantFeesRecord.fromSnapshot(s));

  static Future<RestaurantFeesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RestaurantFeesRecord.fromSnapshot(s));

  static RestaurantFeesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RestaurantFeesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RestaurantFeesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RestaurantFeesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RestaurantFeesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RestaurantFeesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRestaurantFeesRecordData({
  double? smallOrderThreshold,
  double? smallOrderFee,
  int? serviceFeePercent,
  double? serviceFeeMin,
  double? serviceFeeMax,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'smallOrderThreshold': smallOrderThreshold,
      'smallOrderFee': smallOrderFee,
      'serviceFeePercent': serviceFeePercent,
      'serviceFeeMin': serviceFeeMin,
      'serviceFeeMax': serviceFeeMax,
    }.withoutNulls,
  );

  return firestoreData;
}

class RestaurantFeesRecordDocumentEquality
    implements Equality<RestaurantFeesRecord> {
  const RestaurantFeesRecordDocumentEquality();

  @override
  bool equals(RestaurantFeesRecord? e1, RestaurantFeesRecord? e2) {
    return e1?.smallOrderThreshold == e2?.smallOrderThreshold &&
        e1?.smallOrderFee == e2?.smallOrderFee &&
        e1?.serviceFeePercent == e2?.serviceFeePercent &&
        e1?.serviceFeeMin == e2?.serviceFeeMin &&
        e1?.serviceFeeMax == e2?.serviceFeeMax;
  }

  @override
  int hash(RestaurantFeesRecord? e) => const ListEquality().hash([
        e?.smallOrderThreshold,
        e?.smallOrderFee,
        e?.serviceFeePercent,
        e?.serviceFeeMin,
        e?.serviceFeeMax
      ]);

  @override
  bool isValidKey(Object? o) => o is RestaurantFeesRecord;
}
