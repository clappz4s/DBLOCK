import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DeliveryFeesRecord extends FirestoreRecord {
  DeliveryFeesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "comissionPercentage" field.
  int? _comissionPercentage;
  int get comissionPercentage => _comissionPercentage ?? 0;
  bool hasComissionPercentage() => _comissionPercentage != null;

  void _initializeFields() {
    _comissionPercentage = castToType<int>(snapshotData['comissionPercentage']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('deliveryFees');

  static Stream<DeliveryFeesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DeliveryFeesRecord.fromSnapshot(s));

  static Future<DeliveryFeesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DeliveryFeesRecord.fromSnapshot(s));

  static DeliveryFeesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DeliveryFeesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DeliveryFeesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DeliveryFeesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DeliveryFeesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DeliveryFeesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDeliveryFeesRecordData({
  int? comissionPercentage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'comissionPercentage': comissionPercentage,
    }.withoutNulls,
  );

  return firestoreData;
}

class DeliveryFeesRecordDocumentEquality
    implements Equality<DeliveryFeesRecord> {
  const DeliveryFeesRecordDocumentEquality();

  @override
  bool equals(DeliveryFeesRecord? e1, DeliveryFeesRecord? e2) {
    return e1?.comissionPercentage == e2?.comissionPercentage;
  }

  @override
  int hash(DeliveryFeesRecord? e) =>
      const ListEquality().hash([e?.comissionPercentage]);

  @override
  bool isValidKey(Object? o) => o is DeliveryFeesRecord;
}
