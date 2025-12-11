import '/componnents/header/header_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'account_promotions_widget.dart' show AccountPromotionsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AccountPromotionsModel extends FlutterFlowModel<AccountPromotionsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // State field(s) for EnterpromocodeTextField widget.
  FocusNode? enterpromocodeTextFieldFocusNode;
  TextEditingController? enterpromocodeTextFieldTextController;
  String? Function(BuildContext, String?)?
      enterpromocodeTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    enterpromocodeTextFieldFocusNode?.dispose();
    enterpromocodeTextFieldTextController?.dispose();
  }
}
