import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'account_i_b_a_n_widget.dart' show AccountIBANWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AccountIBANModel extends FlutterFlowModel<AccountIBANWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for IBANTextField widget.
  FocusNode? iBANTextFieldFocusNode;
  TextEditingController? iBANTextFieldTextController;
  String? Function(BuildContext, String?)? iBANTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    iBANTextFieldFocusNode?.dispose();
    iBANTextFieldTextController?.dispose();
  }
}
