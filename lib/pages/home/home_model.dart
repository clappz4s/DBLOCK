import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/loading_widget.dart';
import '/componnents/nav_bar/nav_bar_widget.dart';
import '/componnents/nothing/nothing_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  bool? showSuccessfulDeliveryNoti;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Home widget.
  TrackingRecord? foundTrackingDoc;
  // Stores action output result for [Backend Call - API (DistanceMatrix)] action in Home widget.
  ApiCallResponse? distanceMatrixResponseMethod2;
  // Stores action output result for [Backend Call - API (DistanceMatrix)] action in Home widget.
  ApiCallResponse? distanceMatrixResponseMethod7;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 6000;
  int timerMilliseconds = 6000;
  String timerValue = StopWatchTimer.getDisplayTime(
    6000,
    hours: false,
    minute: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in acceptOrderContainer widget.
  TrackingRecord? foundTracking;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    timerController.dispose();
    navBarModel.dispose();
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
