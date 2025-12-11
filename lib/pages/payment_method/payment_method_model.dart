import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/divider/divider_widget.dart';
import '/componnents/header/header_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'payment_method_widget.dart' show PaymentMethodWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaymentMethodModel extends FlutterFlowModel<PaymentMethodWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // Model for Divider component.
  late DividerModel dividerModel;
  // Stores action output result for [Backend Call - Read Document] action in Container widget.
  CartRecord? readProductcartref;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<CartRecord>? productsInCart;
  // Stores action output result for [Backend Call - Read Document] action in Container widget.
  CartRecord? readmartProductcartref;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<CartRecord>? martproductsInCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  BasketSummaryRecord? readMe;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  OrdersRecord? newOrder;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<CartRecord>? resCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<CartRecord>? martCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<CartRecord>? checkResCart;
  // Model for Navigator component.
  late NavigatorModel navigatorModel;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    dividerModel = createModel(context, () => DividerModel());
    navigatorModel = createModel(context, () => NavigatorModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    dividerModel.dispose();
    navigatorModel.dispose();
  }
}
