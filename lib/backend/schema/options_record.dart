import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OptionsRecord extends FirestoreRecord {
  OptionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "o_name" field.
  String? _oName;
  String get oName => _oName ?? '';
  bool hasOName() => _oName != null;

  // "restaurantRef" field.
  DocumentReference? _restaurantRef;
  DocumentReference? get restaurantRef => _restaurantRef;
  bool hasRestaurantRef() => _restaurantRef != null;

  // "productRef" field.
  DocumentReference? _productRef;
  DocumentReference? get productRef => _productRef;
  bool hasProductRef() => _productRef != null;

  // "o_price" field.
  double? _oPrice;
  double get oPrice => _oPrice ?? 0.0;
  bool hasOPrice() => _oPrice != null;

  // "o_stock" field.
  int? _oStock;
  int get oStock => _oStock ?? 0;
  bool hasOStock() => _oStock != null;

  // "isAvailable" field.
  bool? _isAvailable;
  bool get isAvailable => _isAvailable ?? false;
  bool hasIsAvailable() => _isAvailable != null;

  void _initializeFields() {
    _oName = snapshotData['o_name'] as String?;
    _restaurantRef = snapshotData['restaurantRef'] as DocumentReference?;
    _productRef = snapshotData['productRef'] as DocumentReference?;
    _oPrice = castToType<double>(snapshotData['o_price']);
    _oStock = castToType<int>(snapshotData['o_stock']);
    _isAvailable = snapshotData['isAvailable'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Options');

  static Stream<OptionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OptionsRecord.fromSnapshot(s));

  static Future<OptionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OptionsRecord.fromSnapshot(s));

  static OptionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OptionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OptionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OptionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OptionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OptionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOptionsRecordData({
  String? oName,
  DocumentReference? restaurantRef,
  DocumentReference? productRef,
  double? oPrice,
  int? oStock,
  bool? isAvailable,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'o_name': oName,
      'restaurantRef': restaurantRef,
      'productRef': productRef,
      'o_price': oPrice,
      'o_stock': oStock,
      'isAvailable': isAvailable,
    }.withoutNulls,
  );

  return firestoreData;
}

class OptionsRecordDocumentEquality implements Equality<OptionsRecord> {
  const OptionsRecordDocumentEquality();

  @override
  bool equals(OptionsRecord? e1, OptionsRecord? e2) {
    return e1?.oName == e2?.oName &&
        e1?.restaurantRef == e2?.restaurantRef &&
        e1?.productRef == e2?.productRef &&
        e1?.oPrice == e2?.oPrice &&
        e1?.oStock == e2?.oStock &&
        e1?.isAvailable == e2?.isAvailable;
  }

  @override
  int hash(OptionsRecord? e) => const ListEquality().hash([
        e?.oName,
        e?.restaurantRef,
        e?.productRef,
        e?.oPrice,
        e?.oStock,
        e?.isAvailable
      ]);

  @override
  bool isValidKey(Object? o) => o is OptionsRecord;
}
