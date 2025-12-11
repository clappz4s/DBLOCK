import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'restaurant_fee_order_fee_info_model.dart';
export 'restaurant_fee_order_fee_info_model.dart';

class RestaurantFeeOrderFeeInfoWidget extends StatefulWidget {
  const RestaurantFeeOrderFeeInfoWidget({
    super.key,
    required this.restaurantRef,
  });

  final DocumentReference? restaurantRef;

  @override
  State<RestaurantFeeOrderFeeInfoWidget> createState() =>
      _RestaurantFeeOrderFeeInfoWidgetState();
}

class _RestaurantFeeOrderFeeInfoWidgetState
    extends State<RestaurantFeeOrderFeeInfoWidget> {
  late RestaurantFeeOrderFeeInfoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RestaurantFeeOrderFeeInfoModel());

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
      child: StreamBuilder<List<RestaurantFeesRecord>>(
        stream: queryRestaurantFeesRecord(
          singleRecord: true,
        ),
        builder: (context, snapshot) {
          // Customize what your widget looks like when it's loading.
          if (!snapshot.hasData) {
            return Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            );
          }
          List<RestaurantFeesRecord> bottomSheetRestaurantFeesRecordList =
              snapshot.data!;
          final bottomSheetRestaurantFeesRecord =
              bottomSheetRestaurantFeesRecordList.isNotEmpty
                  ? bottomSheetRestaurantFeesRecordList.first
                  : null;

          return Container(
            width: double.infinity,
            height: 360.0,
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
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                  child: Text(
                    'O que está incluído nesta taxa?',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          fontFamily: 'Gilroy',
                          color: FlutterFlowTheme.of(context).primary,
                          fontSize: 20.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).greyG300,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: Stack(
                    children: [
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Text(
                            'Taxa de valor mínimo',
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .override(
                                  fontFamily: 'Gilroy',
                                  color: Color(0xFF0B0B0B),
                                  fontSize: 15.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 20.0, 16.0, 0.0),
                          child: Text(
                            'Para pedidos abaixo de ${formatNumber(
                              bottomSheetRestaurantFeesRecord
                                  ?.smallOrderThreshold,
                              formatType: FormatType.decimal,
                              decimalType: DecimalType.periodDecimal,
                            )} Kz',
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .override(
                                  fontFamily: 'Gilroy',
                                  color: Color(0xFF7C7C7C),
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: StreamBuilder<List<CartRecord>>(
                            stream: queryCartRecord(
                              queryBuilder: (cartRecord) => cartRecord
                                  .where(
                                    'restaurantRef',
                                    isEqualTo: widget!.restaurantRef,
                                  )
                                  .where(
                                    'userRef',
                                    isEqualTo: currentUserReference,
                                  ),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50.0,
                                    height: 50.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        FlutterFlowTheme.of(context).primary,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<CartRecord> textCartRecordList =
                                  snapshot.data!;

                              return Text(
                                '${formatNumber(
                                  functions.calculateRestaurantSmallOrderFee(
                                      functions.calculateSubtotal(
                                          textCartRecordList.toList(),
                                          widget!.restaurantRef!)!,
                                      bottomSheetRestaurantFeesRecord!
                                          .smallOrderThreshold,
                                      bottomSheetRestaurantFeesRecord!
                                          .smallOrderFee),
                                  formatType: FormatType.decimal,
                                  decimalType: DecimalType.periodDecimal,
                                )} Kz',
                                textAlign: TextAlign.end,
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      fontFamily: 'Gilroy',
                                      color: Color(0xFF0B0B0B),
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).greyG300,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: Stack(
                    children: [
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Text(
                            'Taxa de serviço',
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .override(
                                  fontFamily: 'Gilroy',
                                  color: Color(0xFF0B0B0B),
                                  fontSize: 15.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 90.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 20.0, 16.0, 0.0),
                                child: Text(
                                  'No JáChegou, cobramos uma taxa de serviço de ${bottomSheetRestaurantFeesRecord?.serviceFeePercent?.toString()}% sobre o valor do seu pedido no restaurante — com mínimo de ${formatNumber(
                                    bottomSheetRestaurantFeesRecord
                                        ?.serviceFeeMin,
                                    formatType: FormatType.decimal,
                                    decimalType: DecimalType.periodDecimal,
                                  )} Kz e máximo de ${formatNumber(
                                    bottomSheetRestaurantFeesRecord
                                        ?.serviceFeeMax,
                                    formatType: FormatType.decimal,
                                    decimalType: DecimalType.periodDecimal,
                                  )} Kz. Essa taxinha ajuda a manter o JáChegou a funcionar. Em fim, até foguete precisa de combustível pra voar.',
                                  textAlign: TextAlign.justify,
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        fontFamily: 'Gilroy',
                                        color: Color(0xFF7C7C7C),
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: StreamBuilder<List<CartRecord>>(
                            stream: queryCartRecord(
                              queryBuilder: (cartRecord) => cartRecord
                                  .where(
                                    'restaurantRef',
                                    isEqualTo: widget!.restaurantRef,
                                  )
                                  .where(
                                    'userRef',
                                    isEqualTo: currentUserReference,
                                  ),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50.0,
                                    height: 50.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        FlutterFlowTheme.of(context).primary,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<CartRecord> textCartRecordList =
                                  snapshot.data!;

                              return Text(
                                '${formatNumber(
                                  functions.calculateRestaurantServiceFee(
                                      functions.calculateSubtotal(
                                          textCartRecordList.toList(),
                                          widget!.restaurantRef!)!,
                                      bottomSheetRestaurantFeesRecord!
                                          .serviceFeeMin,
                                      bottomSheetRestaurantFeesRecord!
                                          .serviceFeeMax,
                                      bottomSheetRestaurantFeesRecord!
                                          .serviceFeePercent),
                                  formatType: FormatType.decimal,
                                  decimalType: DecimalType.periodDecimal,
                                )} Kz',
                                textAlign: TextAlign.end,
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      fontFamily: 'Gilroy',
                                      color: Color(0xFF0B0B0B),
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      // closeBottomSheet
                      Navigator.pop(context);
                    },
                    text: 'Está bem',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.lexendDeca(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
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
          );
        },
      ),
    );
  }
}
