import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartRecord extends FirestoreRecord {
  CartRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "finalPrice" field.
  double? _finalPrice;
  double get finalPrice => _finalPrice ?? 0.0;
  bool hasFinalPrice() => _finalPrice != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "product" field.
  DocumentReference? _product;
  DocumentReference? get product => _product;
  bool hasProduct() => _product != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "AddOns" field.
  List<DocumentReference>? _addOns;
  List<DocumentReference> get addOns => _addOns ?? const [];
  bool hasAddOns() => _addOns != null;

  // "Options" field.
  List<DocumentReference>? _options;
  List<DocumentReference> get options => _options ?? const [];
  bool hasOptions() => _options != null;

  // "fBW" field.
  List<DocumentReference>? _fBW;
  List<DocumentReference> get fBW => _fBW ?? const [];
  bool hasFBW() => _fBW != null;

  // "special_instructions" field.
  String? _specialInstructions;
  String get specialInstructions => _specialInstructions ?? '';
  bool hasSpecialInstructions() => _specialInstructions != null;

  // "orderMode" field.
  String? _orderMode;
  String get orderMode => _orderMode ?? '';
  bool hasOrderMode() => _orderMode != null;

  // "product_id" field.
  String? _productId;
  String get productId => _productId ?? '';
  bool hasProductId() => _productId != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "restaurantRef" field.
  DocumentReference? _restaurantRef;
  DocumentReference? get restaurantRef => _restaurantRef;
  bool hasRestaurantRef() => _restaurantRef != null;

  // "martProductRef" field.
  DocumentReference? _martProductRef;
  DocumentReference? get martProductRef => _martProductRef;
  bool hasMartProductRef() => _martProductRef != null;

  // "martRef" field.
  DocumentReference? _martRef;
  DocumentReference? get martRef => _martRef;
  bool hasMartRef() => _martRef != null;

  // "originalFinalPrice" field.
  double? _originalFinalPrice;
  double get originalFinalPrice => _originalFinalPrice ?? 0.0;
  bool hasOriginalFinalPrice() => _originalFinalPrice != null;

  // "ogMartProductPrice" field.
  double? _ogMartProductPrice;
  double get ogMartProductPrice => _ogMartProductPrice ?? 0.0;
  bool hasOgMartProductPrice() => _ogMartProductPrice != null;

  // "resProductName" field.
  String? _resProductName;
  String get resProductName => _resProductName ?? '';
  bool hasResProductName() => _resProductName != null;

  // "resProductDesc" field.
  String? _resProductDesc;
  String get resProductDesc => _resProductDesc ?? '';
  bool hasResProductDesc() => _resProductDesc != null;

  // "resProductQty" field.
  int? _resProductQty;
  int get resProductQty => _resProductQty ?? 0;
  bool hasResProductQty() => _resProductQty != null;

  // "martProductName" field.
  String? _martProductName;
  String get martProductName => _martProductName ?? '';
  bool hasMartProductName() => _martProductName != null;

  // "martProductDesc" field.
  String? _martProductDesc;
  String get martProductDesc => _martProductDesc ?? '';
  bool hasMartProductDesc() => _martProductDesc != null;

  // "martProductQty" field.
  int? _martProductQty;
  int get martProductQty => _martProductQty ?? 0;
  bool hasMartProductQty() => _martProductQty != null;

  // "resProductImage" field.
  String? _resProductImage;
  String get resProductImage => _resProductImage ?? '';
  bool hasResProductImage() => _resProductImage != null;

  // "martProductImage" field.
  String? _martProductImage;
  String get martProductImage => _martProductImage ?? '';
  bool hasMartProductImage() => _martProductImage != null;

  void _initializeFields() {
    _finalPrice = castToType<double>(snapshotData['finalPrice']);
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _product = snapshotData['product'] as DocumentReference?;
    _quantity = castToType<int>(snapshotData['quantity']);
    _addOns = getDataList(snapshotData['AddOns']);
    _options = getDataList(snapshotData['Options']);
    _fBW = getDataList(snapshotData['fBW']);
    _specialInstructions = snapshotData['special_instructions'] as String?;
    _orderMode = snapshotData['orderMode'] as String?;
    _productId = snapshotData['product_id'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _restaurantRef = snapshotData['restaurantRef'] as DocumentReference?;
    _martProductRef = snapshotData['martProductRef'] as DocumentReference?;
    _martRef = snapshotData['martRef'] as DocumentReference?;
    _originalFinalPrice =
        castToType<double>(snapshotData['originalFinalPrice']);
    _ogMartProductPrice =
        castToType<double>(snapshotData['ogMartProductPrice']);
    _resProductName = snapshotData['resProductName'] as String?;
    _resProductDesc = snapshotData['resProductDesc'] as String?;
    _resProductQty = castToType<int>(snapshotData['resProductQty']);
    _martProductName = snapshotData['martProductName'] as String?;
    _martProductDesc = snapshotData['martProductDesc'] as String?;
    _martProductQty = castToType<int>(snapshotData['martProductQty']);
    _resProductImage = snapshotData['resProductImage'] as String?;
    _martProductImage = snapshotData['martProductImage'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cart');

  static Stream<CartRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CartRecord.fromSnapshot(s));

  static Future<CartRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CartRecord.fromSnapshot(s));

  static CartRecord fromSnapshot(DocumentSnapshot snapshot) => CartRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CartRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CartRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CartRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CartRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCartRecordData({
  double? finalPrice,
  DocumentReference? userRef,
  DocumentReference? product,
  int? quantity,
  String? specialInstructions,
  String? orderMode,
  String? productId,
  double? price,
  DocumentReference? restaurantRef,
  DocumentReference? martProductRef,
  DocumentReference? martRef,
  double? originalFinalPrice,
  double? ogMartProductPrice,
  String? resProductName,
  String? resProductDesc,
  int? resProductQty,
  String? martProductName,
  String? martProductDesc,
  int? martProductQty,
  String? resProductImage,
  String? martProductImage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'finalPrice': finalPrice,
      'userRef': userRef,
      'product': product,
      'quantity': quantity,
      'special_instructions': specialInstructions,
      'orderMode': orderMode,
      'product_id': productId,
      'price': price,
      'restaurantRef': restaurantRef,
      'martProductRef': martProductRef,
      'martRef': martRef,
      'originalFinalPrice': originalFinalPrice,
      'ogMartProductPrice': ogMartProductPrice,
      'resProductName': resProductName,
      'resProductDesc': resProductDesc,
      'resProductQty': resProductQty,
      'martProductName': martProductName,
      'martProductDesc': martProductDesc,
      'martProductQty': martProductQty,
      'resProductImage': resProductImage,
      'martProductImage': martProductImage,
    }.withoutNulls,
  );

  return firestoreData;
}

class CartRecordDocumentEquality implements Equality<CartRecord> {
  const CartRecordDocumentEquality();

  @override
  bool equals(CartRecord? e1, CartRecord? e2) {
    const listEquality = ListEquality();
    return e1?.finalPrice == e2?.finalPrice &&
        e1?.userRef == e2?.userRef &&
        e1?.product == e2?.product &&
        e1?.quantity == e2?.quantity &&
        listEquality.equals(e1?.addOns, e2?.addOns) &&
        listEquality.equals(e1?.options, e2?.options) &&
        listEquality.equals(e1?.fBW, e2?.fBW) &&
        e1?.specialInstructions == e2?.specialInstructions &&
        e1?.orderMode == e2?.orderMode &&
        e1?.productId == e2?.productId &&
        e1?.price == e2?.price &&
        e1?.restaurantRef == e2?.restaurantRef &&
        e1?.martProductRef == e2?.martProductRef &&
        e1?.martRef == e2?.martRef &&
        e1?.originalFinalPrice == e2?.originalFinalPrice &&
        e1?.ogMartProductPrice == e2?.ogMartProductPrice &&
        e1?.resProductName == e2?.resProductName &&
        e1?.resProductDesc == e2?.resProductDesc &&
        e1?.resProductQty == e2?.resProductQty &&
        e1?.martProductName == e2?.martProductName &&
        e1?.martProductDesc == e2?.martProductDesc &&
        e1?.martProductQty == e2?.martProductQty &&
        e1?.resProductImage == e2?.resProductImage &&
        e1?.martProductImage == e2?.martProductImage;
  }

  @override
  int hash(CartRecord? e) => const ListEquality().hash([
        e?.finalPrice,
        e?.userRef,
        e?.product,
        e?.quantity,
        e?.addOns,
        e?.options,
        e?.fBW,
        e?.specialInstructions,
        e?.orderMode,
        e?.productId,
        e?.price,
        e?.restaurantRef,
        e?.martProductRef,
        e?.martRef,
        e?.originalFinalPrice,
        e?.ogMartProductPrice,
        e?.resProductName,
        e?.resProductDesc,
        e?.resProductQty,
        e?.martProductName,
        e?.martProductDesc,
        e?.martProductQty,
        e?.resProductImage,
        e?.martProductImage
      ]);

  @override
  bool isValidKey(Object? o) => o is CartRecord;
}
