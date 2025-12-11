import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrdersRecord extends FirestoreRecord {
  OrdersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "amountOwedToDriver" field.
  double? _amountOwedToDriver;
  double get amountOwedToDriver => _amountOwedToDriver ?? 0.0;
  bool hasAmountOwedToDriver() => _amountOwedToDriver != null;

  // "amountOwedToMart" field.
  double? _amountOwedToMart;
  double get amountOwedToMart => _amountOwedToMart ?? 0.0;
  bool hasAmountOwedToMart() => _amountOwedToMart != null;

  // "amountOwedToRestaurant" field.
  double? _amountOwedToRestaurant;
  double get amountOwedToRestaurant => _amountOwedToRestaurant ?? 0.0;
  bool hasAmountOwedToRestaurant() => _amountOwedToRestaurant != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "paymentStatus" field.
  String? _paymentStatus;
  String get paymentStatus => _paymentStatus ?? '';
  bool hasPaymentStatus() => _paymentStatus != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "createdDate" field.
  DateTime? _createdDate;
  DateTime? get createdDate => _createdDate;
  bool hasCreatedDate() => _createdDate != null;

  // "paymentMethod" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "clientTotal" field.
  double? _clientTotal;
  double get clientTotal => _clientTotal ?? 0.0;
  bool hasClientTotal() => _clientTotal != null;

  // "resTotaLItems" field.
  int? _resTotaLItems;
  int get resTotaLItems => _resTotaLItems ?? 0;
  bool hasResTotaLItems() => _resTotaLItems != null;

  // "martTotaLItems" field.
  int? _martTotaLItems;
  int get martTotaLItems => _martTotaLItems ?? 0;
  bool hasMartTotaLItems() => _martTotaLItems != null;

  // "martRef" field.
  DocumentReference? _martRef;
  DocumentReference? get martRef => _martRef;
  bool hasMartRef() => _martRef != null;

  // "resRef" field.
  DocumentReference? _resRef;
  DocumentReference? get resRef => _resRef;
  bool hasResRef() => _resRef != null;

  // "orderNumber" field.
  String? _orderNumber;
  String get orderNumber => _orderNumber ?? '';
  bool hasOrderNumber() => _orderNumber != null;

  // "resSubTotal" field.
  double? _resSubTotal;
  double get resSubTotal => _resSubTotal ?? 0.0;
  bool hasResSubTotal() => _resSubTotal != null;

  // "martSubtotal" field.
  double? _martSubtotal;
  double get martSubtotal => _martSubtotal ?? 0.0;
  bool hasMartSubtotal() => _martSubtotal != null;

  // "deliveryFee" field.
  double? _deliveryFee;
  double get deliveryFee => _deliveryFee ?? 0.0;
  bool hasDeliveryFee() => _deliveryFee != null;

  // "orderBy" field.
  DocumentReference? _orderBy;
  DocumentReference? get orderBy => _orderBy;
  bool hasOrderBy() => _orderBy != null;

  // "driverCurrentLocation" field.
  LatLng? _driverCurrentLocation;
  LatLng? get driverCurrentLocation => _driverCurrentLocation;
  bool hasDriverCurrentLocation() => _driverCurrentLocation != null;

  void _initializeFields() {
    _amountOwedToDriver =
        castToType<double>(snapshotData['amountOwedToDriver']);
    _amountOwedToMart = castToType<double>(snapshotData['amountOwedToMart']);
    _amountOwedToRestaurant =
        castToType<double>(snapshotData['amountOwedToRestaurant']);
    _status = snapshotData['status'] as String?;
    _paymentStatus = snapshotData['paymentStatus'] as String?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _createdDate = snapshotData['createdDate'] as DateTime?;
    _paymentMethod = snapshotData['paymentMethod'] as String?;
    _clientTotal = castToType<double>(snapshotData['clientTotal']);
    _resTotaLItems = castToType<int>(snapshotData['resTotaLItems']);
    _martTotaLItems = castToType<int>(snapshotData['martTotaLItems']);
    _martRef = snapshotData['martRef'] as DocumentReference?;
    _resRef = snapshotData['resRef'] as DocumentReference?;
    _orderNumber = snapshotData['orderNumber'] as String?;
    _resSubTotal = castToType<double>(snapshotData['resSubTotal']);
    _martSubtotal = castToType<double>(snapshotData['martSubtotal']);
    _deliveryFee = castToType<double>(snapshotData['deliveryFee']);
    _orderBy = snapshotData['orderBy'] as DocumentReference?;
    _driverCurrentLocation = snapshotData['driverCurrentLocation'] as LatLng?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('orders');

  static Stream<OrdersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrdersRecord.fromSnapshot(s));

  static Future<OrdersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrdersRecord.fromSnapshot(s));

  static OrdersRecord fromSnapshot(DocumentSnapshot snapshot) => OrdersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrdersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrdersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrdersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrdersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOrdersRecordData({
  double? amountOwedToDriver,
  double? amountOwedToMart,
  double? amountOwedToRestaurant,
  String? status,
  String? paymentStatus,
  DocumentReference? userRef,
  DateTime? createdDate,
  String? paymentMethod,
  double? clientTotal,
  int? resTotaLItems,
  int? martTotaLItems,
  DocumentReference? martRef,
  DocumentReference? resRef,
  String? orderNumber,
  double? resSubTotal,
  double? martSubtotal,
  double? deliveryFee,
  DocumentReference? orderBy,
  LatLng? driverCurrentLocation,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'amountOwedToDriver': amountOwedToDriver,
      'amountOwedToMart': amountOwedToMart,
      'amountOwedToRestaurant': amountOwedToRestaurant,
      'status': status,
      'paymentStatus': paymentStatus,
      'userRef': userRef,
      'createdDate': createdDate,
      'paymentMethod': paymentMethod,
      'clientTotal': clientTotal,
      'resTotaLItems': resTotaLItems,
      'martTotaLItems': martTotaLItems,
      'martRef': martRef,
      'resRef': resRef,
      'orderNumber': orderNumber,
      'resSubTotal': resSubTotal,
      'martSubtotal': martSubtotal,
      'deliveryFee': deliveryFee,
      'orderBy': orderBy,
      'driverCurrentLocation': driverCurrentLocation,
    }.withoutNulls,
  );

  return firestoreData;
}

class OrdersRecordDocumentEquality implements Equality<OrdersRecord> {
  const OrdersRecordDocumentEquality();

  @override
  bool equals(OrdersRecord? e1, OrdersRecord? e2) {
    return e1?.amountOwedToDriver == e2?.amountOwedToDriver &&
        e1?.amountOwedToMart == e2?.amountOwedToMart &&
        e1?.amountOwedToRestaurant == e2?.amountOwedToRestaurant &&
        e1?.status == e2?.status &&
        e1?.paymentStatus == e2?.paymentStatus &&
        e1?.userRef == e2?.userRef &&
        e1?.createdDate == e2?.createdDate &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.clientTotal == e2?.clientTotal &&
        e1?.resTotaLItems == e2?.resTotaLItems &&
        e1?.martTotaLItems == e2?.martTotaLItems &&
        e1?.martRef == e2?.martRef &&
        e1?.resRef == e2?.resRef &&
        e1?.orderNumber == e2?.orderNumber &&
        e1?.resSubTotal == e2?.resSubTotal &&
        e1?.martSubtotal == e2?.martSubtotal &&
        e1?.deliveryFee == e2?.deliveryFee &&
        e1?.orderBy == e2?.orderBy &&
        e1?.driverCurrentLocation == e2?.driverCurrentLocation;
  }

  @override
  int hash(OrdersRecord? e) => const ListEquality().hash([
        e?.amountOwedToDriver,
        e?.amountOwedToMart,
        e?.amountOwedToRestaurant,
        e?.status,
        e?.paymentStatus,
        e?.userRef,
        e?.createdDate,
        e?.paymentMethod,
        e?.clientTotal,
        e?.resTotaLItems,
        e?.martTotaLItems,
        e?.martRef,
        e?.resRef,
        e?.orderNumber,
        e?.resSubTotal,
        e?.martSubtotal,
        e?.deliveryFee,
        e?.orderBy,
        e?.driverCurrentLocation
      ]);

  @override
  bool isValidKey(Object? o) => o is OrdersRecord;
}
