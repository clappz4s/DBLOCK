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

class RestaurantRecord extends FirestoreRecord {
  RestaurantRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "r_name" field.
  String? _rName;
  String get rName => _rName ?? '';
  bool hasRName() => _rName != null;

  // "r_des" field.
  String? _rDes;
  String get rDes => _rDes ?? '';
  bool hasRDes() => _rDes != null;

  // "r_address" field.
  String? _rAddress;
  String get rAddress => _rAddress ?? '';
  bool hasRAddress() => _rAddress != null;

  // "r_rating" field.
  int? _rRating;
  int get rRating => _rRating ?? 0;
  bool hasRRating() => _rRating != null;

  // "r_popularDish" field.
  String? _rPopularDish;
  String get rPopularDish => _rPopularDish ?? '';
  bool hasRPopularDish() => _rPopularDish != null;

  // "rProductRef" field.
  DocumentReference? _rProductRef;
  DocumentReference? get rProductRef => _rProductRef;
  bool hasRProductRef() => _rProductRef != null;

  // "r_image" field.
  String? _rImage;
  String get rImage => _rImage ?? '';
  bool hasRImage() => _rImage != null;

  // "r_isPopular" field.
  bool? _rIsPopular;
  bool get rIsPopular => _rIsPopular ?? false;
  bool hasRIsPopular() => _rIsPopular != null;

  // "r_category" field.
  DocumentReference? _rCategory;
  DocumentReference? get rCategory => _rCategory;
  bool hasRCategory() => _rCategory != null;

  // "r_cuisine" field.
  String? _rCuisine;
  String get rCuisine => _rCuisine ?? '';
  bool hasRCuisine() => _rCuisine != null;

  // "r_speciality" field.
  String? _rSpeciality;
  String get rSpeciality => _rSpeciality ?? '';
  bool hasRSpeciality() => _rSpeciality != null;

  // "r_logo" field.
  String? _rLogo;
  String get rLogo => _rLogo ?? '';
  bool hasRLogo() => _rLogo != null;

  // "placeId" field.
  String? _placeId;
  String get placeId => _placeId ?? '';
  bool hasPlaceId() => _placeId != null;

  // "r_baseFee" field.
  double? _rBaseFee;
  double get rBaseFee => _rBaseFee ?? 0.0;
  bool hasRBaseFee() => _rBaseFee != null;

  // "perKmFee" field.
  double? _perKmFee;
  double get perKmFee => _perKmFee ?? 0.0;
  bool hasPerKmFee() => _perKmFee != null;

  // "rawLocation" field.
  LatLng? _rawLocation;
  LatLng? get rawLocation => _rawLocation;
  bool hasRawLocation() => _rawLocation != null;

  // "comissionPercent" field.
  int? _comissionPercent;
  int get comissionPercent => _comissionPercent ?? 0;
  bool hasComissionPercent() => _comissionPercent != null;

  // "minimumComissionFee" field.
  double? _minimumComissionFee;
  double get minimumComissionFee => _minimumComissionFee ?? 0.0;
  bool hasMinimumComissionFee() => _minimumComissionFee != null;

  // "Favourites" field.
  List<DocumentReference>? _favourites;
  List<DocumentReference> get favourites => _favourites ?? const [];
  bool hasFavourites() => _favourites != null;

  // "avgSpeedKmPerHour" field.
  double? _avgSpeedKmPerHour;
  double get avgSpeedKmPerHour => _avgSpeedKmPerHour ?? 0.0;
  bool hasAvgSpeedKmPerHour() => _avgSpeedKmPerHour != null;

  // "pickup_time_estimate" field.
  double? _pickupTimeEstimate;
  double get pickupTimeEstimate => _pickupTimeEstimate ?? 0.0;
  bool hasPickupTimeEstimate() => _pickupTimeEstimate != null;

  // "phoneNumber" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "approved" field.
  bool? _approved;
  bool get approved => _approved ?? false;
  bool hasApproved() => _approved != null;

  void _initializeFields() {
    _rName = snapshotData['r_name'] as String?;
    _rDes = snapshotData['r_des'] as String?;
    _rAddress = snapshotData['r_address'] as String?;
    _rRating = castToType<int>(snapshotData['r_rating']);
    _rPopularDish = snapshotData['r_popularDish'] as String?;
    _rProductRef = snapshotData['rProductRef'] as DocumentReference?;
    _rImage = snapshotData['r_image'] as String?;
    _rIsPopular = snapshotData['r_isPopular'] as bool?;
    _rCategory = snapshotData['r_category'] as DocumentReference?;
    _rCuisine = snapshotData['r_cuisine'] as String?;
    _rSpeciality = snapshotData['r_speciality'] as String?;
    _rLogo = snapshotData['r_logo'] as String?;
    _placeId = snapshotData['placeId'] as String?;
    _rBaseFee = castToType<double>(snapshotData['r_baseFee']);
    _perKmFee = castToType<double>(snapshotData['perKmFee']);
    _rawLocation = snapshotData['rawLocation'] as LatLng?;
    _comissionPercent = castToType<int>(snapshotData['comissionPercent']);
    _minimumComissionFee =
        castToType<double>(snapshotData['minimumComissionFee']);
    _favourites = getDataList(snapshotData['Favourites']);
    _avgSpeedKmPerHour = castToType<double>(snapshotData['avgSpeedKmPerHour']);
    _pickupTimeEstimate =
        castToType<double>(snapshotData['pickup_time_estimate']);
    _phoneNumber = snapshotData['phoneNumber'] as String?;
    _email = snapshotData['email'] as String?;
    _approved = snapshotData['approved'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('restaurant');

  static Stream<RestaurantRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RestaurantRecord.fromSnapshot(s));

  static Future<RestaurantRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RestaurantRecord.fromSnapshot(s));

  static RestaurantRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RestaurantRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RestaurantRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RestaurantRecord._(reference, mapFromFirestore(data));

  static RestaurantRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      RestaurantRecord.getDocumentFromData(
        {
          'r_name': snapshot.data['r_name'],
          'r_des': snapshot.data['r_des'],
          'r_address': snapshot.data['r_address'],
          'r_rating': convertAlgoliaParam(
            snapshot.data['r_rating'],
            ParamType.int,
            false,
          ),
          'r_popularDish': snapshot.data['r_popularDish'],
          'rProductRef': convertAlgoliaParam(
            snapshot.data['rProductRef'],
            ParamType.DocumentReference,
            false,
          ),
          'r_image': snapshot.data['r_image'],
          'r_isPopular': snapshot.data['r_isPopular'],
          'r_category': convertAlgoliaParam(
            snapshot.data['r_category'],
            ParamType.DocumentReference,
            false,
          ),
          'r_cuisine': snapshot.data['r_cuisine'],
          'r_speciality': snapshot.data['r_speciality'],
          'r_logo': snapshot.data['r_logo'],
          'placeId': snapshot.data['placeId'],
          'r_baseFee': convertAlgoliaParam(
            snapshot.data['r_baseFee'],
            ParamType.double,
            false,
          ),
          'perKmFee': convertAlgoliaParam(
            snapshot.data['perKmFee'],
            ParamType.double,
            false,
          ),
          'rawLocation': convertAlgoliaParam(
            snapshot.data,
            ParamType.LatLng,
            false,
          ),
          'comissionPercent': convertAlgoliaParam(
            snapshot.data['comissionPercent'],
            ParamType.int,
            false,
          ),
          'minimumComissionFee': convertAlgoliaParam(
            snapshot.data['minimumComissionFee'],
            ParamType.double,
            false,
          ),
          'Favourites': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['Favourites'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'avgSpeedKmPerHour': convertAlgoliaParam(
            snapshot.data['avgSpeedKmPerHour'],
            ParamType.double,
            false,
          ),
          'pickup_time_estimate': convertAlgoliaParam(
            snapshot.data['pickup_time_estimate'],
            ParamType.double,
            false,
          ),
          'phoneNumber': snapshot.data['phoneNumber'],
          'email': snapshot.data['email'],
          'approved': snapshot.data['approved'],
        },
        RestaurantRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<RestaurantRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'restaurant',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'RestaurantRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RestaurantRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRestaurantRecordData({
  String? rName,
  String? rDes,
  String? rAddress,
  int? rRating,
  String? rPopularDish,
  DocumentReference? rProductRef,
  String? rImage,
  bool? rIsPopular,
  DocumentReference? rCategory,
  String? rCuisine,
  String? rSpeciality,
  String? rLogo,
  String? placeId,
  double? rBaseFee,
  double? perKmFee,
  LatLng? rawLocation,
  int? comissionPercent,
  double? minimumComissionFee,
  double? avgSpeedKmPerHour,
  double? pickupTimeEstimate,
  String? phoneNumber,
  String? email,
  bool? approved,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'r_name': rName,
      'r_des': rDes,
      'r_address': rAddress,
      'r_rating': rRating,
      'r_popularDish': rPopularDish,
      'rProductRef': rProductRef,
      'r_image': rImage,
      'r_isPopular': rIsPopular,
      'r_category': rCategory,
      'r_cuisine': rCuisine,
      'r_speciality': rSpeciality,
      'r_logo': rLogo,
      'placeId': placeId,
      'r_baseFee': rBaseFee,
      'perKmFee': perKmFee,
      'rawLocation': rawLocation,
      'comissionPercent': comissionPercent,
      'minimumComissionFee': minimumComissionFee,
      'avgSpeedKmPerHour': avgSpeedKmPerHour,
      'pickup_time_estimate': pickupTimeEstimate,
      'phoneNumber': phoneNumber,
      'email': email,
      'approved': approved,
    }.withoutNulls,
  );

  return firestoreData;
}

class RestaurantRecordDocumentEquality implements Equality<RestaurantRecord> {
  const RestaurantRecordDocumentEquality();

  @override
  bool equals(RestaurantRecord? e1, RestaurantRecord? e2) {
    const listEquality = ListEquality();
    return e1?.rName == e2?.rName &&
        e1?.rDes == e2?.rDes &&
        e1?.rAddress == e2?.rAddress &&
        e1?.rRating == e2?.rRating &&
        e1?.rPopularDish == e2?.rPopularDish &&
        e1?.rProductRef == e2?.rProductRef &&
        e1?.rImage == e2?.rImage &&
        e1?.rIsPopular == e2?.rIsPopular &&
        e1?.rCategory == e2?.rCategory &&
        e1?.rCuisine == e2?.rCuisine &&
        e1?.rSpeciality == e2?.rSpeciality &&
        e1?.rLogo == e2?.rLogo &&
        e1?.placeId == e2?.placeId &&
        e1?.rBaseFee == e2?.rBaseFee &&
        e1?.perKmFee == e2?.perKmFee &&
        e1?.rawLocation == e2?.rawLocation &&
        e1?.comissionPercent == e2?.comissionPercent &&
        e1?.minimumComissionFee == e2?.minimumComissionFee &&
        listEquality.equals(e1?.favourites, e2?.favourites) &&
        e1?.avgSpeedKmPerHour == e2?.avgSpeedKmPerHour &&
        e1?.pickupTimeEstimate == e2?.pickupTimeEstimate &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.email == e2?.email &&
        e1?.approved == e2?.approved;
  }

  @override
  int hash(RestaurantRecord? e) => const ListEquality().hash([
        e?.rName,
        e?.rDes,
        e?.rAddress,
        e?.rRating,
        e?.rPopularDish,
        e?.rProductRef,
        e?.rImage,
        e?.rIsPopular,
        e?.rCategory,
        e?.rCuisine,
        e?.rSpeciality,
        e?.rLogo,
        e?.placeId,
        e?.rBaseFee,
        e?.perKmFee,
        e?.rawLocation,
        e?.comissionPercent,
        e?.minimumComissionFee,
        e?.favourites,
        e?.avgSpeedKmPerHour,
        e?.pickupTimeEstimate,
        e?.phoneNumber,
        e?.email,
        e?.approved
      ]);

  @override
  bool isValidKey(Object? o) => o is RestaurantRecord;
}
