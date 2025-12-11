import '/componnents/divider/divider_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'store_info4_modal_mart_widget.dart' show StoreInfo4ModalMartWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreInfo4ModalMartModel
    extends FlutterFlowModel<StoreInfo4ModalMartWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Divider component.
  late DividerModel dividerModel;

  @override
  void initState(BuildContext context) {
    dividerModel = createModel(context, () => DividerModel());
  }

  @override
  void dispose() {
    dividerModel.dispose();
  }
}
