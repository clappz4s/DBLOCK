import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'clear_basket_bottom_sheet_mart_model.dart';
export 'clear_basket_bottom_sheet_mart_model.dart';

class ClearBasketBottomSheetMartWidget extends StatefulWidget {
  const ClearBasketBottomSheetMartWidget({
    super.key,
    required this.basketSummary,
    required this.martRef,
  });

  final DocumentReference? basketSummary;
  final DocumentReference? martRef;

  @override
  State<ClearBasketBottomSheetMartWidget> createState() =>
      _ClearBasketBottomSheetMartWidgetState();
}

class _ClearBasketBottomSheetMartWidgetState
    extends State<ClearBasketBottomSheetMartWidget> {
  late ClearBasketBottomSheetMartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ClearBasketBottomSheetMartModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        height: 100.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 5.0,
              color: Color(0x3B1D2429),
              offset: Offset(
                0.0,
                -3.0,
              ),
            )
          ],
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(16.0),
            topRight: Radius.circular(16.0),
          ),
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 120.0, 0.0),
                child: FFButtonWidget(
                  onPressed: () async {
                    // deleteBaketSummary
                    await widget!.basketSummary!.delete();
                    // cartMartQueryCollection
                    _model.deleteCartMart = await queryCartRecordOnce(
                      queryBuilder: (cartRecord) => cartRecord
                          .where(
                            'userRef',
                            isEqualTo: currentUserReference,
                          )
                          .where(
                            'martRef',
                            isEqualTo: widget!.martRef,
                          ),
                    );
                    for (int loop1Index = 0;
                        loop1Index < _model.deleteCartMart!.length;
                        loop1Index++) {
                      final currentLoop1Item =
                          _model.deleteCartMart![loop1Index];
                      await currentLoop1Item.reference.delete();
                    }
                    // closeBottomSheet
                    Navigator.pop(context);

                    safeSetState(() {});
                  },
                  text: 'Carrinho vazio, ya!',
                  icon: FaIcon(
                    FontAwesomeIcons.trash,
                    size: 20.0,
                  ),
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconColor: FlutterFlowTheme.of(context).primary,
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.lexendDeca(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primary,
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 0.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
