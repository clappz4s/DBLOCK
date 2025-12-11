import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/header_icon_plus/header_icon_plus_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'order_options_widget.dart' show OrderOptionsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderOptionsModel extends FlutterFlowModel<OrderOptionsWidget> {
  ///  Local state fields for this page.

  double? finalPrice = 0.0;

  List<DocumentReference> addOn = [];
  void addToAddOn(DocumentReference item) => addOn.add(item);
  void removeFromAddOn(DocumentReference item) => addOn.remove(item);
  void removeAtIndexFromAddOn(int index) => addOn.removeAt(index);
  void insertAtIndexInAddOn(int index, DocumentReference item) =>
      addOn.insert(index, item);
  void updateAddOnAtIndex(int index, Function(DocumentReference) updateFn) =>
      addOn[index] = updateFn(addOn[index]);

  List<DocumentReference> options = [];
  void addToOptions(DocumentReference item) => options.add(item);
  void removeFromOptions(DocumentReference item) => options.remove(item);
  void removeAtIndexFromOptions(int index) => options.removeAt(index);
  void insertAtIndexInOptions(int index, DocumentReference item) =>
      options.insert(index, item);
  void updateOptionsAtIndex(int index, Function(DocumentReference) updateFn) =>
      options[index] = updateFn(options[index]);

  List<DocumentReference> fBW = [];
  void addToFBW(DocumentReference item) => fBW.add(item);
  void removeFromFBW(DocumentReference item) => fBW.remove(item);
  void removeAtIndexFromFBW(int index) => fBW.removeAt(index);
  void insertAtIndexInFBW(int index, DocumentReference item) =>
      fBW.insert(index, item);
  void updateFBWAtIndex(int index, Function(DocumentReference) updateFn) =>
      fBW[index] = updateFn(fBW[index]);

  int quantityCount = 1;

  double? totalPrice = 0.0;

  String? instructions;

  int stockFilter = 0;

  bool showAddToCartButton = false;

  double? originalFinalPriceVariable;

  ///  State fields for stateful widgets in this page.

  // State field(s) for CheckboxListTile widget.
  Map<OptionsRecord, bool> checkboxListTileValueMap1 = {};
  List<OptionsRecord> get checkboxListTileCheckedItems1 =>
      checkboxListTileValueMap1.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // State field(s) for CheckboxListTile widget.
  Map<AddOnsRecord, bool> checkboxListTileValueMap2 = {};
  List<AddOnsRecord> get checkboxListTileCheckedItems2 =>
      checkboxListTileValueMap2.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // State field(s) for CountController widget.
  int? countControllerValue;
  // State field(s) for CheckboxListTile widget.
  Map<FrequentlyBoughtWithRecord, bool> checkboxListTileValueMap3 = {};
  List<FrequentlyBoughtWithRecord> get checkboxListTileCheckedItems3 =>
      checkboxListTileValueMap3.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  // Model for Navigator component.
  late NavigatorModel navigatorModel;
  // Stores action output result for [Firestore Query - Query a collection] action in UpdateCartButton widget.
  CartRecord? updateRef;
  // Stores action output result for [Firestore Query - Query a collection] action in AddToCartButton widget.
  List<CartRecord>? crt;
  // Stores action output result for [Backend Call - Read Document] action in AddToCartButton widget.
  CartRecord? checkorderMode;
  // Stores action output result for [Firestore Query - Query a collection] action in AddToCartButton widget.
  List<BasketSummaryRecord>? bSQ;
  // Stores action output result for [Backend Call - Create Document] action in AddToCartButton widget.
  BasketSummaryRecord? rCBS;
  // Stores action output result for [Backend Call - Create Document] action in AddToCartButton widget.
  CartRecord? docCreated;
  // Stores action output result for [Firestore Query - Query a collection] action in AddToCartButton widget.
  BasketSummaryRecord? basketSummaryQuery;
  // Stores action output result for [Backend Call - Create Document] action in AddToCartButton widget.
  BasketSummaryRecord? restaurantCreatedBasketSummary;
  // Model for HeaderIconPlus component.
  late HeaderIconPlusModel headerIconPlusModel;

  @override
  void initState(BuildContext context) {
    navigatorModel = createModel(context, () => NavigatorModel());
    headerIconPlusModel = createModel(context, () => HeaderIconPlusModel());
  }

  @override
  void dispose() {
    navigatorModel.dispose();
    headerIconPlusModel.dispose();
  }
}
