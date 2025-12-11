import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/clear_basket_bottom_sheet_mart_widget.dart';
import '/components/clear_basket_bottom_sheet_widget.dart';
import '/componnents/empty_card/empty_card_widget.dart';
import '/componnents/loading_animation/loading_animation_widget.dart';
import '/componnents/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'baskets_widget.dart' show BasketsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BasketsModel extends FlutterFlowModel<BasketsWidget> {
  ///  Local state fields for this page.

  String currentPage = 'All';

  bool showEmptyCart = true;

  ///  State fields for stateful widgets in this page.

  // Model for EmptyCart.
  late EmptyCardModel emptyCartModel;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    emptyCartModel = createModel(context, () => EmptyCardModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    emptyCartModel.dispose();
    navBarModel.dispose();
  }
}
