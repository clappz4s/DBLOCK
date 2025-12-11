import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'driver_account_requirements_widget.dart'
    show DriverAccountRequirementsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DriverAccountRequirementsModel
    extends FlutterFlowModel<DriverAccountRequirementsWidget> {
  ///  Local state fields for this page.

  bool? companyDriver;

  String? vehicle;

  ///  State fields for stateful widgets in this page.

  // State field(s) for passwordTextField widget.
  FocusNode? passwordTextFieldFocusNode;
  TextEditingController? passwordTextFieldTextController;
  String? Function(BuildContext, String?)?
      passwordTextFieldTextControllerValidator;
  // State field(s) for plateNumberTextField widget.
  FocusNode? plateNumberTextFieldFocusNode;
  TextEditingController? plateNumberTextFieldTextController;
  String? Function(BuildContext, String?)?
      plateNumberTextFieldTextControllerValidator;
  // State field(s) for vehicleBrandTextField widget.
  FocusNode? vehicleBrandTextFieldFocusNode;
  TextEditingController? vehicleBrandTextFieldTextController;
  String? Function(BuildContext, String?)?
      vehicleBrandTextFieldTextControllerValidator;
  // State field(s) for vehicleColourTextField widget.
  FocusNode? vehicleColourTextFieldFocusNode;
  TextEditingController? vehicleColourTextFieldTextController;
  String? Function(BuildContext, String?)?
      vehicleColourTextFieldTextControllerValidator;
  bool isDataUploading_uploadDriverLicensePic = false;
  FFUploadedFile uploadedLocalFile_uploadDriverLicensePic =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDriverLicensePic = '';

  bool isDataUploading_uploadDriverVehiclePic = false;
  FFUploadedFile uploadedLocalFile_uploadDriverVehiclePic =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDriverVehiclePic = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    passwordTextFieldFocusNode?.dispose();
    passwordTextFieldTextController?.dispose();

    plateNumberTextFieldFocusNode?.dispose();
    plateNumberTextFieldTextController?.dispose();

    vehicleBrandTextFieldFocusNode?.dispose();
    vehicleBrandTextFieldTextController?.dispose();

    vehicleColourTextFieldFocusNode?.dispose();
    vehicleColourTextFieldTextController?.dispose();
  }
}
