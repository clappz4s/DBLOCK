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

class MartProductRecord extends FirestoreRecord {
  MartProductRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "p_name" field.
  String? _pName;
  String get pName => _pName ?? '';
  bool hasPName() => _pName != null;

  // "p_desc" field.
  String? _pDesc;
  String get pDesc => _pDesc ?? '';
  bool hasPDesc() => _pDesc != null;

  // "p_image" field.
  String? _pImage;
  String get pImage => _pImage ?? '';
  bool hasPImage() => _pImage != null;

  // "p_originalPrice" field.
  double? _pOriginalPrice;
  double get pOriginalPrice => _pOriginalPrice ?? 0.0;
  bool hasPOriginalPrice() => _pOriginalPrice != null;

  // "p_discountedPrice" field.
  double? _pDiscountedPrice;
  double get pDiscountedPrice => _pDiscountedPrice ?? 0.0;
  bool hasPDiscountedPrice() => _pDiscountedPrice != null;

  // "p_ref" field.
  DocumentReference? _pRef;
  DocumentReference? get pRef => _pRef;
  bool hasPRef() => _pRef != null;

  // "p_category" field.
  String? _pCategory;
  String get pCategory => _pCategory ?? '';
  bool hasPCategory() => _pCategory != null;

  // "p_rating" field.
  int? _pRating;
  int get pRating => _pRating ?? 0;
  bool hasPRating() => _pRating != null;

  // "p_unit" field.
  String? _pUnit;
  String get pUnit => _pUnit ?? '';
  bool hasPUnit() => _pUnit != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "p_orderCount" field.
  int? _pOrderCount;
  int get pOrderCount => _pOrderCount ?? 0;
  bool hasPOrderCount() => _pOrderCount != null;

  // "p_isAvailableForCollection" field.
  bool? _pIsAvailableForCollection;
  bool get pIsAvailableForCollection => _pIsAvailableForCollection ?? false;
  bool hasPIsAvailableForCollection() => _pIsAvailableForCollection != null;

  // "p_isAvailbaleForDelivery" field.
  bool? _pIsAvailbaleForDelivery;
  bool get pIsAvailbaleForDelivery => _pIsAvailbaleForDelivery ?? false;
  bool hasPIsAvailbaleForDelivery() => _pIsAvailbaleForDelivery != null;

  // "p_isAvailable" field.
  bool? _pIsAvailable;
  bool get pIsAvailable => _pIsAvailable ?? false;
  bool hasPIsAvailable() => _pIsAvailable != null;

  // "p_stock" field.
  int? _pStock;
  int get pStock => _pStock ?? 0;
  bool hasPStock() => _pStock != null;

  // "prepTime" field.
  double? _prepTime;
  double get prepTime => _prepTime ?? 0.0;
  bool hasPrepTime() => _prepTime != null;

  void _initializeFields() {
    _pName = snapshotData['p_name'] as String?;
    _pDesc = snapshotData['p_desc'] as String?;
    _pImage = snapshotData['p_image'] as String?;
    _pOriginalPrice = castToType<double>(snapshotData['p_originalPrice']);
    _pDiscountedPrice = castToType<double>(snapshotData['p_discountedPrice']);
    _pRef = snapshotData['p_ref'] as DocumentReference?;
    _pCategory = snapshotData['p_category'] as String?;
    _pRating = castToType<int>(snapshotData['p_rating']);
    _pUnit = snapshotData['p_unit'] as String?;
    _category = snapshotData['category'] as String?;
    _pOrderCount = castToType<int>(snapshotData['p_orderCount']);
    _pIsAvailableForCollection =
        snapshotData['p_isAvailableForCollection'] as bool?;
    _pIsAvailbaleForDelivery =
        snapshotData['p_isAvailbaleForDelivery'] as bool?;
    _pIsAvailable = snapshotData['p_isAvailable'] as bool?;
    _pStock = castToType<int>(snapshotData['p_stock']);
    _prepTime = castToType<double>(snapshotData['prepTime']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('martProduct');

  static Stream<MartProductRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MartProductRecord.fromSnapshot(s));

  static Future<MartProductRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MartProductRecord.fromSnapshot(s));

  static MartProductRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MartProductRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MartProductRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MartProductRecord._(reference, mapFromFirestore(data));

  static MartProductRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      MartProductRecord.getDocumentFromData(
        {
          'p_name': snapshot.data['p_name'],
          'p_desc': snapshot.data['p_desc'],
          'p_image': snapshot.data['p_image'],
          'p_originalPrice': convertAlgoliaParam(
            snapshot.data['p_originalPrice'],
            ParamType.double,
            false,
          ),
          'p_discountedPrice': convertAlgoliaParam(
            snapshot.data['p_discountedPrice'],
            ParamType.double,
            false,
          ),
          'p_ref': convertAlgoliaParam(
            snapshot.data['p_ref'],
            ParamType.DocumentReference,
            false,
          ),
          'p_category': snapshot.data['p_category'],
          'p_rating': convertAlgoliaParam(
            snapshot.data['p_rating'],
            ParamType.int,
            false,
          ),
          'p_unit': snapshot.data['p_unit'],
          'category': snapshot.data['category'],
          'p_orderCount': convertAlgoliaParam(
            snapshot.data['p_orderCount'],
            ParamType.int,
            false,
          ),
          'p_isAvailableForCollection':
              snapshot.data['p_isAvailableForCollection'],
          'p_isAvailbaleForDelivery': snapshot.data['p_isAvailbaleForDelivery'],
          'p_isAvailable': snapshot.data['p_isAvailable'],
          'p_stock': convertAlgoliaParam(
            snapshot.data['p_stock'],
            ParamType.int,
            false,
          ),
          'prepTime': convertAlgoliaParam(
            snapshot.data['prepTime'],
            ParamType.double,
            false,
          ),
        },
        MartProductRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<MartProductRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'martProduct',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'MartProductRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MartProductRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMartProductRecordData({
  String? pName,
  String? pDesc,
  String? pImage,
  double? pOriginalPrice,
  double? pDiscountedPrice,
  DocumentReference? pRef,
  String? pCategory,
  int? pRating,
  String? pUnit,
  String? category,
  int? pOrderCount,
  bool? pIsAvailableForCollection,
  bool? pIsAvailbaleForDelivery,
  bool? pIsAvailable,
  int? pStock,
  double? prepTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'p_name': pName,
      'p_desc': pDesc,
      'p_image': pImage,
      'p_originalPrice': pOriginalPrice,
      'p_discountedPrice': pDiscountedPrice,
      'p_ref': pRef,
      'p_category': pCategory,
      'p_rating': pRating,
      'p_unit': pUnit,
      'category': category,
      'p_orderCount': pOrderCount,
      'p_isAvailableForCollection': pIsAvailableForCollection,
      'p_isAvailbaleForDelivery': pIsAvailbaleForDelivery,
      'p_isAvailable': pIsAvailable,
      'p_stock': pStock,
      'prepTime': prepTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class MartProductRecordDocumentEquality implements Equality<MartProductRecord> {
  const MartProductRecordDocumentEquality();

  @override
  bool equals(MartProductRecord? e1, MartProductRecord? e2) {
    return e1?.pName == e2?.pName &&
        e1?.pDesc == e2?.pDesc &&
        e1?.pImage == e2?.pImage &&
        e1?.pOriginalPrice == e2?.pOriginalPrice &&
        e1?.pDiscountedPrice == e2?.pDiscountedPrice &&
        e1?.pRef == e2?.pRef &&
        e1?.pCategory == e2?.pCategory &&
        e1?.pRating == e2?.pRating &&
        e1?.pUnit == e2?.pUnit &&
        e1?.category == e2?.category &&
        e1?.pOrderCount == e2?.pOrderCount &&
        e1?.pIsAvailableForCollection == e2?.pIsAvailableForCollection &&
        e1?.pIsAvailbaleForDelivery == e2?.pIsAvailbaleForDelivery &&
        e1?.pIsAvailable == e2?.pIsAvailable &&
        e1?.pStock == e2?.pStock &&
        e1?.prepTime == e2?.prepTime;
  }

  @override
  int hash(MartProductRecord? e) => const ListEquality().hash([
        e?.pName,
        e?.pDesc,
        e?.pImage,
        e?.pOriginalPrice,
        e?.pDiscountedPrice,
        e?.pRef,
        e?.pCategory,
        e?.pRating,
        e?.pUnit,
        e?.category,
        e?.pOrderCount,
        e?.pIsAvailableForCollection,
        e?.pIsAvailbaleForDelivery,
        e?.pIsAvailable,
        e?.pStock,
        e?.prepTime
      ]);

  @override
  bool isValidKey(Object? o) => o is MartProductRecord;
}
