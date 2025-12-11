import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrderedResProductsRecord extends FirestoreRecord {
  OrderedResProductsRecord._(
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

  // "p_frequentlyboughtWith" field.
  List<DocumentReference>? _pFrequentlyboughtWith;
  List<DocumentReference> get pFrequentlyboughtWith =>
      _pFrequentlyboughtWith ?? const [];
  bool hasPFrequentlyboughtWith() => _pFrequentlyboughtWith != null;

  // "p_addOns" field.
  List<DocumentReference>? _pAddOns;
  List<DocumentReference> get pAddOns => _pAddOns ?? const [];
  bool hasPAddOns() => _pAddOns != null;

  // "p_options" field.
  List<DocumentReference>? _pOptions;
  List<DocumentReference> get pOptions => _pOptions ?? const [];
  bool hasPOptions() => _pOptions != null;

  // "p_image" field.
  String? _pImage;
  String get pImage => _pImage ?? '';
  bool hasPImage() => _pImage != null;

  // "productRef" field.
  DocumentReference? _productRef;
  DocumentReference? get productRef => _productRef;
  bool hasProductRef() => _productRef != null;

  void _initializeFields() {
    _ordersRef = snapshotData['ordersRef'] as DocumentReference?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _pName = snapshotData['p_name'] as String?;
    _pDesc = snapshotData['p_desc'] as String?;
    _qty = castToType<int>(snapshotData['qty']);
    _pFrequentlyboughtWith =
        getDataList(snapshotData['p_frequentlyboughtWith']);
    _pAddOns = getDataList(snapshotData['p_addOns']);
    _pOptions = getDataList(snapshotData['p_options']);
    _pImage = snapshotData['p_image'] as String?;
    _productRef = snapshotData['productRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('orderedResProducts');

  static Stream<OrderedResProductsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrderedResProductsRecord.fromSnapshot(s));

  static Future<OrderedResProductsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => OrderedResProductsRecord.fromSnapshot(s));

  static OrderedResProductsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OrderedResProductsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrderedResProductsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrderedResProductsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrderedResProductsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrderedResProductsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrderedResProductsRecordData({
  DocumentReference? ordersRef,
  DocumentReference? userRef,
  String? pName,
  String? pDesc,
  int? qty,
  String? pImage,
  DocumentReference? productRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ordersRef': ordersRef,
      'userRef': userRef,
      'p_name': pName,
      'p_desc': pDesc,
      'qty': qty,
      'p_image': pImage,
      'productRef': productRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrderedResProductsRecordDocumentEquality
    implements Equality<OrderedResProductsRecord> {
  const OrderedResProductsRecordDocumentEquality();

  @override
  bool equals(OrderedResProductsRecord? e1, OrderedResProductsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.ordersRef == e2?.ordersRef &&
        e1?.userRef == e2?.userRef &&
        e1?.pName == e2?.pName &&
        e1?.pDesc == e2?.pDesc &&
        e1?.qty == e2?.qty &&
        listEquality.equals(
            e1?.pFrequentlyboughtWith, e2?.pFrequentlyboughtWith) &&
        listEquality.equals(e1?.pAddOns, e2?.pAddOns) &&
        listEquality.equals(e1?.pOptions, e2?.pOptions) &&
        e1?.pImage == e2?.pImage &&
        e1?.productRef == e2?.productRef;
  }

  @override
  int hash(OrderedResProductsRecord? e) => const ListEquality().hash([
        e?.ordersRef,
        e?.userRef,
        e?.pName,
        e?.pDesc,
        e?.qty,
        e?.pFrequentlyboughtWith,
        e?.pAddOns,
        e?.pOptions,
        e?.pImage,
        e?.productRef
      ]);

  @override
  bool isValidKey(Object? o) => o is OrderedResProductsRecord;
}
