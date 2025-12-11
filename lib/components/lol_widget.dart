import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'lol_model.dart';
export 'lol_model.dart';

class LolWidget extends StatefulWidget {
  const LolWidget({super.key});

  @override
  State<LolWidget> createState() => _LolWidgetState();
}

class _LolWidgetState extends State<LolWidget> {
  late LolModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LolModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          title: Text(
            'Versão',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Gilroy',
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  fontSize: 17.0,
                  letterSpacing: 0.0,
                ),
          ),
          subtitle: Text(
            '1.0.0',
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Gilroy',
                  color: FlutterFlowTheme.of(context).accent3,
                  fontSize: 15.0,
                  letterSpacing: 0.0,
                ),
          ),
          tileColor: FlutterFlowTheme.of(context).primary,
          dense: false,
          contentPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
        ),
      ),
    );
  }
}
