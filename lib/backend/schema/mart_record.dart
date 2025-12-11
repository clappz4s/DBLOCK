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

class MartRecord extends FirestoreRecord {
  MartRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "m_name" field.
  String? _mName;
  String get mName => _mName ?? '';
  bool hasMName() => _mName != null;

  // "m_desc" field.
  String? _mDesc;
  String get mDesc => _mDesc ?? '';
  bool hasMDesc() => _mDesc != null;

  // "m_image" field.
  String? _mImage;
  String get mImage => _mImage ?? '';
  bool hasMImage() => _mImage != null;

  // "m_adress" field.
  String? _mAdress;
  String get mAdress => _mAdress ?? '';
  bool hasMAdress() => _mAdress != null;

  // "m_location" field.
  LatLng? _mLocation;
  LatLng? get mLocation => _mLocation;
  bool hasMLocation() => _mLocation != null;

  // "product" field.
  DocumentReference? _product;
  DocumentReference? get product => _product;
  bool hasProduct() => _product != null;

  // "m_rating" field.
  int? _mRating;
  int get mRating => _mRating ?? 0;
  bool hasMRating() => _mRating != null;

  // "m_category" field.
  DocumentReference? _mCategory;
  DocumentReference? get mCategory => _mCategory;
  bool hasMCategory() => _mCategory != null;

  // "m_origin" field.
  String? _mOrigin;
  String get mOrigin => _mOrigin ?? '';
  bool hasMOrigin() => _mOrigin != null;

  // "m_productType" field.
  String? _mProductType;
  String get mProductType => _mProductType ?? '';
  bool hasMProductType() => _mProductType != null;

  // "m_closingTime" field.
  String? _mClosingTime;
  String get mClosingTime => _mClosingTime ?? '';
  bool hasMClosingTime() => _mClosingTime != null;

  // "placeId" field.
  String? _placeId;
  String get placeId => _placeId ?? '';
  bool hasPlaceId() => _placeId != null;

  // "m_baseFee" field.
  double? _mBaseFee;
  double get mBaseFee => _mBaseFee ?? 0.0;
  bool hasMBaseFee() => _mBaseFee != null;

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

  // "Favourite" field.
  List<DocumentReference>? _favourite;
  List<DocumentReference> get favourite => _favourite ?? const [];
  bool hasFavourite() => _favourite != null;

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
    _mName = snapshotData['m_name'] as String?;
    _mDesc = snapshotData['m_desc'] as String?;
    _mImage = snapshotData['m_image'] as String?;
    _mAdress = snapshotData['m_adress'] as String?;
    _mLocation = snapshotData['m_location'] as LatLng?;
    _product = snapshotData['product'] as DocumentReference?;
    _mRating = castToType<int>(snapshotData['m_rating']);
    _mCategory = snapshotData['m_category'] as DocumentReference?;
    _mOrigin = snapshotData['m_origin'] as String?;
    _mProductType = snapshotData['m_productType'] as String?;
    _mClosingTime = snapshotData['m_closingTime'] as String?;
    _placeId = snapshotData['placeId'] as String?;
    _mBaseFee = castToType<double>(snapshotData['m_baseFee']);
    _perKmFee = castToType<double>(snapshotData['perKmFee']);
    _rawLocation = snapshotData['rawLocation'] as LatLng?;
    _comissionPercent = castToType<int>(snapshotData['comissionPercent']);
    _minimumComissionFee =
        castToType<double>(snapshotData['minimumComissionFee']);
    _favourite = getDataList(snapshotData['Favourite']);
    _avgSpeedKmPerHour = castToType<double>(snapshotData['avgSpeedKmPerHour']);
    _pickupTimeEstimate =
        castToType<double>(snapshotData['pickup_time_estimate']);
    _phoneNumber = snapshotData['phoneNumber'] as String?;
    _email = snapshotData['email'] as String?;
    _approved = snapshotData['approved'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('mart');

  static Stream<MartRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MartRecord.fromSnapshot(s));

  static Future<MartRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MartRecord.fromSnapshot(s));

  static MartRecord fromSnapshot(DocumentSnapshot snapshot) => MartRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MartRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MartRecord._(reference, mapFromFirestore(data));

  static MartRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      MartRecord.getDocumentFromData(
        {
          'm_name': snapshot.data['m_name'],
          'm_desc': snapshot.data['m_desc'],
          'm_image': snapshot.data['m_image'],
          'm_adress': snapshot.data['m_adress'],
          'm_location': convertAlgoliaParam(
            snapshot.data,
            ParamType.LatLng,
            false,
          ),
          'product': convertAlgoliaParam(
            snapshot.data['product'],
            ParamType.DocumentReference,
            false,
          ),
          'm_rating': convertAlgoliaParam(
            snapshot.data['m_rating'],
            ParamType.int,
            false,
          ),
          'm_category': convertAlgoliaParam(
            snapshot.data['m_category'],
            ParamType.DocumentReference,
            false,
          ),
          'm_origin': snapshot.data['m_origin'],
          'm_productType': snapshot.data['m_productType'],
          'm_closingTime': snapshot.data['m_closingTime'],
          'placeId': snapshot.data['placeId'],
          'm_baseFee': convertAlgoliaParam(
            snapshot.data['m_baseFee'],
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
          'Favourite': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['Favourite'],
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
        MartRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<MartRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'mart',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'MartRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MartRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMartRecordData({
  String? mName,
  String? mDesc,
  String? mImage,
  String? mAdress,
  LatLng? mLocation,
  DocumentReference? product,
  int? mRating,
  DocumentReference? mCategory,
  String? mOrigin,
  String? mProductType,
  String? mClosingTime,
  String? placeId,
  double? mBaseFee,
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
      'm_name': mName,
      'm_desc': mDesc,
      'm_image': mImage,
      'm_adress': mAdress,
      'm_location': mLocation,
      'product': product,
      'm_rating': mRating,
      'm_category': mCategory,
      'm_origin': mOrigin,
      'm_productType': mProductType,
      'm_closingTime': mClosingTime,
      'placeId': placeId,
      'm_baseFee': mBaseFee,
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

class MartRecordDocumentEquality implements Equality<MartRecord> {
  const MartRecordDocumentEquality();

  @override
  bool equals(MartRecord? e1, MartRecord? e2) {
    const listEquality = ListEquality();
    return e1?.mName == e2?.mName &&
        e1?.mDesc == e2?.mDesc &&
        e1?.mImage == e2?.mImage &&
        e1?.mAdress == e2?.mAdress &&
        e1?.mLocation == e2?.mLocation &&
        e1?.product == e2?.product &&
        e1?.mRating == e2?.mRating &&
        e1?.mCategory == e2?.mCategory &&
        e1?.mOrigin == e2?.mOrigin &&
        e1?.mProductType == e2?.mProductType &&
        e1?.mClosingTime == e2?.mClosingTime &&
        e1?.placeId == e2?.placeId &&
        e1?.mBaseFee == e2?.mBaseFee &&
        e1?.perKmFee == e2?.perKmFee &&
        e1?.rawLocation == e2?.rawLocation &&
        e1?.comissionPercent == e2?.comissionPercent &&
        e1?.minimumComissionFee == e2?.minimumComissionFee &&
        listEquality.equals(e1?.favourite, e2?.favourite) &&
        e1?.avgSpeedKmPerHour == e2?.avgSpeedKmPerHour &&
        e1?.pickupTimeEstimate == e2?.pickupTimeEstimate &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.email == e2?.email &&
        e1?.approved == e2?.approved;
  }

  @override
  int hash(MartRecord? e) => const ListEquality().hash([
        e?.mName,
        e?.mDesc,
        e?.mImage,
        e?.mAdress,
        e?.mLocation,
        e?.product,
        e?.mRating,
        e?.mCategory,
        e?.mOrigin,
        e?.mProductType,
        e?.mClosingTime,
        e?.placeId,
        e?.mBaseFee,
        e?.perKmFee,
        e?.rawLocation,
        e?.comissionPercent,
        e?.minimumComissionFee,
        e?.favourite,
        e?.avgSpeedKmPerHour,
        e?.pickupTimeEstimate,
        e?.phoneNumber,
        e?.email,
        e?.approved
      ]);

  @override
  bool isValidKey(Object? o) => o is MartRecord;
}
