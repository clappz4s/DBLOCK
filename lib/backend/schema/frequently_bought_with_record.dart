import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FrequentlyBoughtWithRecord extends FirestoreRecord {
  FrequentlyBoughtWithRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "f_name" field.
  String? _fName;
  String get fName => _fName ?? '';
  bool hasFName() => _fName != null;

  // "productRef" field.
  DocumentReference? _productRef;
  DocumentReference? get productRef => _productRef;
  bool hasProductRef() => _productRef != null;

  // "restaurantRef" field.
  DocumentReference? _restaurantRef;
  DocumentReference? get restaurantRef => _restaurantRef;
  bool hasRestaurantRef() => _restaurantRef != null;

  // "f_price" field.
  double? _fPrice;
  double get fPrice => _fPrice ?? 0.0;
  bool hasFPrice() => _fPrice != null;

  // "f_stock" field.
  int? _fStock;
  int get fStock => _fStock ?? 0;
  bool hasFStock() => _fStock != null;

  // "isAvailable" field.
  bool? _isAvailable;
  bool get isAvailable => _isAvailable ?? false;
  bool hasIsAvailable() => _isAvailable != null;

  void _initializeFields() {
    _fName = snapshotData['f_name'] as String?;
    _productRef = snapshotData['productRef'] as DocumentReference?;
    _restaurantRef = snapshotData['restaurantRef'] as DocumentReference?;
    _fPrice = castToType<double>(snapshotData['f_price']);
    _fStock = castToType<int>(snapshotData['f_stock']);
    _isAvailable = snapshotData['isAvailable'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('frequentlyBoughtWith');

  static Stream<FrequentlyBoughtWithRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => FrequentlyBoughtWithRecord.fromSnapshot(s));

  static Future<FrequentlyBoughtWithRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => FrequentlyBoughtWithRecord.fromSnapshot(s));

  static FrequentlyBoughtWithRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FrequentlyBoughtWithRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FrequentlyBoughtWithRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FrequentlyBoughtWithRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FrequentlyBoughtWithRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FrequentlyBoughtWithRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFrequentlyBoughtWithRecordData({
  String? fName,
  DocumentReference? productRef,
  DocumentReference? restaurantRef,
  double? fPrice,
  int? fStock,
  bool? isAvailable,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'f_name': fName,
      'productRef': productRef,
      'restaurantRef': restaurantRef,
      'f_price': fPrice,
      'f_stock': fStock,
      'isAvailable': isAvailable,
    }.withoutNulls,
  );

  return firestoreData;
}

class FrequentlyBoughtWithRecordDocumentEquality
    implements Equality<FrequentlyBoughtWithRecord> {
  const FrequentlyBoughtWithRecordDocumentEquality();

  @override
  bool equals(FrequentlyBoughtWithRecord? e1, FrequentlyBoughtWithRecord? e2) {
    return e1?.fName == e2?.fName &&
        e1?.productRef == e2?.productRef &&
        e1?.restaurantRef == e2?.restaurantRef &&
        e1?.fPrice == e2?.fPrice &&
        e1?.fStock == e2?.fStock &&
        e1?.isAvailable == e2?.isAvailable;
  }

  @override
  int hash(FrequentlyBoughtWithRecord? e) => const ListEquality().hash([
        e?.fName,
        e?.productRef,
        e?.restaurantRef,
        e?.fPrice,
        e?.fStock,
        e?.isAvailable
      ]);

  @override
  bool isValidKey(Object? o) => o is FrequentlyBoughtWithRecord;
}
