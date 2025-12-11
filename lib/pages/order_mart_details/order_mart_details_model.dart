import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/header/header_widget.dart';
import '/componnents/nav_bar/nav_bar_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/componnents/order_details_items/order_details_items_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'order_mart_details_widget.dart' show OrderMartDetailsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderMartDetailsModel extends FlutterFlowModel<OrderMartDetailsWidget> {
  ///  Local state fields for this page.

  String currentPage = 'All';

  int? cartCount;

  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // Model for OrderDetailsItems component.
  late OrderDetailsItemsModel orderDetailsItemsModel;
  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for Navigator component.
  late NavigatorModel navigatorModel;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    orderDetailsItemsModel =
        createModel(context, () => OrderDetailsItemsModel());
    navBarModel = createModel(context, () => NavBarModel());
    navigatorModel = createModel(context, () => NavigatorModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    orderDetailsItemsModel.dispose();
    navBarModel.dispose();
    navigatorModel.dispose();
  }
}
