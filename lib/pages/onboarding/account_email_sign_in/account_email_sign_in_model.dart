import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'account_email_sign_in_widget.dart' show AccountEmailSignInWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AccountEmailSignInModel
    extends FlutterFlowModel<AccountEmailSignInWidget> {
  ///  Local state fields for this page.

  String? emailOtpCode;

  ///  State fields for stateful widgets in this page.

  // State field(s) for EmailaddressTextField widget.
  FocusNode? emailaddressTextFieldFocusNode;
  TextEditingController? emailaddressTextFieldTextController;
  String? Function(BuildContext, String?)?
      emailaddressTextFieldTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in NextButton widget.
  List<UserRecord>? queryMatchedEmail;
  // Stores action output result for [Backend Call - API (EngageLabSendEmail)] action in NextButton widget.
  ApiCallResponse? sentEmail;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailaddressTextFieldFocusNode?.dispose();
    emailaddressTextFieldTextController?.dispose();
  }
}
