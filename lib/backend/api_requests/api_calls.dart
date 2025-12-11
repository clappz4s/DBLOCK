import 'dart:convert';
import 'dart:typed_data';
import '../cloud_functions/cloud_functions.dart';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'DistanceMatrix';

class ReverseGeocodeCall {
  static Future<ApiCallResponse> call({
    String? apiKey = 'AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM',
    String? latlng = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ReverseGeocode',
      apiUrl:
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=${latlng}&key=${apiKey}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? streetName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.results[0].address_components[?(@.types[0]=="route")].long_name
''',
      ));
  static String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.results[0].address_components[?(@.types[0]=="locality")].long_name
''',
      ));
}

class PlaceAutocompleteCall {
  static Future<ApiCallResponse> call({
    String? input = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Place Autocomplete',
      apiUrl: 'https://maps.googleapis.com/maps/api/place/autocomplete/json',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'key': "AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM",
        'components': "country:AO",
        'input': input,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? predictions(dynamic response) => getJsonField(
        response,
        r'''$.predictions''',
        true,
      ) as List?;
  static List<String>? mainText(dynamic response) => (getJsonField(
        response,
        r'''$.predictions[:].structured_formatting.main_text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? secondaryText(dynamic response) => (getJsonField(
        response,
        r'''$.predictions[:].structured_formatting.secondary_text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? placeId(dynamic response) => (getJsonField(
        response,
        r'''$.predictions[:].place_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ConvertPlaceIdToLatLngCall {
  static Future<ApiCallResponse> call({
    String? placeid = '',
    String? key = 'AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'convertPlaceIdToLatLng',
      apiUrl:
          'https://maps.googleapis.com/maps/api/place/details/json?place_id=${placeid}&key=${key}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic? latLng(dynamic response) => getJsonField(
        response,
        r'''$.result.geometry.viewport.northeast''',
      );
  static double? lat(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.result.geometry.viewport.northeast.lat''',
      ));
  static double? lng(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.result.geometry.viewport.northeast.lng''',
      ));
}

class GetOpenClosingTimeInfoCall {
  static Future<ApiCallResponse> call({
    String? placeid = '',
    String? key = 'AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetOpenClosingTimeInfo',
      apiUrl:
          'https://maps.googleapis.com/maps/api/place/details/json?place_id=${placeid}&key=${key}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? openNow(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.result.current_opening_hours.open_now''',
      ));
}

class QueryAlgoliaCall {
  static Future<ApiCallResponse> call({
    double? lat,
    double? lng,
    String? filterQuery = '',
    int? page,
    int? hitsPerPage,
    String? searchTerm = '',
    String? indexName = '',
    double? locationRadius,
  }) async {
    final ffApiRequestBody = '''
{
"page": ${page},
  "hitsPerPage": ${hitsPerPage},
  "latitude": ${lat},
  "longitude": ${lng},
  "radiusInMeters": ${locationRadius},
"searchTerm": "${escapeStringForJson(searchTerm)}",
  "query": "${escapeStringForJson(filterQuery)}",
  "indexName": "${escapeStringForJson(indexName)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'QueryAlgolia',
      apiUrl:
          'https://europe-west1-jachegou-a9846.cloudfunctions.net/ext-firestore-algolia-search-executeFullIndexOperation',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PreludeSendOTPCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "target": {
    "type": "phone_number",
    "value": "${escapeStringForJson(phoneNumber)}"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PreludeSendOTP',
      apiUrl: 'https://api.prelude.dev/v2/verification',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer sk_6NYdVRefJFPGRe9Is89tsseOB34KZDGO',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class PreludeVerifyOTPCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? otpCode = '',
  }) async {
    final ffApiRequestBody = '''
{
  "target": {
    "type": "phone_number",
    "value": "${escapeStringForJson(phoneNumber)}"
  },
  "code": "${escapeStringForJson(otpCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PreludeVerifyOTP ',
      apiUrl: 'https://api.prelude.dev/v2/verification/check',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer sk_6NYdVRefJFPGRe9Is89tsseOB34KZDGO',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class UniMatrixSendOTPCall {
  static Future<ApiCallResponse> call({
    String? apiKey = 'Mo9LXZ57Szh17AoHcQRrPH',
    String? phoneNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${escapeStringForJson(phoneNumber)}",
  "ttl": 300
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UniMatrixSendOTP',
      apiUrl: 'https://api.unimtx.com/?action=otp.send&accessKeyId=${apiKey}',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class UniMatrixVerifyOTPCall {
  static Future<ApiCallResponse> call({
    String? apiKey = 'Mo9LXZ57Szh17AoHcQRrPH',
    String? phoneNumber = '',
    String? otpCode = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to": "${escapeStringForJson(phoneNumber)}",
  "code": "${escapeStringForJson(otpCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UniMatrixVerifyOTP',
      apiUrl: 'https://api.unimtx.com/?action=otp.verify&accessKeyId=${apiKey}',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? pinCodeStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.data.valid''',
      ));
}

class EngageLabSendEmailCall {
  static Future<ApiCallResponse> call({
    String? emailAdress = '',
    String? fourDigitsCode = '',
    String? accountFirstName = '',
  }) async {
    final ffApiRequestBody = '''
{
  "from": "support@mail.engagelab.com",
  "to": [
    "${escapeStringForJson(emailAdress)}"
  ],
  "body": {
    "subject": "O teu código de verificação JáChegou",
    "content": {
      "html": "Olá ${escapeStringForJson(accountFirstName)},<br><br>Para concluíres o teu login na conta JáChegou, introduz o seguinte código de verificação:<br><br><strong>${escapeStringForJson(fourDigitsCode)}</strong><br><br><strong>Não partilhes este código com ninguém.</strong><br>O nosso suporte nunca te irá pedir este código — mantém-no seguro.<br><br>Obrigado por usares o JáChegou!<br><br><em>— Equipa JáChegou</em>"
    }
  }
}
''';
    return ApiManager.instance.makeApiCall(
      callName: 'EngageLabSendEmail',
      apiUrl: 'https://email.api.engagelab.cc/v1/mail/send',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Basic U2VuZEVtYWlsUzphMDRmZDFlMTc5OTJmZGMwZGEzMjQwMTZjZmYyNDQzYw==',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EngageLabSendSMSCall {
  static Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? fourDigitsCode = '',
  }) async {
    final ffApiRequestBody = '''
{
  "to_ids": [
    "${escapeStringForJson(phoneNumber)}"
  ],
  "plan_name": "JáChegou",
  "template": {
    "id": 1975496876903968768,
    "language": "en",
    "params": {
      "content": "Verification code: ${escapeStringForJson(fourDigitsCode)}."
    }
  },
  "source": 1
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EngageLabSendSMS',
      apiUrl: 'https://smsapi.engagelab.cc/v1/messages',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Basic ZDNpZWQxNGFvOWhiNWduZzpteTR1dHJ5MXJ4dDd0MGoyNmVha2J2bmY=',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DistanceMatrixCall {
  static Future<ApiCallResponse> call({
    String? destination = '',
    String? origin = '',
  }) async {
    final response = await makeCloudCall(
      _kPrivateApiFunctionName,
      {
        'callName': 'DistanceMatrixCall',
        'variables': {
          'destination': destination,
          'origin': origin,
        },
      },
    );
    return ApiCallResponse.fromCloudCallResponse(response);
  }

  static String? distance(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.rows[:].elements[:].distance.text''',
      ));
  static String? duration(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.rows[:].elements[:].duration.text''',
      ));
}

class DirectionsCall {
  static Future<ApiCallResponse> call({
    String? origin = '',
    String? destination = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Directions',
      apiUrl:
          'https://us-central1-jachegou-a9846.cloudfunctions.net/directionsAPIHTTP',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'origin': origin,
        'destination': destination,
        'key': "AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? encodedPolyline(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.encodedPolyline''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
