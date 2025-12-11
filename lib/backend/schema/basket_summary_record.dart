import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BasketSummaryRecord extends FirestoreRecord {
  BasketSummaryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "restaurantRef" field.
  DocumentReference? _restaurantRef;
  DocumentReference? get restaurantRef => _restaurantRef;
  bool hasRestaurantRef() => _restaurantRef != null;

  // "total_items" field.
  int? _totalItems;
  int get totalItems => _totalItems ?? 0;
  bool hasTotalItems() => _totalItems != null;

  // "martRef" field.
  DocumentReference? _martRef;
  DocumentReference? get martRef => _martRef;
  bool hasMartRef() => _martRef != null;

  // "martTotal_items" field.
  int? _martTotalItems;
  int get martTotalItems => _martTotalItems ?? 0;
  bool hasMartTotalItems() => _martTotalItems != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _restaurantRef = snapshotData['restaurantRef'] as DocumentReference?;
    _totalItems = castToType<int>(snapshotData['total_items']);
    _martRef = snapshotData['martRef'] as DocumentReference?;
    _martTotalItems = castToType<int>(snapshotData['martTotal_items']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('BasketSummary');

  static Stream<BasketSummaryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BasketSummaryRecord.fromSnapshot(s));

  static Future<BasketSummaryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BasketSummaryRecord.fromSnapshot(s));

  static BasketSummaryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BasketSummaryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BasketSummaryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BasketSummaryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BasketSummaryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BasketSummaryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBasketSummaryRecordData({
  DocumentReference? userRef,
  DocumentReference? restaurantRef,
  int? totalItems,
  DocumentReference? martRef,
  int? martTotalItems,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'restaurantRef': restaurantRef,
      'total_items': totalItems,
      'martRef': martRef,
      'martTotal_items': martTotalItems,
    }.withoutNulls,
  );

  return firestoreData;
}

class BasketSummaryRecordDocumentEquality
    implements Equality<BasketSummaryRecord> {
  const BasketSummaryRecordDocumentEquality();

  @override
  bool equals(BasketSummaryRecord? e1, BasketSummaryRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.restaurantRef == e2?.restaurantRef &&
        e1?.totalItems == e2?.totalItems &&
        e1?.martRef == e2?.martRef &&
        e1?.martTotalItems == e2?.martTotalItems;
  }

  @override
  int hash(BasketSummaryRecord? e) => const ListEquality().hash([
        e?.userRef,
        e?.restaurantRef,
        e?.totalItems,
        e?.martRef,
        e?.martTotalItems
      ]);

  @override
  bool isValidKey(Object? o) => o is BasketSummaryRecord;
}
