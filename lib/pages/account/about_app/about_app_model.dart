import '/components/lol_widget.dart';
import '/componnents/header/header_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'about_app_widget.dart' show AboutAppWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AboutAppModel extends FlutterFlowModel<AboutAppWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for lol component.
  late LolModel lolModel;
  // Model for Header component.
  late HeaderModel headerModel;

  @override
  void initState(BuildContext context) {
    lolModel = createModel(context, () => LolModel());
    headerModel = createModel(context, () => HeaderModel());
  }

  @override
  void dispose() {
    lolModel.dispose();
    headerModel.dispose();
  }
}
