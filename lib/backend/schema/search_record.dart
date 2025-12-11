import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SearchRecord extends FirestoreRecord {
  SearchRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "searchTerm" field.
  String? _searchTerm;
  String get searchTerm => _searchTerm ?? '';
  bool hasSearchTerm() => _searchTerm != null;

  // "searchRef" field.
  DocumentReference? _searchRef;
  DocumentReference? get searchRef => _searchRef;
  bool hasSearchRef() => _searchRef != null;

  void _initializeFields() {
    _searchTerm = snapshotData['searchTerm'] as String?;
    _searchRef = snapshotData['searchRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('search');

  static Stream<SearchRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SearchRecord.fromSnapshot(s));

  static Future<SearchRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SearchRecord.fromSnapshot(s));

  static SearchRecord fromSnapshot(DocumentSnapshot snapshot) => SearchRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SearchRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SearchRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SearchRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SearchRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSearchRecordData({
  String? searchTerm,
  DocumentReference? searchRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'searchTerm': searchTerm,
      'searchRef': searchRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class SearchRecordDocumentEquality implements Equality<SearchRecord> {
  const SearchRecordDocumentEquality();

  @override
  bool equals(SearchRecord? e1, SearchRecord? e2) {
    return e1?.searchTerm == e2?.searchTerm && e1?.searchRef == e2?.searchRef;
  }

  @override
  int hash(SearchRecord? e) =>
      const ListEquality().hash([e?.searchTerm, e?.searchRef]);

  @override
  bool isValidKey(Object? o) => o is SearchRecord;
}
