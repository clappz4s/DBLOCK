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
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mart_order_options_model.dart';
export 'mart_order_options_model.dart';

class MartOrderOptionsWidget extends StatefulWidget {
  const MartOrderOptionsWidget({
    super.key,
    required this.price,
    required this.selectedMode,
    required this.martProductRef,
    this.martRef,
  });

  final double? price;
  final String? selectedMode;
  final DocumentReference? martProductRef;
  final DocumentReference? martRef;

  static String routeName = 'MartOrderOptions';
  static String routePath = '/martOrderOptions';

  @override
  State<MartOrderOptionsWidget> createState() => _MartOrderOptionsWidgetState();
}

class _MartOrderOptionsWidgetState extends State<MartOrderOptionsWidget> {
  late MartOrderOptionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MartOrderOptionsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.totalPrice = widget!.price;
      _model.finalPrice = widget!.price;
      _model.ogPrice = widget!.price;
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
              'martProductRef',
              isEqualTo: widget!.martProductRef,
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
        List<CartRecord> martOrderOptionsCartRecordList = snapshot.data!;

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
                      Container(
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
                                                  MartProductRecord>(
                                                stream: MartProductRecord
                                                    .getDocument(widget!
                                                        .martProductRef!),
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

                                                  final rowMartProductRecord =
                                                      snapshot.data!;

                                                  return Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          rowMartProductRecord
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
                                                                fontSize: 24.0,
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
                                                  MartProductRecord>(
                                                stream: MartProductRecord
                                                    .getDocument(widget!
                                                        .martProductRef!),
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

                                                  final rowMartProductRecord =
                                                      snapshot.data!;

                                                  return Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          '${formatNumber(
                                                            rowMartProductRecord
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
                                                                fontSize: 24.0,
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
                                                  MartProductRecord>(
                                                stream: MartProductRecord
                                                    .getDocument(widget!
                                                        .martProductRef!),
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

                                                  final rowMartProductRecord =
                                                      snapshot.data!;

                                                  return Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          rowMartProductRecord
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
                                                                fontSize: 15.0,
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
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  'Custos Adicionais Podem ser Aplicados.',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 16.0)),
                                    ),
                                    StreamBuilder<MartProductRecord>(
                                      stream: MartProductRecord.getDocument(
                                          widget!.martProductRef!),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 50.0,
                                              height: 50.0,
                                              child: CircularProgressIndicator(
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

                                        final stackMartProductRecord =
                                            snapshot.data!;

                                        return Stack(
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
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
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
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
                                                              (count) => Text(
                                                            count.toString(),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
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
                                                            safeSetState(() {});
                                                            FFAppState()
                                                                    .cartTotalPrice =
                                                                functions.calculateTotalPrice(
                                                                    _model
                                                                        .finalPrice!,
                                                                    _model
                                                                        .countControllerValue!);
                                                            safeSetState(() {});
                                                            _model.totalPrice =
                                                                functions.calculateTotalPrice(
                                                                    _model
                                                                        .finalPrice!,
                                                                    _model
                                                                        .quantityCount);
                                                            safeSetState(() {});
                                                          },
                                                          stepSize: 1,
                                                          minimum: 0,
                                                          maximum: 10,
                                                        ),
                                                      ),
                                                    ].addToEnd(
                                                        SizedBox(width: 0.0)),
                                                  ),
                                                ),
                                              ].addToEnd(SizedBox(height: 0.0)),
                                            ),
                                          ],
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
                                'martProductRef',
                                isEqualTo: widget!.martProductRef,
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
                              return StreamBuilder<MartProductRecord>(
                                stream: MartProductRecord.getDocument(
                                    widget!.martProductRef!),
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

                                  final stackMartProductRecord = snapshot.data!;

                                  return Stack(
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 550.0, 0.0, 0.0),
                                        child: FFButtonWidget(
                                          onPressed: () async {
                                            _model.updateRef =
                                                await queryCartRecordOnce(
                                              queryBuilder: (cartRecord) =>
                                                  cartRecord
                                                      .where(
                                                        'martProductRef',
                                                        isEqualTo: widget!
                                                            .martProductRef,
                                                      )
                                                      .where(
                                                        'userRef',
                                                        isEqualTo:
                                                            currentUserReference,
                                                      ),
                                              singleRecord: true,
                                            ).then((s) => s.firstOrNull);

                                            await _model.updateRef!.reference
                                                .update(createCartRecordData(
                                              quantity:
                                                  _model.countControllerValue,
                                              finalPrice: _model.totalPrice,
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
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                              ),
                                            );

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
                      StreamBuilder<MartProductRecord>(
                        stream: MartProductRecord.getDocument(
                            widget!.martProductRef!),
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

                          final stackMartProductRecord = snapshot.data!;

                          return Stack(
                            children: [
                              if ((martOrderOptionsCartRecordList.isNotEmpty) ==
                                  false)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 700.0, 0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      var _shouldSetState = false;
                                      // fetchCartData
                                      _model.cartResults =
                                          await queryCartRecordOnce(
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
                                      _shouldSetState = true;
                                      if (_model.cartResults != null &&
                                              (_model.cartResults)!.isNotEmpty
                                          ? true
                                          : false) {
                                        // getDocumentFirstItemInCart
                                        _model.cartReference =
                                            await CartRecord.getDocumentOnce(
                                                _model.cartResults!
                                                    .elementAtOrNull(0)!
                                                    .reference);
                                        _shouldSetState = true;
                                        if (_model.cartReference?.orderMode ==
                                                widget!.selectedMode
                                            ? true
                                            : false) {
                                          // createCart

                                          await CartRecord.collection
                                              .doc()
                                              .set(createCartRecordData(
                                                productId:
                                                    widget!.martProductRef?.id,
                                                price: widget!.price,
                                                finalPrice: _model.totalPrice,
                                                quantity:
                                                    _model.countControllerValue,
                                                userRef: currentUserReference,
                                                orderMode: widget!.selectedMode,
                                                martProductRef:
                                                    widget!.martProductRef,
                                                martRef: widget!.martRef,
                                                ogMartProductPrice:
                                                    _model.ogPrice,
                                                martProductName:
                                                    stackMartProductRecord
                                                        .pName,
                                                martProductDesc:
                                                    stackMartProductRecord
                                                        .pDesc,
                                                martProductQty:
                                                    _model.countControllerValue,
                                              ));

                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'cartMart':
                                                    FieldValue.arrayUnion([
                                                  widget!.martProductRef
                                                ]),
                                              },
                                            ),
                                          });
                                          FFAppState().cartTotalPrice =
                                              _model.totalPrice!;
                                          safeSetState(() {});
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
                                          // queryBasketSummary
                                          _model.mBSQ =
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
                                                          'martRef',
                                                          isEqualTo:
                                                              widget!.martRef,
                                                        ),
                                          );
                                          _shouldSetState = true;
                                          if (_model.mBSQ != null &&
                                                  (_model.mBSQ)!.isNotEmpty
                                              ? true
                                              : false) {
                                            await _model
                                                .mBSQ!.firstOrNull!.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'martTotal_items':
                                                      FieldValue.increment(1),
                                                },
                                              ),
                                            });
                                          } else {
                                            // createBasketSummary

                                            await BasketSummaryRecord.collection
                                                .doc()
                                                .set(
                                                    createBasketSummaryRecordData(
                                                  userRef: currentUserReference,
                                                  martRef: widget!.martRef,
                                                  martTotalItems: 1,
                                                ));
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
                                                'Switch order Mode or restart your basket in order to add this to your cart',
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
                                        }

                                        if (_shouldSetState)
                                          safeSetState(() {});
                                        return;
                                      } else {
                                        // createCart

                                        var cartRecordReference3 =
                                            CartRecord.collection.doc();
                                        await cartRecordReference3
                                            .set(createCartRecordData(
                                          productId: widget!.martProductRef?.id,
                                          price: widget!.price,
                                          finalPrice: _model.totalPrice,
                                          quantity: _model.countControllerValue,
                                          userRef: currentUserReference,
                                          orderMode: widget!.selectedMode,
                                          martProductRef:
                                              widget!.martProductRef,
                                          martRef: widget!.martRef,
                                          ogMartProductPrice: _model.ogPrice,
                                          martProductName:
                                              stackMartProductRecord.pName,
                                          martProductDesc:
                                              stackMartProductRecord.pDesc,
                                          martProductQty:
                                              _model.countControllerValue,
                                        ));
                                        _model.docCreated =
                                            CartRecord.getDocumentFromData(
                                                createCartRecordData(
                                                  productId: widget!
                                                      .martProductRef?.id,
                                                  price: widget!.price,
                                                  finalPrice: _model.totalPrice,
                                                  quantity: _model
                                                      .countControllerValue,
                                                  userRef: currentUserReference,
                                                  orderMode:
                                                      widget!.selectedMode,
                                                  martProductRef:
                                                      widget!.martProductRef,
                                                  martRef: widget!.martRef,
                                                  ogMartProductPrice:
                                                      _model.ogPrice,
                                                  martProductName:
                                                      stackMartProductRecord
                                                          .pName,
                                                  martProductDesc:
                                                      stackMartProductRecord
                                                          .pDesc,
                                                  martProductQty: _model
                                                      .countControllerValue,
                                                ),
                                                cartRecordReference3);
                                        _shouldSetState = true;

                                        await currentUserReference!.update({
                                          ...mapToFirestore(
                                            {
                                              'cartMart': FieldValue.arrayUnion(
                                                  [widget!.martProductRef]),
                                            },
                                          ),
                                        });
                                        FFAppState().cartTotalPrice =
                                            _model.totalPrice!;
                                        safeSetState(() {});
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
                                        // queryBasketSummary
                                        _model.martBasketSummaryQuery =
                                            await queryBasketSummaryRecordOnce(
                                          queryBuilder: (basketSummaryRecord) =>
                                              basketSummaryRecord
                                                  .where(
                                                    'userRef',
                                                    isEqualTo:
                                                        currentUserReference,
                                                  )
                                                  .where(
                                                    'martRef',
                                                    isEqualTo: widget!.martRef,
                                                  ),
                                          singleRecord: true,
                                        ).then((s) => s.firstOrNull);
                                        _shouldSetState = true;
                                        if (_model.martBasketSummaryQuery !=
                                                null
                                            ? true
                                            : false) {
                                          // updateBasket

                                          await _model
                                              .martBasketSummaryQuery!.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'martTotal_items':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          // createBasketSummary

                                          await BasketSummaryRecord.collection
                                              .doc()
                                              .set(
                                                  createBasketSummaryRecordData(
                                                userRef: currentUserReference,
                                                martRef: widget!.martRef,
                                                martTotalItems: 1,
                                              ));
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
                StreamBuilder<MartProductRecord>(
                  stream:
                      MartProductRecord.getDocument(widget!.martProductRef!),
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

                    final stackMartProductRecord = snapshot.data!;

                    return Container(
                      height: 224.0,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: CachedNetworkImage(
                              fadeInDuration: Duration(milliseconds: 500),
                              fadeOutDuration: Duration(milliseconds: 500),
                              imageUrl: stackMartProductRecord.pImage,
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
