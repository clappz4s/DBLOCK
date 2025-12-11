import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IconsRecord extends FirestoreRecord {
  IconsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "mostOrdered" field.
  String? _mostOrdered;
  String get mostOrdered => _mostOrdered ?? '';
  bool hasMostOrdered() => _mostOrdered != null;

  // "ordersIcon" field.
  String? _ordersIcon;
  String get ordersIcon => _ordersIcon ?? '';
  bool hasOrdersIcon() => _ordersIcon != null;

  void _initializeFields() {
    _mostOrdered = snapshotData['mostOrdered'] as String?;
    _ordersIcon = snapshotData['ordersIcon'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('icons');

  static Stream<IconsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IconsRecord.fromSnapshot(s));

  static Future<IconsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IconsRecord.fromSnapshot(s));

  static IconsRecord fromSnapshot(DocumentSnapshot snapshot) => IconsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IconsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IconsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IconsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IconsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIconsRecordData({
  String? mostOrdered,
  String? ordersIcon,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'mostOrdered': mostOrdered,
      'ordersIcon': ordersIcon,
    }.withoutNulls,
  );

  return firestoreData;
}

class IconsRecordDocumentEquality implements Equality<IconsRecord> {
  const IconsRecordDocumentEquality();

  @override
  bool equals(IconsRecord? e1, IconsRecord? e2) {
    return e1?.mostOrdered == e2?.mostOrdered &&
        e1?.ordersIcon == e2?.ordersIcon;
  }

  @override
  int hash(IconsRecord? e) =>
      const ListEquality().hash([e?.mostOrdered, e?.ordersIcon]);

  @override
  bool isValidKey(Object? o) => o is IconsRecord;
}
