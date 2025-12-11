import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/header/header_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'payment_method_express_model.dart';
export 'payment_method_express_model.dart';

class PaymentMethodExpressWidget extends StatefulWidget {
  const PaymentMethodExpressWidget({
    super.key,
    required this.clientTotal,
    required this.moneyOwedToDriver,
    this.moneyOwedToRestaurant,
    this.moneyOwedToMart,
    required this.payemtMethod,
    required this.cartRef,
    required this.resBasketSummary,
    required this.martBasketSummary,
    this.resRef,
    this.martRef,
    this.resSubTotal,
    required this.martSubTotal,
  });

  final double? clientTotal;
  final double? moneyOwedToDriver;
  final double? moneyOwedToRestaurant;
  final double? moneyOwedToMart;
  final String? payemtMethod;
  final DocumentReference? cartRef;
  final DocumentReference? resBasketSummary;
  final DocumentReference? martBasketSummary;
  final DocumentReference? resRef;
  final DocumentReference? martRef;
  final double? resSubTotal;
  final double? martSubTotal;

  static String routeName = 'PaymentMethodExpress';
  static String routePath = '/paymentMethodExpress';

  @override
  State<PaymentMethodExpressWidget> createState() =>
      _PaymentMethodExpressWidgetState();
}

class _PaymentMethodExpressWidgetState
    extends State<PaymentMethodExpressWidget> {
  late PaymentMethodExpressModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentMethodExpressModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              alignment: AlignmentDirectional(1.0, -1.0),
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.headerModel,
                        updateCallback: () => safeSetState(() {}),
                        updateOnChange: true,
                        child: HeaderWidget(
                          title: widget!.payemtMethod,
                          showBackIcon: true,
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, -1.0),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 40.0, 16.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        height: 355.3,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                        ),
                                        child: Stack(
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, -1.0),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                                child: Image.asset(
                                                  'assets/images/express_logo.webp',
                                                  width: 90.0,
                                                  height: 90.0,
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 100.0, 0.0, 0.0),
                                                child: Text(
                                                  'Pagamentos por referência',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        110.0, 210.0, 0.0, 0.0),
                                                child: Text(
                                                  '${formatNumber(
                                                    widget!.clientTotal,
                                                    formatType:
                                                        FormatType.decimal,
                                                    decimalType: DecimalType
                                                        .commaDecimal,
                                                  )} Kz',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            Color(0xFF737373),
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        110.0, 160.0, 0.0, 0.0),
                                                child: Text(
                                                  '235 - JACHEGOU',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            Color(0xFF737373),
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        110.0, 185.0, 0.0, 0.0),
                                                child: Text(
                                                  '939997645',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            Color(0xFF737373),
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        22.0, 210.0, 0.0, 0.0),
                                                child: Text(
                                                  'Montante',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(107.0, 160.0, 0.0,
                                                        120.0),
                                                child: Container(
                                                  width: 1.0,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFFF8600),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        30.0, 160.0, 0.0, 0.0),
                                                child: Text(
                                                  'Entidade',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        18.0, 185.0, 0.0, 0.0),
                                                child: Text(
                                                  'Referência',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
                              ),
                            ]
                                .addToStart(SizedBox(height: 20.0))
                                .addToEnd(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 8.0, 0.0),
                  child: wrapWithModel(
                    model: _model.navigatorModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavigatorWidget(
                      expanded: false,
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 250.0),
                    child: Text(
                      'Owed to Driver: ${formatNumber(
                        widget!.moneyOwedToDriver,
                        formatType: FormatType.decimal,
                        decimalType: DecimalType.periodDecimal,
                      )} Kz',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Gilroy',
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 230.0),
                    child: Text(
                      'Owed to Restaurant: ${formatNumber(
                        widget!.moneyOwedToRestaurant,
                        formatType: FormatType.decimal,
                        decimalType: DecimalType.periodDecimal,
                      )} Kz',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Gilroy',
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 210.0),
                    child: Text(
                      'Owed to Mart: ${formatNumber(
                        widget!.moneyOwedToMart,
                        formatType: FormatType.decimal,
                        decimalType: DecimalType.periodDecimal,
                      )} Kz',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Gilroy',
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 180.0),
                    child: Text(
                      'CartRef: ${widget!.cartRef?.path}',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Gilroy',
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 400.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        if (widget!.moneyOwedToRestaurant != null
                            ? true
                            : false) {
                          // readCart
                          _model.readProductcartref =
                              await CartRecord.getDocumentOnce(
                                  widget!.cartRef!);
                          // getProductsInCart
                          _model.productsInCart = await queryCartRecordOnce(
                            queryBuilder: (cartRecord) => cartRecord
                                .where(
                                  'userRef',
                                  isEqualTo: currentUserReference,
                                )
                                .where(
                                  'product',
                                  isEqualTo: _model.readProductcartref?.product,
                                ),
                          );
                          for (int loop1Index = 0;
                              loop1Index < _model.productsInCart!.length;
                              loop1Index++) {
                            final currentLoop1Item =
                                _model.productsInCart![loop1Index];
                            // increaseProductsInCart

                            await currentLoop1Item.product!.update({
                              ...mapToFirestore(
                                {
                                  'p_orderCount': FieldValue.increment(1),
                                },
                              ),
                            });
                          }
                        } else {
                          // readCart
                          _model.readmartProductcartref =
                              await CartRecord.getDocumentOnce(
                                  widget!.cartRef!);
                          // getProductsInCart
                          _model.martproductsInCart = await queryCartRecordOnce(
                            queryBuilder: (cartRecord) => cartRecord
                                .where(
                                  'userRef',
                                  isEqualTo: currentUserReference,
                                )
                                .where(
                                  'martProductRef',
                                  isEqualTo: _model
                                      .readmartProductcartref?.martProductRef,
                                ),
                          );
                          for (int loop2Index = 0;
                              loop2Index < _model.martproductsInCart!.length;
                              loop2Index++) {
                            final currentLoop2Item =
                                _model.martproductsInCart![loop2Index];
                            // increaseProductsInCart

                            await currentLoop2Item.martProductRef!.update({
                              ...mapToFirestore(
                                {
                                  'p_orderCount': FieldValue.increment(1),
                                },
                              ),
                            });
                          }
                        }

                        // totaLItemsQuery
                        _model.readMe = await queryBasketSummaryRecordOnce(
                          queryBuilder: (basketSummaryRecord) =>
                              basketSummaryRecord.where(
                            'userRef',
                            isEqualTo: currentUserReference,
                          ),
                          singleRecord: true,
                        ).then((s) => s.firstOrNull);
                        // newOrder

                        var ordersRecordReference =
                            OrdersRecord.collection.doc();
                        await ordersRecordReference.set(createOrdersRecordData(
                          userRef: currentUserReference,
                          createdDate: getCurrentTimestamp,
                          amountOwedToDriver: widget!.moneyOwedToDriver,
                          amountOwedToMart: widget!.moneyOwedToMart,
                          amountOwedToRestaurant: widget!.moneyOwedToRestaurant,
                          status: 'Pendente',
                          paymentStatus: 'Pago',
                          paymentMethod: widget!.payemtMethod,
                          clientTotal: widget!.clientTotal,
                          resTotaLItems: _model.readMe?.totalItems,
                          martTotaLItems: _model.readMe?.martTotalItems,
                          martRef: widget!.martRef,
                          resRef: widget!.resRef,
                          orderNumber: functions.generateOrderCodee(),
                          resSubTotal: widget!.resSubTotal,
                          martSubtotal: widget!.martSubTotal,
                        ));
                        _model.newOrder = OrdersRecord.getDocumentFromData(
                            createOrdersRecordData(
                              userRef: currentUserReference,
                              createdDate: getCurrentTimestamp,
                              amountOwedToDriver: widget!.moneyOwedToDriver,
                              amountOwedToMart: widget!.moneyOwedToMart,
                              amountOwedToRestaurant:
                                  widget!.moneyOwedToRestaurant,
                              status: 'Pendente',
                              paymentStatus: 'Pago',
                              paymentMethod: widget!.payemtMethod,
                              clientTotal: widget!.clientTotal,
                              resTotaLItems: _model.readMe?.totalItems,
                              martTotaLItems: _model.readMe?.martTotalItems,
                              martRef: widget!.martRef,
                              resRef: widget!.resRef,
                              orderNumber: functions.generateOrderCodee(),
                              resSubTotal: widget!.resSubTotal,
                              martSubtotal: widget!.martSubTotal,
                            ),
                            ordersRecordReference);
                        if (widget!.resRef != null) {
                          // checkRestaurantCart
                          _model.resCart = await queryCartRecordOnce(
                            queryBuilder: (cartRecord) => cartRecord
                                .where(
                                  'userRef',
                                  isEqualTo: currentUserReference,
                                )
                                .where(
                                  'restaurantRef',
                                  isEqualTo: widget!.resRef,
                                ),
                          );
                          for (int loop3Index = 0;
                              loop3Index < _model.resCart!.length;
                              loop3Index++) {
                            final currentLoop3Item =
                                _model.resCart![loop3Index];
                            // orderResProduct

                            await OrderedResProductsRecord.collection
                                .doc()
                                .set({
                              ...createOrderedResProductsRecordData(
                                ordersRef: _model.newOrder?.reference,
                                userRef: currentUserReference,
                                pName: currentLoop3Item.resProductName,
                                pDesc: currentLoop3Item.resProductDesc,
                                qty: currentLoop3Item.resProductQty,
                                productRef: currentLoop3Item.product,
                              ),
                              ...mapToFirestore(
                                {
                                  'p_frequentlyboughtWith':
                                      currentLoop3Item.fBW,
                                  'p_addOns': currentLoop3Item.addOns,
                                  'p_options': currentLoop3Item.options,
                                },
                              ),
                            });
                          }
                        }
                        if (widget!.martRef != null) {
                          // checkRestaurantCart
                          _model.martCart = await queryCartRecordOnce(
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
                          for (int loop4Index = 0;
                              loop4Index < _model.martCart!.length;
                              loop4Index++) {
                            final currentLoop4Item =
                                _model.martCart![loop4Index];
                            // orderResProduct

                            await OrderedMartProductsRecord.collection
                                .doc()
                                .set(createOrderedMartProductsRecordData(
                                  ordersRef: _model.newOrder?.reference,
                                  userRef: currentUserReference,
                                  pName: currentLoop4Item.martProductName,
                                  pDesc: currentLoop4Item.martProductDesc,
                                  qty: currentLoop4Item.martProductQty,
                                  martProductRef:
                                      currentLoop4Item.martProductRef,
                                ));
                          }
                        }
                        if (widget!.resBasketSummary != null) {
                          // deleteResUserBasket
                          await widget!.resBasketSummary!.delete();
                        }
                        if (widget!.martBasketSummary != null) {
                          // deleteResUserMartBasket
                          await widget!.martBasketSummary!.delete();
                        }
                        // fecthResCart
                        _model.checkResCart = await queryCartRecordOnce(
                          queryBuilder: (cartRecord) => cartRecord
                              .where(
                                'userRef',
                                isEqualTo: currentUserReference,
                              )
                              .where(
                                'restaurantRef',
                                isEqualTo: widget!.resRef,
                              ),
                        );
                        for (int loop5Index = 0;
                            loop5Index < _model.checkResCart!.length;
                            loop5Index++) {
                          final currentLoop5Item =
                              _model.checkResCart![loop5Index];
                          // deleteResCart
                          await currentLoop5Item.reference.delete();
                        }
                        // goToOrderDetailsOnOrderPaid

                        context.goNamed(OrderDetailItemsWidget.routeName);

                        safeSetState(() {});
                      },
                      text: 'Simular Pagamento (dev only)',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  fontFamily: 'Gilroy',
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  letterSpacing: 0.0,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
