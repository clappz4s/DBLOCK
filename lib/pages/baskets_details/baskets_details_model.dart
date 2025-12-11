import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/delivery_fee_info_widget.dart';
import '/components/restaurant_fee_order_fee_info_widget.dart';
import '/componnents/header_icon_plus/header_icon_plus_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'baskets_details_widget.dart' show BasketsDetailsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BasketsDetailsModel extends FlutterFlowModel<BasketsDetailsWidget> {
  ///  Local state fields for this page.

  String currentPage = 'All';

  int? totalitemsVariable;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in BasketsDetails widget.
  List<BasketSummaryRecord>? set;
  // Model for HeaderIconPlus component.
  late HeaderIconPlusModel headerIconPlusModel;
  List<CartRecord>? cartItemsListViewPreviousSnapshot;
  // Stores action output result for [Firestore Query - Query a collection] action in TrashContainer widget.
  BasketSummaryRecord? dd;
  // Stores action output result for [Firestore Query - Query a collection] action in AddContainer widget.
  CartRecord? updateReff;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<OrdersRecord>? check;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CartRecord>? cartRef;

  @override
  void initState(BuildContext context) {
    headerIconPlusModel = createModel(context, () => HeaderIconPlusModel());
  }

  @override
  void dispose() {
    headerIconPlusModel.dispose();
  }
}
