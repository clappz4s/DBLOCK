import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MartCategoryRecord extends FirestoreRecord {
  MartCategoryRecord._(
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

  // "mart" field.
  List<DocumentReference>? _mart;
  List<DocumentReference> get mart => _mart ?? const [];
  bool hasMart() => _mart != null;

  void _initializeFields() {
    _cName = snapshotData['c_name'] as String?;
    _cImage = snapshotData['c_image'] as String?;
    _mart = getDataList(snapshotData['mart']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('martCategory');

  static Stream<MartCategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MartCategoryRecord.fromSnapshot(s));

  static Future<MartCategoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MartCategoryRecord.fromSnapshot(s));

  static MartCategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MartCategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MartCategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MartCategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MartCategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MartCategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMartCategoryRecordData({
  String? cName,
  String? cImage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'c_name': cName,
      'c_image': cImage,
    }.withoutNulls,
  );

  return firestoreData;
}

class MartCategoryRecordDocumentEquality
    implements Equality<MartCategoryRecord> {
  const MartCategoryRecordDocumentEquality();

  @override
  bool equals(MartCategoryRecord? e1, MartCategoryRecord? e2) {
    const listEquality = ListEquality();
    return e1?.cName == e2?.cName &&
        e1?.cImage == e2?.cImage &&
        listEquality.equals(e1?.mart, e2?.mart);
  }

  @override
  int hash(MartCategoryRecord? e) =>
      const ListEquality().hash([e?.cName, e?.cImage, e?.mart]);

  @override
  bool isValidKey(Object? o) => o is MartCategoryRecord;
}
