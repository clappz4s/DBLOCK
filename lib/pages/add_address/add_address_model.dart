import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/componnents/divider/divider_widget.dart';
import '/componnents/loading_animation/loading_animation_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'add_address_widget.dart' show AddAddressWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';

class AddAddressModel extends FlutterFlowModel<AddAddressWidget> {
  ///  Local state fields for this page.

  List<dynamic> autocompleteResults = [];
  void addToAutocompleteResults(dynamic item) => autocompleteResults.add(item);
  void removeFromAutocompleteResults(dynamic item) =>
      autocompleteResults.remove(item);
  void removeAtIndexFromAutocompleteResults(int index) =>
      autocompleteResults.removeAt(index);
  void insertAtIndexInAutocompleteResults(int index, dynamic item) =>
      autocompleteResults.insert(index, item);
  void updateAutocompleteResultsAtIndex(
          int index, Function(dynamic) updateFn) =>
      autocompleteResults[index] = updateFn(autocompleteResults[index]);

  LatLng? rawSelectedLocation;

  String? placeid;

  bool canSave = false;

  String? selectedStreetVariable;

  String? selectedCityVariable;

  ///  State fields for stateful widgets in this page.

  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for userAddressTextField widget.
  FocusNode? userAddressTextFieldFocusNode;
  TextEditingController? userAddressTextFieldTextController;
  String? Function(BuildContext, String?)?
      userAddressTextFieldTextControllerValidator;
  // Stores action output result for [Backend Call - API (Place Autocomplete)] action in userAddressTextField widget.
  ApiCallResponse? apiResult62z;
  // Model for Divider component.
  late DividerModel dividerModel;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for AddinstructionsTextField widget.
  FocusNode? addinstructionsTextFieldFocusNode;
  TextEditingController? addinstructionsTextFieldTextController;
  String? Function(BuildContext, String?)?
      addinstructionsTextFieldTextControllerValidator;
  // Stores action output result for [Backend Call - API (convertPlaceIdToLatLng)] action in DropdownBackgroundContainer widget.
  ApiCallResponse? apiResulte3x;
  // Stores action output result for [Backend Call - API (ReverseGeocode)] action in DropdownBackgroundContainer widget.
  ApiCallResponse? freshie;

  @override
  void initState(BuildContext context) {
    dividerModel = createModel(context, () => DividerModel());
  }

  @override
  void dispose() {
    userAddressTextFieldFocusNode?.dispose();
    userAddressTextFieldTextController?.dispose();

    dividerModel.dispose();
    addinstructionsTextFieldFocusNode?.dispose();
    addinstructionsTextFieldTextController?.dispose();
  }
}
