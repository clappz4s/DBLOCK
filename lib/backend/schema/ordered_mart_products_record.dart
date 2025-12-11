import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrderedMartProductsRecord extends FirestoreRecord {
  OrderedMartProductsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ordersRef" field.
  DocumentReference? _ordersRef;
  DocumentReference? get ordersRef => _ordersRef;
  bool hasOrdersRef() => _ordersRef != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "p_name" field.
  String? _pName;
  String get pName => _pName ?? '';
  bool hasPName() => _pName != null;

  // "p_desc" field.
  String? _pDesc;
  String get pDesc => _pDesc ?? '';
  bool hasPDesc() => _pDesc != null;

  // "qty" field.
  int? _qty;
  int get qty => _qty ?? 0;
  bool hasQty() => _qty != null;

  // "p_image" field.
  String? _pImage;
  String get pImage => _pImage ?? '';
  bool hasPImage() => _pImage != null;

  // "martProductRef" field.
  DocumentReference? _martProductRef;
  DocumentReference? get martProductRef => _martProductRef;
  bool hasMartProductRef() => _martProductRef != null;

  void _initializeFields() {
    _ordersRef = snapshotData['ordersRef'] as DocumentReference?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _pName = snapshotData['p_name'] as String?;
    _pDesc = snapshotData['p_desc'] as String?;
    _qty = castToType<int>(snapshotData['qty']);
    _pImage = snapshotData['p_image'] as String?;
    _martProductRef = snapshotData['martProductRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('orderedMartProducts');

  static Stream<OrderedMartProductsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrderedMartProductsRecord.fromSnapshot(s));

  static Future<OrderedMartProductsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => OrderedMartProductsRecord.fromSnapshot(s));

  static OrderedMartProductsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OrderedMartProductsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrderedMartProductsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrderedMartProductsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrderedMartProductsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrderedMartProductsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrderedMartProductsRecordData({
  DocumentReference? ordersRef,
  DocumentReference? userRef,
  String? pName,
  String? pDesc,
  int? qty,
  String? pImage,
  DocumentReference? martProductRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ordersRef': ordersRef,
      'userRef': userRef,
      'p_name': pName,
      'p_desc': pDesc,
      'qty': qty,
      'p_image': pImage,
      'martProductRef': martProductRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrderedMartProductsRecordDocumentEquality
    implements Equality<OrderedMartProductsRecord> {
  const OrderedMartProductsRecordDocumentEquality();

  @override
  bool equals(OrderedMartProductsRecord? e1, OrderedMartProductsRecord? e2) {
    return e1?.ordersRef == e2?.ordersRef &&
        e1?.userRef == e2?.userRef &&
        e1?.pName == e2?.pName &&
        e1?.pDesc == e2?.pDesc &&
        e1?.qty == e2?.qty &&
        e1?.pImage == e2?.pImage &&
        e1?.martProductRef == e2?.martProductRef;
  }

  @override
  int hash(OrderedMartProductsRecord? e) => const ListEquality().hash([
        e?.ordersRef,
        e?.userRef,
        e?.pName,
        e?.pDesc,
        e?.qty,
        e?.pImage,
        e?.martProductRef
      ]);

  @override
  bool isValidKey(Object? o) => o is OrderedMartProductsRecord;
}
