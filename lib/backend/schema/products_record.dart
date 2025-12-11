import 'dart:async';

import 'package:from_css_color/from_css_color.dart';
import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductsRecord extends FirestoreRecord {
  ProductsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "p_name" field.
  String? _pName;
  String get pName => _pName ?? '';
  bool hasPName() => _pName != null;

  // "p_category" field.
  String? _pCategory;
  String get pCategory => _pCategory ?? '';
  bool hasPCategory() => _pCategory != null;

  // "p_rating" field.
  int? _pRating;
  int get pRating => _pRating ?? 0;
  bool hasPRating() => _pRating != null;

  // "p_image" field.
  String? _pImage;
  String get pImage => _pImage ?? '';
  bool hasPImage() => _pImage != null;

  // "ref_Restaurant" field.
  DocumentReference? _refRestaurant;
  DocumentReference? get refRestaurant => _refRestaurant;
  bool hasRefRestaurant() => _refRestaurant != null;

  // "p_desc" field.
  String? _pDesc;
  String get pDesc => _pDesc ?? '';
  bool hasPDesc() => _pDesc != null;

  // "p_originalPrice" field.
  double? _pOriginalPrice;
  double get pOriginalPrice => _pOriginalPrice ?? 0.0;
  bool hasPOriginalPrice() => _pOriginalPrice != null;

  // "p_id" field.
  String? _pId;
  String get pId => _pId ?? '';
  bool hasPId() => _pId != null;

  // "pOrder_User" field.
  List<DocumentReference>? _pOrderUser;
  List<DocumentReference> get pOrderUser => _pOrderUser ?? const [];
  bool hasPOrderUser() => _pOrderUser != null;

  // "is_veg" field.
  bool? _isVeg;
  bool get isVeg => _isVeg ?? false;
  bool hasIsVeg() => _isVeg != null;

  // "p_orderCount" field.
  int? _pOrderCount;
  int get pOrderCount => _pOrderCount ?? 0;
  bool hasPOrderCount() => _pOrderCount != null;

  // "p_frequentlyBoughtTogether" field.
  List<DocumentReference>? _pFrequentlyBoughtTogether;
  List<DocumentReference> get pFrequentlyBoughtTogether =>
      _pFrequentlyBoughtTogether ?? const [];
  bool hasPFrequentlyBoughtTogether() => _pFrequentlyBoughtTogether != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "p_optionsRef" field.
  DocumentReference? _pOptionsRef;
  DocumentReference? get pOptionsRef => _pOptionsRef;
  bool hasPOptionsRef() => _pOptionsRef != null;

  // "p_stock" field.
  int? _pStock;
  int get pStock => _pStock ?? 0;
  bool hasPStock() => _pStock != null;

  // "p_hasOptions" field.
  bool? _pHasOptions;
  bool get pHasOptions => _pHasOptions ?? false;
  bool hasPHasOptions() => _pHasOptions != null;

  // "p_hasFrequentlyBoughtWith" field.
  bool? _pHasFrequentlyBoughtWith;
  bool get pHasFrequentlyBoughtWith => _pHasFrequentlyBoughtWith ?? false;
  bool hasPHasFrequentlyBoughtWith() => _pHasFrequentlyBoughtWith != null;

  // "p_hasAddOns" field.
  bool? _pHasAddOns;
  bool get pHasAddOns => _pHasAddOns ?? false;
  bool hasPHasAddOns() => _pHasAddOns != null;

  // "p_isAvailableForDelivery" field.
  bool? _pIsAvailableForDelivery;
  bool get pIsAvailableForDelivery => _pIsAvailableForDelivery ?? false;
  bool hasPIsAvailableForDelivery() => _pIsAvailableForDelivery != null;

  // "p_isAvailableForCollection" field.
  bool? _pIsAvailableForCollection;
  bool get pIsAvailableForCollection => _pIsAvailableForCollection ?? false;
  bool hasPIsAvailableForCollection() => _pIsAvailableForCollection != null;

  // "p_isAvailable" field.
  bool? _pIsAvailable;
  bool get pIsAvailable => _pIsAvailable ?? false;
  bool hasPIsAvailable() => _pIsAvailable != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "p_rawLocation" field.
  LatLng? _pRawLocation;
  LatLng? get pRawLocation => _pRawLocation;
  bool hasPRawLocation() => _pRawLocation != null;

  // "p_addOns" field.
  List<DocumentReference>? _pAddOns;
  List<DocumentReference> get pAddOns => _pAddOns ?? const [];
  bool hasPAddOns() => _pAddOns != null;

  // "prepTime" field.
  double? _prepTime;
  double get prepTime => _prepTime ?? 0.0;
  bool hasPrepTime() => _prepTime != null;

  // "likedBy" field.
  List<DocumentReference>? _likedBy;
  List<DocumentReference> get likedBy => _likedBy ?? const [];
  bool hasLikedBy() => _likedBy != null;

  // "dislikedBy" field.
  List<DocumentReference>? _dislikedBy;
  List<DocumentReference> get dislikedBy => _dislikedBy ?? const [];
  bool hasDislikedBy() => _dislikedBy != null;

  void _initializeFields() {
    _pName = snapshotData['p_name'] as String?;
    _pCategory = snapshotData['p_category'] as String?;
    _pRating = castToType<int>(snapshotData['p_rating']);
    _pImage = snapshotData['p_image'] as String?;
    _refRestaurant = snapshotData['ref_Restaurant'] as DocumentReference?;
    _pDesc = snapshotData['p_desc'] as String?;
    _pOriginalPrice = castToType<double>(snapshotData['p_originalPrice']);
    _pId = snapshotData['p_id'] as String?;
    _pOrderUser = getDataList(snapshotData['pOrder_User']);
    _isVeg = snapshotData['is_veg'] as bool?;
    _pOrderCount = castToType<int>(snapshotData['p_orderCount']);
    _pFrequentlyBoughtTogether =
        getDataList(snapshotData['p_frequentlyBoughtTogether']);
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
    _pOptionsRef = snapshotData['p_optionsRef'] as DocumentReference?;
    _pStock = castToType<int>(snapshotData['p_stock']);
    _pHasOptions = snapshotData['p_hasOptions'] as bool?;
    _pHasFrequentlyBoughtWith =
        snapshotData['p_hasFrequentlyBoughtWith'] as bool?;
    _pHasAddOns = snapshotData['p_hasAddOns'] as bool?;
    _pIsAvailableForDelivery =
        snapshotData['p_isAvailableForDelivery'] as bool?;
    _pIsAvailableForCollection =
        snapshotData['p_isAvailableForCollection'] as bool?;
    _pIsAvailable = snapshotData['p_isAvailable'] as bool?;
    _id = snapshotData['id'] as String?;
    _pRawLocation = snapshotData['p_rawLocation'] as LatLng?;
    _pAddOns = getDataList(snapshotData['p_addOns']);
    _prepTime = castToType<double>(snapshotData['prepTime']);
    _likedBy = getDataList(snapshotData['likedBy']);
    _dislikedBy = getDataList(snapshotData['dislikedBy']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('products');

  static Stream<ProductsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductsRecord.fromSnapshot(s));

  static Future<ProductsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductsRecord.fromSnapshot(s));

  static ProductsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductsRecord._(reference, mapFromFirestore(data));

  static ProductsRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      ProductsRecord.getDocumentFromData(
        {
          'p_name': snapshot.data['p_name'],
          'p_category': snapshot.data['p_category'],
          'p_rating': convertAlgoliaParam(
            snapshot.data['p_rating'],
            ParamType.int,
            false,
          ),
          'p_image': snapshot.data['p_image'],
          'ref_Restaurant': convertAlgoliaParam(
            snapshot.data['ref_Restaurant'],
            ParamType.DocumentReference,
            false,
          ),
          'p_desc': snapshot.data['p_desc'],
          'p_originalPrice': convertAlgoliaParam(
            snapshot.data['p_originalPrice'],
            ParamType.double,
            false,
          ),
          'p_id': snapshot.data['p_id'],
          'pOrder_User': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['pOrder_User'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'is_veg': snapshot.data['is_veg'],
          'p_orderCount': convertAlgoliaParam(
            snapshot.data['p_orderCount'],
            ParamType.int,
            false,
          ),
          'p_frequentlyBoughtTogether': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['p_frequentlyBoughtTogether'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'createdAt': convertAlgoliaParam(
            snapshot.data['createdAt'],
            ParamType.DateTime,
            false,
          ),
          'updatedAt': convertAlgoliaParam(
            snapshot.data['updatedAt'],
            ParamType.DateTime,
            false,
          ),
          'p_optionsRef': convertAlgoliaParam(
            snapshot.data['p_optionsRef'],
            ParamType.DocumentReference,
            false,
          ),
          'p_stock': convertAlgoliaParam(
            snapshot.data['p_stock'],
            ParamType.int,
            false,
          ),
          'p_hasOptions': snapshot.data['p_hasOptions'],
          'p_hasFrequentlyBoughtWith':
              snapshot.data['p_hasFrequentlyBoughtWith'],
          'p_hasAddOns': snapshot.data['p_hasAddOns'],
          'p_isAvailableForDelivery': snapshot.data['p_isAvailableForDelivery'],
          'p_isAvailableForCollection':
              snapshot.data['p_isAvailableForCollection'],
          'p_isAvailable': snapshot.data['p_isAvailable'],
          'id': snapshot.data['id'],
          'p_rawLocation': convertAlgoliaParam(
            snapshot.data,
            ParamType.LatLng,
            false,
          ),
          'p_addOns': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['p_addOns'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'prepTime': convertAlgoliaParam(
            snapshot.data['prepTime'],
            ParamType.double,
            false,
          ),
          'likedBy': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['likedBy'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'dislikedBy': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['dislikedBy'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
        },
        ProductsRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<ProductsRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'products',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'ProductsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductsRecordData({
  String? pName,
  String? pCategory,
  int? pRating,
  String? pImage,
  DocumentReference? refRestaurant,
  String? pDesc,
  double? pOriginalPrice,
  String? pId,
  bool? isVeg,
  int? pOrderCount,
  DateTime? createdAt,
  DateTime? updatedAt,
  DocumentReference? pOptionsRef,
  int? pStock,
  bool? pHasOptions,
  bool? pHasFrequentlyBoughtWith,
  bool? pHasAddOns,
  bool? pIsAvailableForDelivery,
  bool? pIsAvailableForCollection,
  bool? pIsAvailable,
  String? id,
  LatLng? pRawLocation,
  double? prepTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'p_name': pName,
      'p_category': pCategory,
      'p_rating': pRating,
      'p_image': pImage,
      'ref_Restaurant': refRestaurant,
      'p_desc': pDesc,
      'p_originalPrice': pOriginalPrice,
      'p_id': pId,
      'is_veg': isVeg,
      'p_orderCount': pOrderCount,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'p_optionsRef': pOptionsRef,
      'p_stock': pStock,
      'p_hasOptions': pHasOptions,
      'p_hasFrequentlyBoughtWith': pHasFrequentlyBoughtWith,
      'p_hasAddOns': pHasAddOns,
      'p_isAvailableForDelivery': pIsAvailableForDelivery,
      'p_isAvailableForCollection': pIsAvailableForCollection,
      'p_isAvailable': pIsAvailable,
      'id': id,
      'p_rawLocation': pRawLocation,
      'prepTime': prepTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductsRecordDocumentEquality implements Equality<ProductsRecord> {
  const ProductsRecordDocumentEquality();

  @override
  bool equals(ProductsRecord? e1, ProductsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.pName == e2?.pName &&
        e1?.pCategory == e2?.pCategory &&
        e1?.pRating == e2?.pRating &&
        e1?.pImage == e2?.pImage &&
        e1?.refRestaurant == e2?.refRestaurant &&
        e1?.pDesc == e2?.pDesc &&
        e1?.pOriginalPrice == e2?.pOriginalPrice &&
        e1?.pId == e2?.pId &&
        listEquality.equals(e1?.pOrderUser, e2?.pOrderUser) &&
        e1?.isVeg == e2?.isVeg &&
        e1?.pOrderCount == e2?.pOrderCount &&
        listEquality.equals(
            e1?.pFrequentlyBoughtTogether, e2?.pFrequentlyBoughtTogether) &&
        e1?.createdAt == e2?.createdAt &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.pOptionsRef == e2?.pOptionsRef &&
        e1?.pStock == e2?.pStock &&
        e1?.pHasOptions == e2?.pHasOptions &&
        e1?.pHasFrequentlyBoughtWith == e2?.pHasFrequentlyBoughtWith &&
        e1?.pHasAddOns == e2?.pHasAddOns &&
        e1?.pIsAvailableForDelivery == e2?.pIsAvailableForDelivery &&
        e1?.pIsAvailableForCollection == e2?.pIsAvailableForCollection &&
        e1?.pIsAvailable == e2?.pIsAvailable &&
        e1?.id == e2?.id &&
        e1?.pRawLocation == e2?.pRawLocation &&
        listEquality.equals(e1?.pAddOns, e2?.pAddOns) &&
        e1?.prepTime == e2?.prepTime &&
        listEquality.equals(e1?.likedBy, e2?.likedBy) &&
        listEquality.equals(e1?.dislikedBy, e2?.dislikedBy);
  }

  @override
  int hash(ProductsRecord? e) => const ListEquality().hash([
        e?.pName,
        e?.pCategory,
        e?.pRating,
        e?.pImage,
        e?.refRestaurant,
        e?.pDesc,
        e?.pOriginalPrice,
        e?.pId,
        e?.pOrderUser,
        e?.isVeg,
        e?.pOrderCount,
        e?.pFrequentlyBoughtTogether,
        e?.createdAt,
        e?.updatedAt,
        e?.pOptionsRef,
        e?.pStock,
        e?.pHasOptions,
        e?.pHasFrequentlyBoughtWith,
        e?.pHasAddOns,
        e?.pIsAvailableForDelivery,
        e?.pIsAvailableForCollection,
        e?.pIsAvailable,
        e?.id,
        e?.pRawLocation,
        e?.pAddOns,
        e?.prepTime,
        e?.likedBy,
        e?.dislikedBy
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductsRecord;
}
