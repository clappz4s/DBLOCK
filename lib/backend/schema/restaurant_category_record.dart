import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RestaurantCategoryRecord extends FirestoreRecord {
  RestaurantCategoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "c_name" field.
  String? _cName;
  String get cName => _cName ?? '';
  bool hasCName() => _cName != null;

  // "c_image" field.
  String? _cImage;
  String get cImage => _cImage ?? '';
  bool hasCImage() => _cImage != null;

  // "r_ref" field.
  DocumentReference? _rRef;
  DocumentReference? get rRef => _rRef;
  bool hasRRef() => _rRef != null;

  void _initializeFields() {
    _cName = snapshotData['c_name'] as String?;
    _cImage = snapshotData['c_image'] as String?;
    _rRef = snapshotData['r_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('restaurantCategory');

  static Stream<RestaurantCategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RestaurantCategoryRecord.fromSnapshot(s));

  static Future<RestaurantCategoryRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => RestaurantCategoryRecord.fromSnapshot(s));

  static RestaurantCategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RestaurantCategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RestaurantCategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RestaurantCategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RestaurantCategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RestaurantCategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRestaurantCategoryRecordData({
  String? cName,
  String? cImage,
  DocumentReference? rRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'c_name': cName,
      'c_image': cImage,
      'r_ref': rRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class RestaurantCategoryRecordDocumentEquality
    implements Equality<RestaurantCategoryRecord> {
  const RestaurantCategoryRecordDocumentEquality();

  @override
  bool equals(RestaurantCategoryRecord? e1, RestaurantCategoryRecord? e2) {
    return e1?.cName == e2?.cName &&
        e1?.cImage == e2?.cImage &&
        e1?.rRef == e2?.rRef;
  }

  @override
  int hash(RestaurantCategoryRecord? e) =>
      const ListEquality().hash([e?.cName, e?.cImage, e?.rRef]);

  @override
  bool isValidKey(Object? o) => o is RestaurantCategoryRecord;
}
