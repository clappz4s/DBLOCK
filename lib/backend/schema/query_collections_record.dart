import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class QueryCollectionsRecord extends FirestoreRecord {
  QueryCollectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "restaurantCollection" field.
  DocumentReference? _restaurantCollection;
  DocumentReference? get restaurantCollection => _restaurantCollection;
  bool hasRestaurantCollection() => _restaurantCollection != null;

  // "martCollection" field.
  DocumentReference? _martCollection;
  DocumentReference? get martCollection => _martCollection;
  bool hasMartCollection() => _martCollection != null;

  // "martProduct" field.
  DocumentReference? _martProduct;
  DocumentReference? get martProduct => _martProduct;
  bool hasMartProduct() => _martProduct != null;

  // "productsCollection" field.
  DocumentReference? _productsCollection;
  DocumentReference? get productsCollection => _productsCollection;
  bool hasProductsCollection() => _productsCollection != null;

  void _initializeFields() {
    _restaurantCollection =
        snapshotData['restaurantCollection'] as DocumentReference?;
    _martCollection = snapshotData['martCollection'] as DocumentReference?;
    _martProduct = snapshotData['martProduct'] as DocumentReference?;
    _productsCollection =
        snapshotData['productsCollection'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('queryCollections');

  static Stream<QueryCollectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => QueryCollectionsRecord.fromSnapshot(s));

  static Future<QueryCollectionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => QueryCollectionsRecord.fromSnapshot(s));

  static QueryCollectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      QueryCollectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static QueryCollectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      QueryCollectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'QueryCollectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is QueryCollectionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createQueryCollectionsRecordData({
  DocumentReference? restaurantCollection,
  DocumentReference? martCollection,
  DocumentReference? martProduct,
  DocumentReference? productsCollection,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'restaurantCollection': restaurantCollection,
      'martCollection': martCollection,
      'martProduct': martProduct,
      'productsCollection': productsCollection,
    }.withoutNulls,
  );

  return firestoreData;
}

class QueryCollectionsRecordDocumentEquality
    implements Equality<QueryCollectionsRecord> {
  const QueryCollectionsRecordDocumentEquality();

  @override
  bool equals(QueryCollectionsRecord? e1, QueryCollectionsRecord? e2) {
    return e1?.restaurantCollection == e2?.restaurantCollection &&
        e1?.martCollection == e2?.martCollection &&
        e1?.martProduct == e2?.martProduct &&
        e1?.productsCollection == e2?.productsCollection;
  }

  @override
  int hash(QueryCollectionsRecord? e) => const ListEquality().hash([
        e?.restaurantCollection,
        e?.martCollection,
        e?.martProduct,
        e?.productsCollection
      ]);

  @override
  bool isValidKey(Object? o) => o is QueryCollectionsRecord;
}
