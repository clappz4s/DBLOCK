import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/header_icon_plus/header_icon_plus_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'order_options_model.dart';
export 'order_options_model.dart';

class OrderOptionsWidget extends StatefulWidget {
  const OrderOptionsWidget({
    super.key,
    this.poductRef,
    this.restaurantRef,
    required this.price,
    required this.selectedMode,
  });

  final DocumentReference? poductRef;
  final DocumentReference? restaurantRef;
  final double? price;
  final String? selectedMode;

  static String routeName = 'OrderOptions';
  static String routePath = '/orderOptions';

  @override
  State<OrderOptionsWidget> createState() => _OrderOptionsWidgetState();
}

class _OrderOptionsWidgetState extends State<OrderOptionsWidget> {
  late OrderOptionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrderOptionsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.totalPrice = widget!.price;
      _model.finalPrice = widget!.price;
      _model.originalFinalPriceVariable = widget!.price;
      safeSetState(() {});
      if (FFAppState().cartTotalPrice != null ? true : false) {
        FFAppState().cartTotalPrice = widget!.price!;
        safeSetState(() {});
        return;
      } else {
        return;
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<CartRecord>>(
      stream: queryCartRecord(
        queryBuilder: (cartRecord) => cartRecord
            .where(
              'product',
              isEqualTo: widget!.poductRef,
            )
            .where(
              'userRef',
              isEqualTo: currentUserReference,
            ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<CartRecord> orderOptionsCartRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      StreamBuilder<List<OptionsRecord>>(
                        stream: queryOptionsRecord(
                          queryBuilder: (optionsRecord) => optionsRecord.where(
                            'productRef',
                            isEqualTo: widget!.poductRef,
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
                          List<OptionsRecord> containerOptionsRecordList =
                              snapshot.data!;

                          return Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Stack(
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  child: StreamBuilder<
                                                      ProductsRecord>(
                                                    stream: ProductsRecord
                                                        .getDocument(
                                                            widget!.poductRef!),
                                                    builder:
                                                        (context, snapshot) {
                                                      // Customize what your widget looks like when it's loading.
                                                      if (!snapshot.hasData) {
                                                        return Center(
                                                          child: SizedBox(
                                                            width: 50.0,
                                                            height: 50.0,
                                                            child:
                                                                CircularProgressIndicator(
                                                              valueColor:
                                                                  AlwaysStoppedAnimation<
                                                                      Color>(
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      final rowProductsRecord =
                                                          snapshot.data!;

                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              rowProductsRecord
                                                                  .pName,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gilroy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    fontSize:
                                                                        24.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  child: StreamBuilder<
                                                      ProductsRecord>(
                                                    stream: ProductsRecord
                                                        .getDocument(
                                                            widget!.poductRef!),
                                                    builder:
                                                        (context, snapshot) {
                                                      // Customize what your widget looks like when it's loading.
                                                      if (!snapshot.hasData) {
                                                        return Center(
                                                          child: SizedBox(
                                                            width: 50.0,
                                                            height: 50.0,
                                                            child:
                                                                CircularProgressIndicator(
                                                              valueColor:
                                                                  AlwaysStoppedAnimation<
                                                                      Color>(
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      final rowProductsRecord =
                                                          snapshot.data!;

                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              '${formatNumber(
                                                                rowProductsRecord
                                                                    .pOriginalPrice,
                                                                formatType:
                                                                    FormatType
                                                                        .decimal,
                                                                decimalType:
                                                                    DecimalType
                                                                        .periodDecimal,
                                                              )} Kz',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gilroy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .inkLight,
                                                                    fontSize:
                                                                        24.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  child: StreamBuilder<
                                                      ProductsRecord>(
                                                    stream: ProductsRecord
                                                        .getDocument(
                                                            widget!.poductRef!),
                                                    builder:
                                                        (context, snapshot) {
                                                      // Customize what your widget looks like when it's loading.
                                                      if (!snapshot.hasData) {
                                                        return Center(
                                                          child: SizedBox(
                                                            width: 50.0,
                                                            height: 50.0,
                                                            child:
                                                                CircularProgressIndicator(
                                                              valueColor:
                                                                  AlwaysStoppedAnimation<
                                                                      Color>(
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      final rowProductsRecord =
                                                          snapshot.data!;

                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              rowProductsRecord
                                                                  .pDesc,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyLarge
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gilroy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .inkLight,
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ],
                                        ),
                                        StreamBuilder<ProductsRecord>(
                                          stream: ProductsRecord.getDocument(
                                              widget!.poductRef!),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final columnProductsRecord =
                                                snapshot.data!;

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                if (columnProductsRecord
                                                        .pHasOptions ==
                                                    true)
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Flexible(
                                                                  child: Text(
                                                                    'Escolhe a Sua Bebida',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Gilroy',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          fontSize:
                                                                              21.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: StreamBuilder<
                                                              List<
                                                                  OptionsRecord>>(
                                                            stream:
                                                                queryOptionsRecord(
                                                              queryBuilder:
                                                                  (optionsRecord) =>
                                                                      optionsRecord
                                                                          .where(
                                                                            'productRef',
                                                                            isEqualTo:
                                                                                widget!.poductRef,
                                                                          )
                                                                          .where(
                                                                            'restaurantRef',
                                                                            isEqualTo:
                                                                                widget!.restaurantRef,
                                                                          )
                                                                          .where(
                                                                            'o_stock',
                                                                            isGreaterThan:
                                                                                _model.stockFilter,
                                                                          )
                                                                          .where(
                                                                            'isAvailable',
                                                                            isEqualTo:
                                                                                true,
                                                                          ),
                                                            ),
                                                            builder: (context,
                                                                snapshot) {
                                                              // Customize what your widget looks like when it's loading.
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 50.0,
                                                                    height:
                                                                        50.0,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<
                                                                              Color>(
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                              List<OptionsRecord>
                                                                  wrapOptionsRecordList =
                                                                  snapshot
                                                                      .data!;

                                                              return Wrap(
                                                                spacing: 0.0,
                                                                runSpacing: 0.0,
                                                                alignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    WrapCrossAlignment
                                                                        .start,
                                                                direction: Axis
                                                                    .horizontal,
                                                                runAlignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                verticalDirection:
                                                                    VerticalDirection
                                                                        .down,
                                                                clipBehavior:
                                                                    Clip.none,
                                                                children: List.generate(
                                                                    wrapOptionsRecordList
                                                                        .length,
                                                                    (wrapIndex) {
                                                                  final wrapOptionsRecord =
                                                                      wrapOptionsRecordList[
                                                                          wrapIndex];
                                                                  return Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    child:
                                                                        Theme(
                                                                      data:
                                                                          ThemeData(
                                                                        checkboxTheme:
                                                                            CheckboxThemeData(
                                                                          visualDensity:
                                                                              VisualDensity.compact,
                                                                          materialTapTargetSize:
                                                                              MaterialTapTargetSize.shrinkWrap,
                                                                          shape:
                                                                              RoundedRectangleBorder(
                                                                            borderRadius:
                                                                                BorderRadius.circular(25),
                                                                          ),
                                                                        ),
                                                                        unselectedWidgetColor:
                                                                            FlutterFlowTheme.of(context).greyG500,
                                                                      ),
                                                                      child:
                                                                          CheckboxListTile(
                                                                        value: _model.checkboxListTileValueMap1[wrapOptionsRecord] ??=
                                                                            false,
                                                                        onChanged:
                                                                            (newValue) async {
                                                                          safeSetState(() =>
                                                                              _model.checkboxListTileValueMap1[wrapOptionsRecord] = newValue!);
                                                                          if (newValue!) {
                                                                            _model.addToOptions(wrapOptionsRecord.reference);
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + wrapOptionsRecord.oPrice;
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + wrapOptionsRecord.oPrice;
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                _model.totalPrice! + wrapOptionsRecord.oPrice;
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + wrapOptionsRecord.oPrice;
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                          } else {
                                                                            _model.removeFromOptions(wrapOptionsRecord.reference);
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + functions.negativePrice(wrapOptionsRecord.oPrice);
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + functions.negativePrice(wrapOptionsRecord.oPrice);
                                                                            safeSetState(() {});
                                                                            // totalPriceUpdate
                                                                            _model.totalPrice =
                                                                                _model.totalPrice! + functions.negativePrice(wrapOptionsRecord.oPrice);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + functions.negativePrice(wrapOptionsRecord.oPrice);
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                          }
                                                                        },
                                                                        title:
                                                                            Text(
                                                                          wrapOptionsRecord
                                                                              .oName,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        subtitle:
                                                                            Text(
                                                                          '${formatNumber(
                                                                            wrapOptionsRecord.oPrice,
                                                                            formatType:
                                                                                FormatType.decimal,
                                                                            decimalType:
                                                                                DecimalType.periodDecimal,
                                                                          )} Kz',
                                                                          textAlign:
                                                                              TextAlign.start,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        activeColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                        checkColor:
                                                                            FlutterFlowTheme.of(context).primaryBackground,
                                                                        dense:
                                                                            false,
                                                                        controlAffinity:
                                                                            ListTileControlAffinity.leading,
                                                                      ),
                                                                    ),
                                                                  );
                                                                }),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 16.0)),
                                                  ),
                                              ],
                                            );
                                          },
                                        ),
                                        StreamBuilder<ProductsRecord>(
                                          stream: ProductsRecord.getDocument(
                                              widget!.poductRef!),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final columnProductsRecord =
                                                snapshot.data!;

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                if (columnProductsRecord
                                                        .pHasAddOns ==
                                                    true)
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Flexible(
                                                                  child: Text(
                                                                    'Extras:',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Gilroy',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          fontSize:
                                                                              21.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Flexible(
                                                                  child: Text(
                                                                    'Escolhe até 6',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .override(
                                                                          fontFamily:
                                                                              'Gilroy',
                                                                          fontSize:
                                                                              15.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 4.0)),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: StreamBuilder<
                                                              List<
                                                                  AddOnsRecord>>(
                                                            stream:
                                                                queryAddOnsRecord(
                                                              queryBuilder:
                                                                  (addOnsRecord) =>
                                                                      addOnsRecord
                                                                          .where(
                                                                            'restaurantRef',
                                                                            isEqualTo:
                                                                                widget!.restaurantRef,
                                                                          )
                                                                          .where(
                                                                            'productRef',
                                                                            isEqualTo:
                                                                                widget!.poductRef,
                                                                          )
                                                                          .where(
                                                                            'a_stock',
                                                                            isGreaterThan:
                                                                                _model.stockFilter,
                                                                          )
                                                                          .where(
                                                                            'isAvailable',
                                                                            isEqualTo:
                                                                                true,
                                                                          ),
                                                            ),
                                                            builder: (context,
                                                                snapshot) {
                                                              // Customize what your widget looks like when it's loading.
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 50.0,
                                                                    height:
                                                                        50.0,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<
                                                                              Color>(
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                              List<AddOnsRecord>
                                                                  wrapAddOnsRecordList =
                                                                  snapshot
                                                                      .data!;

                                                              return Wrap(
                                                                spacing: 0.0,
                                                                runSpacing: 0.0,
                                                                alignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    WrapCrossAlignment
                                                                        .start,
                                                                direction: Axis
                                                                    .horizontal,
                                                                runAlignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                verticalDirection:
                                                                    VerticalDirection
                                                                        .down,
                                                                clipBehavior:
                                                                    Clip.none,
                                                                children: List.generate(
                                                                    wrapAddOnsRecordList
                                                                        .length,
                                                                    (wrapIndex) {
                                                                  final wrapAddOnsRecord =
                                                                      wrapAddOnsRecordList[
                                                                          wrapIndex];
                                                                  return Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    child:
                                                                        Theme(
                                                                      data:
                                                                          ThemeData(
                                                                        unselectedWidgetColor:
                                                                            FlutterFlowTheme.of(context).greyG500,
                                                                      ),
                                                                      child:
                                                                          CheckboxListTile(
                                                                        value: _model.checkboxListTileValueMap2[wrapAddOnsRecord] ??=
                                                                            false,
                                                                        onChanged:
                                                                            (newValue) async {
                                                                          safeSetState(() =>
                                                                              _model.checkboxListTileValueMap2[wrapAddOnsRecord] = newValue!);
                                                                          if (newValue!) {
                                                                            _model.addToAddOn(wrapAddOnsRecord.reference);
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + wrapAddOnsRecord.aPrice;
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + wrapAddOnsRecord.aPrice;
                                                                            safeSetState(() {});
                                                                            // updateFinalPrice
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + wrapAddOnsRecord.aPrice;
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                          } else {
                                                                            _model.removeFromAddOn(wrapAddOnsRecord.reference);
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + functions.negativePrice(wrapAddOnsRecord.aPrice);
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + functions.negativePrice(wrapAddOnsRecord.aPrice);
                                                                            safeSetState(() {});
                                                                            // updateFinalPrice
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + functions.negativePrice(wrapAddOnsRecord.aPrice);
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                          }
                                                                        },
                                                                        title:
                                                                            Text(
                                                                          wrapAddOnsRecord
                                                                              .aName,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        subtitle:
                                                                            Text(
                                                                          '${formatNumber(
                                                                            wrapAddOnsRecord.aPrice,
                                                                            formatType:
                                                                                FormatType.decimal,
                                                                            decimalType:
                                                                                DecimalType.periodDecimal,
                                                                          )} Kz',
                                                                          textAlign:
                                                                              TextAlign.start,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        activeColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                        checkColor:
                                                                            FlutterFlowTheme.of(context).primaryBackground,
                                                                        dense:
                                                                            false,
                                                                        controlAffinity:
                                                                            ListTileControlAffinity.leading,
                                                                      ),
                                                                    ),
                                                                  );
                                                                }),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 16.0)),
                                                  ),
                                              ],
                                            );
                                          },
                                        ),
                                        StreamBuilder<ProductsRecord>(
                                          stream: ProductsRecord.getDocument(
                                              widget!.poductRef!),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final stackProductsRecord =
                                                snapshot.data!;

                                            return Stack(
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Container(
                                                            width: 140.0,
                                                            height: 40.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .greyG75,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          100.0),
                                                              shape: BoxShape
                                                                  .rectangle,
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .greyG75,
                                                                width: 2.0,
                                                              ),
                                                            ),
                                                            child:
                                                                FlutterFlowCountController(
                                                              decrementIconBuilder:
                                                                  (enabled) =>
                                                                      FaIcon(
                                                                FontAwesomeIcons
                                                                    .minus,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .alternate,
                                                                size: 16.0,
                                                              ),
                                                              incrementIconBuilder:
                                                                  (enabled) =>
                                                                      FaIcon(
                                                                FontAwesomeIcons
                                                                    .plus,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .alternate,
                                                                size: 16.0,
                                                              ),
                                                              countBuilder:
                                                                  (count) =>
                                                                      Text(
                                                                count
                                                                    .toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .override(
                                                                      fontFamily:
                                                                          'Gilroy',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                              count: _model
                                                                  .countControllerValue ??= 1,
                                                              updateCount:
                                                                  (count) async {
                                                                safeSetState(() =>
                                                                    _model.countControllerValue =
                                                                        count);
                                                                _model.quantityCount =
                                                                    _model
                                                                        .countControllerValue!;
                                                                safeSetState(
                                                                    () {});
                                                                FFAppState()
                                                                        .cartTotalPrice =
                                                                    functions.calculateTotalPrice(
                                                                        _model
                                                                            .finalPrice!,
                                                                        _model
                                                                            .countControllerValue!);
                                                                safeSetState(
                                                                    () {});
                                                                _model.totalPrice =
                                                                    functions.calculateTotalPrice(
                                                                        _model
                                                                            .finalPrice!,
                                                                        _model
                                                                            .quantityCount);
                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              stepSize: 1,
                                                              minimum: 0,
                                                              maximum: 10,
                                                            ),
                                                          ),
                                                        ].addToEnd(SizedBox(
                                                            width: 0.0)),
                                                      ),
                                                    ),
                                                  ].addToEnd(SizedBox(
                                                      height: stackProductsRecord
                                                                  .pHasFrequentlyBoughtWith !=
                                                              true
                                                          ? 5.0
                                                          : 0.0)),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                        StreamBuilder<ProductsRecord>(
                                          stream: ProductsRecord.getDocument(
                                              widget!.poductRef!),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final columnProductsRecord =
                                                snapshot.data!;

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                if (columnProductsRecord
                                                        .pHasFrequentlyBoughtWith ==
                                                    true)
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                'Normalmente Comprado em Conjunto Com',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'Gilroy',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      fontSize:
                                                                          21.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: StreamBuilder<
                                                              List<
                                                                  FrequentlyBoughtWithRecord>>(
                                                            stream:
                                                                queryFrequentlyBoughtWithRecord(
                                                              queryBuilder:
                                                                  (frequentlyBoughtWithRecord) =>
                                                                      frequentlyBoughtWithRecord
                                                                          .where(
                                                                            'restaurantRef',
                                                                            isEqualTo:
                                                                                widget!.restaurantRef,
                                                                          )
                                                                          .where(
                                                                            'productRef',
                                                                            isEqualTo:
                                                                                widget!.poductRef,
                                                                          )
                                                                          .where(
                                                                            'f_stock',
                                                                            isGreaterThan:
                                                                                _model.stockFilter,
                                                                          )
                                                                          .where(
                                                                            'isAvailable',
                                                                            isEqualTo:
                                                                                true,
                                                                          ),
                                                            ),
                                                            builder: (context,
                                                                snapshot) {
                                                              // Customize what your widget looks like when it's loading.
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 50.0,
                                                                    height:
                                                                        50.0,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<
                                                                              Color>(
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                              List<FrequentlyBoughtWithRecord>
                                                                  wrapFrequentlyBoughtWithRecordList =
                                                                  snapshot
                                                                      .data!;

                                                              return Wrap(
                                                                spacing: 0.0,
                                                                runSpacing: 0.0,
                                                                alignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    WrapCrossAlignment
                                                                        .start,
                                                                direction: Axis
                                                                    .horizontal,
                                                                runAlignment:
                                                                    WrapAlignment
                                                                        .start,
                                                                verticalDirection:
                                                                    VerticalDirection
                                                                        .down,
                                                                clipBehavior:
                                                                    Clip.none,
                                                                children: List.generate(
                                                                    wrapFrequentlyBoughtWithRecordList
                                                                        .length,
                                                                    (wrapIndex) {
                                                                  final wrapFrequentlyBoughtWithRecord =
                                                                      wrapFrequentlyBoughtWithRecordList[
                                                                          wrapIndex];
                                                                  return Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    child:
                                                                        Theme(
                                                                      data:
                                                                          ThemeData(
                                                                        checkboxTheme:
                                                                            CheckboxThemeData(
                                                                          visualDensity:
                                                                              VisualDensity.compact,
                                                                          materialTapTargetSize:
                                                                              MaterialTapTargetSize.shrinkWrap,
                                                                        ),
                                                                        unselectedWidgetColor:
                                                                            FlutterFlowTheme.of(context).greyG500,
                                                                      ),
                                                                      child:
                                                                          CheckboxListTile(
                                                                        value: _model.checkboxListTileValueMap3[wrapFrequentlyBoughtWithRecord] ??=
                                                                            false,
                                                                        onChanged:
                                                                            (newValue) async {
                                                                          safeSetState(() =>
                                                                              _model.checkboxListTileValueMap3[wrapFrequentlyBoughtWithRecord] = newValue!);
                                                                          if (newValue!) {
                                                                            _model.addToFBW(wrapFrequentlyBoughtWithRecord.reference);
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + wrapFrequentlyBoughtWithRecord.fPrice;
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + wrapFrequentlyBoughtWithRecord.fPrice;
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + wrapFrequentlyBoughtWithRecord.fPrice;
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                          } else {
                                                                            _model.removeFromFBW(wrapFrequentlyBoughtWithRecord.reference);
                                                                            _model.finalPrice =
                                                                                _model.finalPrice! + functions.negativePrice(wrapFrequentlyBoughtWithRecord.fPrice);
                                                                            _model.quantityCount =
                                                                                _model.countControllerValue!;
                                                                            _model.originalFinalPriceVariable =
                                                                                _model.originalFinalPriceVariable! + functions.negativePrice(wrapFrequentlyBoughtWithRecord.fPrice);
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                FFAppState().cartTotalPrice + functions.negativePrice(wrapFrequentlyBoughtWithRecord.fPrice);
                                                                            safeSetState(() {});
                                                                            _model.totalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});
                                                                            FFAppState().cartTotalPrice =
                                                                                functions.calculateTotalPrice(_model.finalPrice!, _model.countControllerValue!);
                                                                            safeSetState(() {});

                                                                            safeSetState(() {});
                                                                          }
                                                                        },
                                                                        title:
                                                                            Text(
                                                                          wrapFrequentlyBoughtWithRecord
                                                                              .fName,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        subtitle:
                                                                            Text(
                                                                          '${formatNumber(
                                                                            wrapFrequentlyBoughtWithRecord.fPrice,
                                                                            formatType:
                                                                                FormatType.decimal,
                                                                            decimalType:
                                                                                DecimalType.periodDecimal,
                                                                          )} Kz',
                                                                          textAlign:
                                                                              TextAlign.start,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                        activeColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                        checkColor:
                                                                            FlutterFlowTheme.of(context).primaryBackground,
                                                                        dense:
                                                                            false,
                                                                        controlAffinity:
                                                                            ListTileControlAffinity.leading,
                                                                      ),
                                                                    ),
                                                                  );
                                                                }),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ]
                                                        .divide(SizedBox(
                                                            height: 16.0))
                                                        .addToEnd(SizedBox(
                                                            height: 0.0)),
                                                  ),
                                              ].addToEnd(
                                                  SizedBox(height: 120.0)),
                                            );
                                          },
                                        ),
                                      ]
                                          .divide(SizedBox(height: 30.0))
                                          .addToStart(SizedBox(height: 255.0))
                                          .addToEnd(SizedBox(height: 0.0)),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 0.0)),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 48.0, 8.0, 0.0),
                        child: wrapWithModel(
                          model: _model.navigatorModel,
                          updateCallback: () => safeSetState(() {}),
                          child: NavigatorWidget(
                            expanded: false,
                          ),
                        ),
                      ),
                      StreamBuilder<List<CartRecord>>(
                        stream: queryCartRecord(
                          queryBuilder: (cartRecord) => cartRecord
                              .where(
                                'product',
                                isEqualTo: widget!.poductRef,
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
                          List<CartRecord> stackCartRecordList = snapshot.data!;

                          return Stack(
                            children: List.generate(stackCartRecordList.length,
                                (stackIndex) {
                              final stackCartRecord =
                                  stackCartRecordList[stackIndex];
                              return StreamBuilder<ProductsRecord>(
                                stream: ProductsRecord.getDocument(
                                    widget!.poductRef!),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }

                                  final stackProductsRecord = snapshot.data!;

                                  return Stack(
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 550.0, 0.0, 0.0),
                                        child: FFButtonWidget(
                                          onPressed: () async {
                                            var _shouldSetState = false;
                                            if (!stackProductsRecord
                                                .pHasOptions) {
                                              _model.updateRef =
                                                  await queryCartRecordOnce(
                                                queryBuilder: (cartRecord) =>
                                                    cartRecord
                                                        .where(
                                                          'product',
                                                          isEqualTo:
                                                              widget!.poductRef,
                                                        )
                                                        .where(
                                                          'userRef',
                                                          isEqualTo:
                                                              currentUserReference,
                                                        ),
                                                singleRecord: true,
                                              ).then((s) => s.firstOrNull);
                                              _shouldSetState = true;

                                              await _model.updateRef!.reference
                                                  .update(createCartRecordData(
                                                quantity:
                                                    _model.countControllerValue,
                                                finalPrice: _model.totalPrice,
                                                originalFinalPrice: _model
                                                    .originalFinalPriceVariable,
                                              ));
                                              // goBackToHomepage
                                              context.safePop();
                                              // cartUpdatedMessage
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Carrinho Atualizado',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                    ),
                                                  ),
                                                  duration: Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              );
                                              if (_shouldSetState)
                                                safeSetState(() {});
                                              return;
                                            } else {
                                              // phoneVibration
                                              HapticFeedback.heavyImpact();
                                              // cartNotUpdatedMessage
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Carrinho nao Atualizado escolhe uma bebida',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                    ),
                                                  ),
                                                  duration: Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                ),
                                              );
                                              if (_shouldSetState)
                                                safeSetState(() {});
                                              return;
                                            }

                                            if (_shouldSetState)
                                              safeSetState(() {});
                                          },
                                          text:
                                              'Atualizar Carrinho • ${formatNumber(
                                            FFAppState().cartTotalPrice,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.periodDecimal,
                                          )} Kz',
                                          options: FFButtonOptions(
                                            height: 58.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .override(
                                                      fontFamily: 'Gilroy',
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      letterSpacing: 0.0,
                                                    ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }),
                          );
                        },
                      ),
                      StreamBuilder<ProductsRecord>(
                        stream: ProductsRecord.getDocument(widget!.poductRef!),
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

                          final stackProductsRecord = snapshot.data!;

                          return Stack(
                            children: [
                              if ((orderOptionsCartRecordList.isNotEmpty) ==
                                  false)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 700.0, 0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      var _shouldSetState = false;
                                      // queryCartCollection
                                      _model.crt = await queryCartRecordOnce(
                                        queryBuilder: (cartRecord) => cartRecord
                                            .where(
                                              'userRef',
                                              isEqualTo: currentUserReference,
                                            )
                                            .where(
                                              'restaurantRef',
                                              isEqualTo: widget!.restaurantRef,
                                            ),
                                      );
                                      _shouldSetState = true;
                                      if (_model.crt != null &&
                                              (_model.crt)!.isNotEmpty
                                          ? true
                                          : false) {
                                        // check
                                        _model.checkorderMode =
                                            await CartRecord.getDocumentOnce(
                                                _model.crt!
                                                    .elementAtOrNull(0)!
                                                    .reference);
                                        _shouldSetState = true;
                                        if (_model.checkorderMode?.orderMode ==
                                                widget!.selectedMode
                                            ? true
                                            : false) {
                                          // createCart

                                          await CartRecord.collection
                                              .doc()
                                              .set({
                                            ...createCartRecordData(
                                              productId: widget!.poductRef?.id,
                                              product: widget!.poductRef,
                                              price: widget!.price,
                                              finalPrice: _model.totalPrice,
                                              quantity:
                                                  _model.countControllerValue,
                                              userRef: currentUserReference,
                                              specialInstructions:
                                                  _model.instructions,
                                              restaurantRef: stackProductsRecord
                                                  .refRestaurant,
                                              originalFinalPrice: _model
                                                  .originalFinalPriceVariable,
                                              orderMode: widget!.selectedMode,
                                              resProductName:
                                                  stackProductsRecord.pName,
                                              resProductDesc:
                                                  stackProductsRecord.pDesc,
                                              resProductQty:
                                                  _model.countControllerValue,
                                            ),
                                            ...mapToFirestore(
                                              {
                                                'AddOns': _model.addOn,
                                                'Options': _model.options,
                                                'fBW': _model.fBW,
                                              },
                                            ),
                                          });

                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'cart': FieldValue.arrayUnion(
                                                    [widget!.poductRef]),
                                              },
                                            ),
                                          });
                                          FFAppState().cartTotalPrice =
                                              _model.totalPrice!;
                                          safeSetState(() {});
                                          // queryBasketSummary
                                          _model.bSQ =
                                              await queryBasketSummaryRecordOnce(
                                            queryBuilder:
                                                (basketSummaryRecord) =>
                                                    basketSummaryRecord
                                                        .where(
                                                          'userRef',
                                                          isEqualTo:
                                                              currentUserReference,
                                                        )
                                                        .where(
                                                          'restaurantRef',
                                                          isEqualTo: widget!
                                                              .restaurantRef,
                                                        ),
                                          );
                                          _shouldSetState = true;
                                          if (_model.bSQ != null &&
                                                  (_model.bSQ)!.isNotEmpty
                                              ? true
                                              : false) {
                                            await _model
                                                .bSQ!.firstOrNull!.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'total_items':
                                                      FieldValue.increment(1),
                                                },
                                              ),
                                            });
                                          } else {
                                            // createBasketSummary

                                            var basketSummaryRecordReference1 =
                                                BasketSummaryRecord.collection
                                                    .doc();
                                            await basketSummaryRecordReference1
                                                .set(
                                                    createBasketSummaryRecordData(
                                              userRef: currentUserReference,
                                              restaurantRef:
                                                  widget!.restaurantRef,
                                              totalItems: 1,
                                            ));
                                            _model.rCBS = BasketSummaryRecord
                                                .getDocumentFromData(
                                                    createBasketSummaryRecordData(
                                                      userRef:
                                                          currentUserReference,
                                                      restaurantRef:
                                                          widget!.restaurantRef,
                                                      totalItems: 1,
                                                    ),
                                                    basketSummaryRecordReference1);
                                            _shouldSetState = true;
                                          }

                                          // goBackToHomepage
                                          context.safePop();
                                          // cartCreatedMessage
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Carrinho Criado',
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Switch order options to add to basket or clear current basket for this restaurant',
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        }
                                      } else {
                                        // createCart

                                        var cartRecordReference3 =
                                            CartRecord.collection.doc();
                                        await cartRecordReference3.set({
                                          ...createCartRecordData(
                                            productId: widget!.poductRef?.id,
                                            product: widget!.poductRef,
                                            price: widget!.price,
                                            finalPrice: _model.totalPrice,
                                            quantity:
                                                _model.countControllerValue,
                                            userRef: currentUserReference,
                                            specialInstructions:
                                                _model.instructions,
                                            orderMode: widget!.selectedMode,
                                            restaurantRef: stackProductsRecord
                                                .refRestaurant,
                                            originalFinalPrice: _model
                                                .originalFinalPriceVariable,
                                            resProductName:
                                                stackProductsRecord.pName,
                                            resProductDesc:
                                                stackProductsRecord.pDesc,
                                            resProductQty:
                                                _model.countControllerValue,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'AddOns': _model.addOn,
                                              'Options': _model.options,
                                              'fBW': _model.fBW,
                                            },
                                          ),
                                        });
                                        _model.docCreated =
                                            CartRecord.getDocumentFromData({
                                          ...createCartRecordData(
                                            productId: widget!.poductRef?.id,
                                            product: widget!.poductRef,
                                            price: widget!.price,
                                            finalPrice: _model.totalPrice,
                                            quantity:
                                                _model.countControllerValue,
                                            userRef: currentUserReference,
                                            specialInstructions:
                                                _model.instructions,
                                            orderMode: widget!.selectedMode,
                                            restaurantRef: stackProductsRecord
                                                .refRestaurant,
                                            originalFinalPrice: _model
                                                .originalFinalPriceVariable,
                                            resProductName:
                                                stackProductsRecord.pName,
                                            resProductDesc:
                                                stackProductsRecord.pDesc,
                                            resProductQty:
                                                _model.countControllerValue,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'AddOns': _model.addOn,
                                              'Options': _model.options,
                                              'fBW': _model.fBW,
                                            },
                                          ),
                                        }, cartRecordReference3);
                                        _shouldSetState = true;

                                        await currentUserReference!.update({
                                          ...mapToFirestore(
                                            {
                                              'cart': FieldValue.arrayUnion(
                                                  [widget!.poductRef]),
                                            },
                                          ),
                                        });
                                        FFAppState().cartTotalPrice =
                                            _model.totalPrice!;
                                        safeSetState(() {});
                                        // queryBasketSummary
                                        _model.basketSummaryQuery =
                                            await queryBasketSummaryRecordOnce(
                                          queryBuilder: (basketSummaryRecord) =>
                                              basketSummaryRecord
                                                  .where(
                                                    'userRef',
                                                    isEqualTo:
                                                        currentUserReference,
                                                  )
                                                  .where(
                                                    'restaurantRef',
                                                    isEqualTo:
                                                        widget!.restaurantRef,
                                                  ),
                                          singleRecord: true,
                                        ).then((s) => s.firstOrNull);
                                        _shouldSetState = true;
                                        if (_model.basketSummaryQuery != null
                                            ? true
                                            : false) {
                                          await _model
                                              .basketSummaryQuery!.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'total_items':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          // createBasketSummary

                                          var basketSummaryRecordReference2 =
                                              BasketSummaryRecord.collection
                                                  .doc();
                                          await basketSummaryRecordReference2
                                              .set(
                                                  createBasketSummaryRecordData(
                                            userRef: currentUserReference,
                                            restaurantRef:
                                                widget!.restaurantRef,
                                            totalItems: 1,
                                          ));
                                          _model.restaurantCreatedBasketSummary =
                                              BasketSummaryRecord.getDocumentFromData(
                                                  createBasketSummaryRecordData(
                                                    userRef:
                                                        currentUserReference,
                                                    restaurantRef:
                                                        widget!.restaurantRef,
                                                    totalItems: 1,
                                                  ),
                                                  basketSummaryRecordReference2);
                                          _shouldSetState = true;
                                        }

                                        // goBackToHomepage
                                        context.safePop();
                                        // cartCreatedMessage
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Carrinho Criado',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        );
                                        if (_shouldSetState)
                                          safeSetState(() {});
                                        return;
                                      }

                                      if (_shouldSetState) safeSetState(() {});
                                    },
                                    text:
                                        'Adicionar ao Carrinho • ${formatNumber(
                                      _model.totalPrice,
                                      formatType: FormatType.decimal,
                                      decimalType: DecimalType.periodDecimal,
                                    )} Kz',
                                    options: FFButtonOptions(
                                      height: 58.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            letterSpacing: 0.0,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                StreamBuilder<ProductsRecord>(
                  stream: ProductsRecord.getDocument(widget!.poductRef!),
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

                    final stackProductsRecord = snapshot.data!;

                    return Container(
                      height: 224.0,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: CachedNetworkImage(
                              fadeInDuration: Duration(milliseconds: 500),
                              fadeOutDuration: Duration(milliseconds: 500),
                              imageUrl: stackProductsRecord.pImage,
                              width: double.infinity,
                              height: 223.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 50.0, 16.0, 0.0),
                            child: wrapWithModel(
                              model: _model.headerIconPlusModel,
                              updateCallback: () => safeSetState(() {}),
                              updateOnChange: true,
                              child: HeaderIconPlusWidget(
                                iconLeft: Icon(
                                  FFIcons.kx,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 24.0,
                                ),
                                iconRight: Icon(
                                  FFIcons.kshareIOS,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 24.0,
                                ),
                                rightIconAction: () async {},
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
