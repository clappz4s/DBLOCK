import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "first_name" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  bool hasFirstName() => _firstName != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  // "password" field.
  String? _password;
  String get password => _password ?? '';
  bool hasPassword() => _password != null;

  // "cart" field.
  List<DocumentReference>? _cart;
  List<DocumentReference> get cart => _cart ?? const [];
  bool hasCart() => _cart != null;

  // "cartMart" field.
  List<DocumentReference>? _cartMart;
  List<DocumentReference> get cartMart => _cartMart ?? const [];
  bool hasCartMart() => _cartMart != null;

  // "rawLocation" field.
  LatLng? _rawLocation;
  LatLng? get rawLocation => _rawLocation;
  bool hasRawLocation() => _rawLocation != null;

  // "userStreetAdress" field.
  String? _userStreetAdress;
  String get userStreetAdress => _userStreetAdress ?? '';
  bool hasUserStreetAdress() => _userStreetAdress != null;

  // "userCityAdress" field.
  String? _userCityAdress;
  String get userCityAdress => _userCityAdress ?? '';
  bool hasUserCityAdress() => _userCityAdress != null;

  // "dropOffOptions" field.
  String? _dropOffOptions;
  String get dropOffOptions => _dropOffOptions ?? '';
  bool hasDropOffOptions() => _dropOffOptions != null;

  // "deliveryInstructions" field.
  String? _deliveryInstructions;
  String get deliveryInstructions => _deliveryInstructions ?? '';
  bool hasDeliveryInstructions() => _deliveryInstructions != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "acceptedTerms" field.
  bool? _acceptedTerms;
  bool get acceptedTerms => _acceptedTerms ?? false;
  bool hasAcceptedTerms() => _acceptedTerms != null;

  // "emailVerified" field.
  bool? _emailVerified;
  bool get emailVerified => _emailVerified ?? false;
  bool hasEmailVerified() => _emailVerified != null;

  // "phoneNumberVerified" field.
  bool? _phoneNumberVerified;
  bool get phoneNumberVerified => _phoneNumberVerified ?? false;
  bool hasPhoneNumberVerified() => _phoneNumberVerified != null;

  // "OGEmail" field.
  String? _oGEmail;
  String get oGEmail => _oGEmail ?? '';
  bool hasOGEmail() => _oGEmail != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "driverApproved" field.
  bool? _driverApproved;
  bool get driverApproved => _driverApproved ?? false;
  bool hasDriverApproved() => _driverApproved != null;

  // "companyDriver" field.
  bool? _companyDriver;
  bool get companyDriver => _companyDriver ?? false;
  bool hasCompanyDriver() => _companyDriver != null;

  // "online" field.
  bool? _online;
  bool get online => _online ?? false;
  bool hasOnline() => _online != null;

  // "fronIdPic" field.
  String? _fronIdPic;
  String get fronIdPic => _fronIdPic ?? '';
  bool hasFronIdPic() => _fronIdPic != null;

  // "backIdPic" field.
  String? _backIdPic;
  String get backIdPic => _backIdPic ?? '';
  bool hasBackIdPic() => _backIdPic != null;

  // "driverProfilePic" field.
  String? _driverProfilePic;
  String get driverProfilePic => _driverProfilePic ?? '';
  bool hasDriverProfilePic() => _driverProfilePic != null;

  // "DriverAge" field.
  int? _driverAge;
  int get driverAge => _driverAge ?? 0;
  bool hasDriverAge() => _driverAge != null;

  // "driversLicensePic" field.
  String? _driversLicensePic;
  String get driversLicensePic => _driversLicensePic ?? '';
  bool hasDriversLicensePic() => _driversLicensePic != null;

  // "vehiclePic" field.
  String? _vehiclePic;
  String get vehiclePic => _vehiclePic ?? '';
  bool hasVehiclePic() => _vehiclePic != null;

  // "vehicleColour" field.
  String? _vehicleColour;
  String get vehicleColour => _vehicleColour ?? '';
  bool hasVehicleColour() => _vehicleColour != null;

  // "vehicleBrand" field.
  String? _vehicleBrand;
  String get vehicleBrand => _vehicleBrand ?? '';
  bool hasVehicleBrand() => _vehicleBrand != null;

  // "vehicle" field.
  String? _vehicle;
  String get vehicle => _vehicle ?? '';
  bool hasVehicle() => _vehicle != null;

  // "numberPlate" field.
  String? _numberPlate;
  String get numberPlate => _numberPlate ?? '';
  bool hasNumberPlate() => _numberPlate != null;

  // "IBAN" field.
  String? _iban;
  String get iban => _iban ?? '';
  bool hasIban() => _iban != null;

  // "onGoinOrder" field.
  bool? _onGoinOrder;
  bool get onGoinOrder => _onGoinOrder ?? false;
  bool hasOnGoinOrder() => _onGoinOrder != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _firstName = snapshotData['first_name'] as String?;
    _lastName = snapshotData['last_name'] as String?;
    _password = snapshotData['password'] as String?;
    _cart = getDataList(snapshotData['cart']);
    _cartMart = getDataList(snapshotData['cartMart']);
    _rawLocation = snapshotData['rawLocation'] as LatLng?;
    _userStreetAdress = snapshotData['userStreetAdress'] as String?;
    _userCityAdress = snapshotData['userCityAdress'] as String?;
    _dropOffOptions = snapshotData['dropOffOptions'] as String?;
    _deliveryInstructions = snapshotData['deliveryInstructions'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _acceptedTerms = snapshotData['acceptedTerms'] as bool?;
    _emailVerified = snapshotData['emailVerified'] as bool?;
    _phoneNumberVerified = snapshotData['phoneNumberVerified'] as bool?;
    _oGEmail = snapshotData['OGEmail'] as String?;
    _role = snapshotData['role'] as String?;
    _driverApproved = snapshotData['driverApproved'] as bool?;
    _companyDriver = snapshotData['companyDriver'] as bool?;
    _online = snapshotData['online'] as bool?;
    _fronIdPic = snapshotData['fronIdPic'] as String?;
    _backIdPic = snapshotData['backIdPic'] as String?;
    _driverProfilePic = snapshotData['driverProfilePic'] as String?;
    _driverAge = castToType<int>(snapshotData['DriverAge']);
    _driversLicensePic = snapshotData['driversLicensePic'] as String?;
    _vehiclePic = snapshotData['vehiclePic'] as String?;
    _vehicleColour = snapshotData['vehicleColour'] as String?;
    _vehicleBrand = snapshotData['vehicleBrand'] as String?;
    _vehicle = snapshotData['vehicle'] as String?;
    _numberPlate = snapshotData['numberPlate'] as String?;
    _iban = snapshotData['IBAN'] as String?;
    _onGoinOrder = snapshotData['onGoinOrder'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? displayName,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? firstName,
  String? lastName,
  String? password,
  LatLng? rawLocation,
  String? userStreetAdress,
  String? userCityAdress,
  String? dropOffOptions,
  String? deliveryInstructions,
  String? photoUrl,
  bool? acceptedTerms,
  bool? emailVerified,
  bool? phoneNumberVerified,
  String? oGEmail,
  String? role,
  bool? driverApproved,
  bool? companyDriver,
  bool? online,
  String? fronIdPic,
  String? backIdPic,
  String? driverProfilePic,
  int? driverAge,
  String? driversLicensePic,
  String? vehiclePic,
  String? vehicleColour,
  String? vehicleBrand,
  String? vehicle,
  String? numberPlate,
  String? iban,
  bool? onGoinOrder,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'first_name': firstName,
      'last_name': lastName,
      'password': password,
      'rawLocation': rawLocation,
      'userStreetAdress': userStreetAdress,
      'userCityAdress': userCityAdress,
      'dropOffOptions': dropOffOptions,
      'deliveryInstructions': deliveryInstructions,
      'photo_url': photoUrl,
      'acceptedTerms': acceptedTerms,
      'emailVerified': emailVerified,
      'phoneNumberVerified': phoneNumberVerified,
      'OGEmail': oGEmail,
      'role': role,
      'driverApproved': driverApproved,
      'companyDriver': companyDriver,
      'online': online,
      'fronIdPic': fronIdPic,
      'backIdPic': backIdPic,
      'driverProfilePic': driverProfilePic,
      'DriverAge': driverAge,
      'driversLicensePic': driversLicensePic,
      'vehiclePic': vehiclePic,
      'vehicleColour': vehicleColour,
      'vehicleBrand': vehicleBrand,
      'vehicle': vehicle,
      'numberPlate': numberPlate,
      'IBAN': iban,
      'onGoinOrder': onGoinOrder,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.firstName == e2?.firstName &&
        e1?.lastName == e2?.lastName &&
        e1?.password == e2?.password &&
        listEquality.equals(e1?.cart, e2?.cart) &&
        listEquality.equals(e1?.cartMart, e2?.cartMart) &&
        e1?.rawLocation == e2?.rawLocation &&
        e1?.userStreetAdress == e2?.userStreetAdress &&
        e1?.userCityAdress == e2?.userCityAdress &&
        e1?.dropOffOptions == e2?.dropOffOptions &&
        e1?.deliveryInstructions == e2?.deliveryInstructions &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.acceptedTerms == e2?.acceptedTerms &&
        e1?.emailVerified == e2?.emailVerified &&
        e1?.phoneNumberVerified == e2?.phoneNumberVerified &&
        e1?.oGEmail == e2?.oGEmail &&
        e1?.role == e2?.role &&
        e1?.driverApproved == e2?.driverApproved &&
        e1?.companyDriver == e2?.companyDriver &&
        e1?.online == e2?.online &&
        e1?.fronIdPic == e2?.fronIdPic &&
        e1?.backIdPic == e2?.backIdPic &&
        e1?.driverProfilePic == e2?.driverProfilePic &&
        e1?.driverAge == e2?.driverAge &&
        e1?.driversLicensePic == e2?.driversLicensePic &&
        e1?.vehiclePic == e2?.vehiclePic &&
        e1?.vehicleColour == e2?.vehicleColour &&
        e1?.vehicleBrand == e2?.vehicleBrand &&
        e1?.vehicle == e2?.vehicle &&
        e1?.numberPlate == e2?.numberPlate &&
        e1?.iban == e2?.iban &&
        e1?.onGoinOrder == e2?.onGoinOrder;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.firstName,
        e?.lastName,
        e?.password,
        e?.cart,
        e?.cartMart,
        e?.rawLocation,
        e?.userStreetAdress,
        e?.userCityAdress,
        e?.dropOffOptions,
        e?.deliveryInstructions,
        e?.photoUrl,
        e?.acceptedTerms,
        e?.emailVerified,
        e?.phoneNumberVerified,
        e?.oGEmail,
        e?.role,
        e?.driverApproved,
        e?.companyDriver,
        e?.online,
        e?.fronIdPic,
        e?.backIdPic,
        e?.driverProfilePic,
        e?.driverAge,
        e?.driversLicensePic,
        e?.vehiclePic,
        e?.vehicleColour,
        e?.vehicleBrand,
        e?.vehicle,
        e?.numberPlate,
        e?.iban,
        e?.onGoinOrder
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
