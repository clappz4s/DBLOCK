import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/mart_custom_tip_amount_widget.dart';
import '/componnents/header/header_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'order_mart_rate_widget.dart' show OrderMartRateWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderMartRateModel extends FlutterFlowModel<OrderMartRateWidget> {
  ///  Local state fields for this page.

  bool? liked;

  String? driverFeedback;

  int? ratings;

  String? restaurantFeedback;

  String? lovedAboutRestaurant;

  bool? likedProduct;

  DocumentReference? martProductRef;

  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // Stores action output result for [Bottom Sheet - martCustomTipAmount] action in Container widget.
  double? customTipReturn;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
