import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DriverTipsRecord extends FirestoreRecord {
  DriverTipsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "defaultTipPercentages" field.
  List<int>? _defaultTipPercentages;
  List<int> get defaultTipPercentages => _defaultTipPercentages ?? const [];
  bool hasDefaultTipPercentages() => _defaultTipPercentages != null;

  void _initializeFields() {
    _defaultTipPercentages = getDataList(snapshotData['defaultTipPercentages']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('driverTips');

  static Stream<DriverTipsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DriverTipsRecord.fromSnapshot(s));

  static Future<DriverTipsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DriverTipsRecord.fromSnapshot(s));

  static DriverTipsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DriverTipsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DriverTipsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DriverTipsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DriverTipsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DriverTipsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDriverTipsRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class DriverTipsRecordDocumentEquality implements Equality<DriverTipsRecord> {
  const DriverTipsRecordDocumentEquality();

  @override
  bool equals(DriverTipsRecord? e1, DriverTipsRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(
        e1?.defaultTipPercentages, e2?.defaultTipPercentages);
  }

  @override
  int hash(DriverTipsRecord? e) =>
      const ListEquality().hash([e?.defaultTipPercentages]);

  @override
  bool isValidKey(Object? o) => o is DriverTipsRecord;
}
