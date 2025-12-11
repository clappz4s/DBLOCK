import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AddOnsRecord extends FirestoreRecord {
  AddOnsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "a_name" field.
  String? _aName;
  String get aName => _aName ?? '';
  bool hasAName() => _aName != null;

  // "productRef" field.
  DocumentReference? _productRef;
  DocumentReference? get productRef => _productRef;
  bool hasProductRef() => _productRef != null;

  // "restaurantRef" field.
  DocumentReference? _restaurantRef;
  DocumentReference? get restaurantRef => _restaurantRef;
  bool hasRestaurantRef() => _restaurantRef != null;

  // "a_price" field.
  double? _aPrice;
  double get aPrice => _aPrice ?? 0.0;
  bool hasAPrice() => _aPrice != null;

  // "a_stock" field.
  int? _aStock;
  int get aStock => _aStock ?? 0;
  bool hasAStock() => _aStock != null;

  // "isAvailable" field.
  bool? _isAvailable;
  bool get isAvailable => _isAvailable ?? false;
  bool hasIsAvailable() => _isAvailable != null;

  void _initializeFields() {
    _aName = snapshotData['a_name'] as String?;
    _productRef = snapshotData['productRef'] as DocumentReference?;
    _restaurantRef = snapshotData['restaurantRef'] as DocumentReference?;
    _aPrice = castToType<double>(snapshotData['a_price']);
    _aStock = castToType<int>(snapshotData['a_stock']);
    _isAvailable = snapshotData['isAvailable'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('AddOns');

  static Stream<AddOnsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AddOnsRecord.fromSnapshot(s));

  static Future<AddOnsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AddOnsRecord.fromSnapshot(s));

  static AddOnsRecord fromSnapshot(DocumentSnapshot snapshot) => AddOnsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AddOnsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AddOnsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AddOnsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AddOnsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAddOnsRecordData({
  String? aName,
  DocumentReference? productRef,
  DocumentReference? restaurantRef,
  double? aPrice,
  int? aStock,
  bool? isAvailable,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'a_name': aName,
      'productRef': productRef,
      'restaurantRef': restaurantRef,
      'a_price': aPrice,
      'a_stock': aStock,
      'isAvailable': isAvailable,
    }.withoutNulls,
  );

  return firestoreData;
}

class AddOnsRecordDocumentEquality implements Equality<AddOnsRecord> {
  const AddOnsRecordDocumentEquality();

  @override
  bool equals(AddOnsRecord? e1, AddOnsRecord? e2) {
    return e1?.aName == e2?.aName &&
        e1?.productRef == e2?.productRef &&
        e1?.restaurantRef == e2?.restaurantRef &&
        e1?.aPrice == e2?.aPrice &&
        e1?.aStock == e2?.aStock &&
        e1?.isAvailable == e2?.isAvailable;
  }

  @override
  int hash(AddOnsRecord? e) => const ListEquality().hash([
        e?.aName,
        e?.productRef,
        e?.restaurantRef,
        e?.aPrice,
        e?.aStock,
        e?.isAvailable
      ]);

  @override
  bool isValidKey(Object? o) => o is AddOnsRecord;
}
