import '/componnents/header/header_widget.dart';
import '/componnents/restaurant_card/restaurant_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'restaurant_awards_widget.dart' show RestaurantAwardsWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RestaurantAwardsModel extends FlutterFlowModel<RestaurantAwardsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Header component.
  late HeaderModel headerModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for RestaurantCard component.
  late RestaurantCardModel restaurantCardModel1;
  // Model for RestaurantCard component.
  late RestaurantCardModel restaurantCardModel2;
  // Model for RestaurantCard component.
  late RestaurantCardModel restaurantCardModel3;
  // Model for RestaurantCard component.
  late RestaurantCardModel restaurantCardModel4;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    restaurantCardModel1 = createModel(context, () => RestaurantCardModel());
    restaurantCardModel2 = createModel(context, () => RestaurantCardModel());
    restaurantCardModel3 = createModel(context, () => RestaurantCardModel());
    restaurantCardModel4 = createModel(context, () => RestaurantCardModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    tabBarController?.dispose();
    restaurantCardModel1.dispose();
    restaurantCardModel2.dispose();
    restaurantCardModel3.dispose();
    restaurantCardModel4.dispose();
  }
}
