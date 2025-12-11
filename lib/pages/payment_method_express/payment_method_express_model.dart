import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/header/header_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'payment_method_express_widget.dart' show PaymentMethodExpressWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaymentMethodExpressModel
    extends FlutterFlowModel<PaymentMethodExpressWidget> {
  ///  Local state fields for this page.

  List<String> productNames = [];
  void addToProductNames(String item) => productNames.add(item);
  void removeFromProductNames(String item) => productNames.remove(item);
  void removeAtIndexFromProductNames(int index) => productNames.removeAt(index);
  void insertAtIndexInProductNames(int index, String item) =>
      productNames.insert(index, item);
  void updateProductNamesAtIndex(int index, Function(String) updateFn) =>
      productNames[index] = updateFn(productNames[index]);

  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // Model for Navigator component.
  late NavigatorModel navigatorModel;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  CartRecord? readProductcartref;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? productsInCart;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  CartRecord? readmartProductcartref;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? martproductsInCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BasketSummaryRecord? readMe;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  OrdersRecord? newOrder;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? resCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? martCart;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? checkResCart;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    navigatorModel = createModel(context, () => NavigatorModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    navigatorModel.dispose();
  }
}
