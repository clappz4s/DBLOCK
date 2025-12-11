import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/componnents/divider/divider_widget.dart';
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
import 'payment_method_model.dart';
export 'payment_method_model.dart';

class PaymentMethodWidget extends StatefulWidget {
  const PaymentMethodWidget({
    super.key,
    required this.clientTotal,
    required this.amountOwedToDriver,
    this.amountOwedToRestaurant,
    this.amountOwedToMart,
    required this.cartRef,
    this.resbasketSummary,
    this.martbasketSummary,
    this.resRef,
    this.martRef,
    this.clienteResSubtotal,
    this.clientMartSubtotal,
  });

  final double? clientTotal;
  final double? amountOwedToDriver;
  final double? amountOwedToRestaurant;
  final double? amountOwedToMart;
  final DocumentReference? cartRef;
  final DocumentReference? resbasketSummary;
  final DocumentReference? martbasketSummary;
  final DocumentReference? resRef;
  final DocumentReference? martRef;
  final double? clienteResSubtotal;
  final double? clientMartSubtotal;

  static String routeName = 'PaymentMethod';
  static String routePath = '/paymentMethod';

  @override
  State<PaymentMethodWidget> createState() => _PaymentMethodWidgetState();
}

class _PaymentMethodWidgetState extends State<PaymentMethodWidget> {
  late PaymentMethodModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentMethodModel());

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
                          title: 'Método de pagamento',
                          showBackIcon: true,
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 43.0, 16.0, 0.0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.pushNamed(
                                          PaymentMethodExpressWidget.routeName,
                                          queryParameters: {
                                            'clientTotal': serializeParam(
                                              widget!.clientTotal,
                                              ParamType.double,
                                            ),
                                            'moneyOwedToDriver': serializeParam(
                                              widget!.amountOwedToDriver,
                                              ParamType.double,
                                            ),
                                            'moneyOwedToRestaurant':
                                                serializeParam(
                                              widget!.amountOwedToRestaurant,
                                              ParamType.double,
                                            ),
                                            'moneyOwedToMart': serializeParam(
                                              widget!.amountOwedToMart,
                                              ParamType.double,
                                            ),
                                            'payemtMethod': serializeParam(
                                              'Multicaixa',
                                              ParamType.String,
                                            ),
                                            'cartRef': serializeParam(
                                              widget!.cartRef,
                                              ParamType.DocumentReference,
                                            ),
                                            'resBasketSummary': serializeParam(
                                              widget!.resbasketSummary,
                                              ParamType.DocumentReference,
                                            ),
                                            'martBasketSummary': serializeParam(
                                              widget!.martbasketSummary,
                                              ParamType.DocumentReference,
                                            ),
                                            'resRef': serializeParam(
                                              widget!.resRef,
                                              ParamType.DocumentReference,
                                            ),
                                            'martRef': serializeParam(
                                              widget!.martRef,
                                              ParamType.DocumentReference,
                                            ),
                                            'resSubTotal': serializeParam(
                                              widget!.clienteResSubtotal,
                                              ParamType.double,
                                            ),
                                            'martSubTotal': serializeParam(
                                              widget!.clientMartSubtotal,
                                              ParamType.double,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      child: Container(
                                        width: 100.0,
                                        height: 48.89,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                        ),
                                        child: Stack(
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      68.0, 14.0, 0.0, 0.0),
                                              child: Text(
                                                'Multicaixa Express',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(6.0, 2.0, 0.0, 0.0),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                                child: Image.asset(
                                                  'assets/images/express_logo.webp',
                                                  width: 45.0,
                                                  height: 45.0,
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  1.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        325.0, 12.0, 0.0, 0.0),
                                                child: Icon(
                                                  Icons.navigate_next_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 24.0,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: wrapWithModel(
                                      model: _model.dividerModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: DividerWidget(),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: StreamBuilder<List<WalletRecord>>(
                                      stream: queryWalletRecord(
                                        queryBuilder: (walletRecord) =>
                                            walletRecord.where(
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
                                        List<WalletRecord>
                                            containerWalletRecordList =
                                            snapshot.data!;

                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            if (containerWalletRecordList
                                                        .elementAtOrNull(0)!
                                                        .balance <
                                                    widget!.clientTotal!
                                                ? true
                                                : false) {
                                              // goToWallet

                                              context.pushNamed(
                                                  WalletWidget.routeName);
                                            } else {
                                              // reduceBalance

                                              await containerWalletRecordList
                                                  .elementAtOrNull(0)!
                                                  .reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'Balance':
                                                        FieldValue.increment(
                                                            -(widget!
                                                                .clientTotal!)),
                                                  },
                                                ),
                                              });
                                              if (widget!.amountOwedToRestaurant !=
                                                      null
                                                  ? true
                                                  : false) {
                                                // readCart
                                                _model.readProductcartref =
                                                    await CartRecord
                                                        .getDocumentOnce(
                                                            widget!.cartRef!);
                                                // getProductsInCart
                                                _model.productsInCart =
                                                    await queryCartRecordOnce(
                                                  queryBuilder: (cartRecord) =>
                                                      cartRecord
                                                          .where(
                                                            'userRef',
                                                            isEqualTo:
                                                                currentUserReference,
                                                          )
                                                          .where(
                                                            'product',
                                                            isEqualTo: _model
                                                                .readProductcartref
                                                                ?.product,
                                                          ),
                                                );
                                                for (int loop1Index = 0;
                                                    loop1Index <
                                                        _model.productsInCart!
                                                            .length;
                                                    loop1Index++) {
                                                  final currentLoop1Item =
                                                      _model.productsInCart![
                                                          loop1Index];
                                                  // increaseProductsInCart

                                                  await currentLoop1Item
                                                      .product!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'p_orderCount':
                                                            FieldValue
                                                                .increment(1),
                                                      },
                                                    ),
                                                  });
                                                }
                                              } else {
                                                // readCart
                                                _model.readmartProductcartref =
                                                    await CartRecord
                                                        .getDocumentOnce(
                                                            widget!.cartRef!);
                                                // getProductsInCart
                                                _model.martproductsInCart =
                                                    await queryCartRecordOnce(
                                                  queryBuilder: (cartRecord) =>
                                                      cartRecord
                                                          .where(
                                                            'userRef',
                                                            isEqualTo:
                                                                currentUserReference,
                                                          )
                                                          .where(
                                                            'martProductRef',
                                                            isEqualTo: _model
                                                                .readmartProductcartref
                                                                ?.martProductRef,
                                                          ),
                                                );
                                                for (int loop2Index = 0;
                                                    loop2Index <
                                                        _model
                                                            .martproductsInCart!
                                                            .length;
                                                    loop2Index++) {
                                                  final currentLoop2Item =
                                                      _model.martproductsInCart![
                                                          loop2Index];
                                                  // increaseProductsInCart

                                                  await currentLoop2Item
                                                      .martProductRef!
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'p_orderCount':
                                                            FieldValue
                                                                .increment(1),
                                                      },
                                                    ),
                                                  });
                                                }
                                              }

                                              // totaLItemsQuery
                                              _model.readMe =
                                                  await queryBasketSummaryRecordOnce(
                                                queryBuilder:
                                                    (basketSummaryRecord) =>
                                                        basketSummaryRecord
                                                            .where(
                                                  'userRef',
                                                  isEqualTo:
                                                      currentUserReference,
                                                ),
                                                singleRecord: true,
                                              ).then((s) => s.firstOrNull);
                                              // newOrder

                                              var ordersRecordReference =
                                                  OrdersRecord.collection.doc();
                                              await ordersRecordReference
                                                  .set(createOrdersRecordData(
                                                userRef: currentUserReference,
                                                createdDate:
                                                    getCurrentTimestamp,
                                                amountOwedToDriver:
                                                    widget!.amountOwedToDriver,
                                                amountOwedToMart:
                                                    widget!.amountOwedToMart,
                                                amountOwedToRestaurant: widget!
                                                    .amountOwedToRestaurant,
                                                status: 'Pendente',
                                                paymentStatus: 'Pago',
                                                paymentMethod: 'JáChegou Saldo',
                                                clientTotal:
                                                    widget!.clientTotal,
                                                resTotaLItems:
                                                    _model.readMe?.totalItems,
                                                martTotaLItems: _model
                                                    .readMe?.martTotalItems,
                                                martRef: widget!.martRef,
                                                resRef: widget!.resRef,
                                                orderNumber: functions
                                                    .generateOrderCodee(),
                                                resSubTotal:
                                                    widget!.clienteResSubtotal,
                                                martSubtotal:
                                                    widget!.clientMartSubtotal,
                                              ));
                                              _model.newOrder = OrdersRecord
                                                  .getDocumentFromData(
                                                      createOrdersRecordData(
                                                        userRef:
                                                            currentUserReference,
                                                        createdDate:
                                                            getCurrentTimestamp,
                                                        amountOwedToDriver: widget!
                                                            .amountOwedToDriver,
                                                        amountOwedToMart: widget!
                                                            .amountOwedToMart,
                                                        amountOwedToRestaurant:
                                                            widget!
                                                                .amountOwedToRestaurant,
                                                        status: 'Pendente',
                                                        paymentStatus: 'Pago',
                                                        paymentMethod:
                                                            'JáChegou Saldo',
                                                        clientTotal:
                                                            widget!.clientTotal,
                                                        resTotaLItems: _model
                                                            .readMe?.totalItems,
                                                        martTotaLItems: _model
                                                            .readMe
                                                            ?.martTotalItems,
                                                        martRef:
                                                            widget!.martRef,
                                                        resRef: widget!.resRef,
                                                        orderNumber: functions
                                                            .generateOrderCodee(),
                                                        resSubTotal: widget!
                                                            .clienteResSubtotal,
                                                        martSubtotal: widget!
                                                            .clientMartSubtotal,
                                                      ),
                                                      ordersRecordReference);
                                              if (widget!.resRef != null) {
                                                // checkRestaurantCart
                                                _model.resCart =
                                                    await queryCartRecordOnce(
                                                  queryBuilder: (cartRecord) =>
                                                      cartRecord
                                                          .where(
                                                            'userRef',
                                                            isEqualTo:
                                                                currentUserReference,
                                                          )
                                                          .where(
                                                            'restaurantRef',
                                                            isEqualTo:
                                                                widget!.resRef,
                                                          ),
                                                );
                                                for (int loop3Index = 0;
                                                    loop3Index <
                                                        _model.resCart!.length;
                                                    loop3Index++) {
                                                  final currentLoop3Item =
                                                      _model
                                                          .resCart![loop3Index];
                                                  // orderResProduct

                                                  await OrderedResProductsRecord
                                                      .collection
                                                      .doc()
                                                      .set({
                                                    ...createOrderedResProductsRecordData(
                                                      ordersRef: _model
                                                          .newOrder?.reference,
                                                      userRef:
                                                          currentUserReference,
                                                      pName: currentLoop3Item
                                                          .resProductName,
                                                      pDesc: currentLoop3Item
                                                          .resProductDesc,
                                                      qty: currentLoop3Item
                                                          .resProductQty,
                                                      productRef:
                                                          currentLoop3Item
                                                              .product,
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'p_frequentlyboughtWith':
                                                            currentLoop3Item
                                                                .fBW,
                                                        'p_addOns':
                                                            currentLoop3Item
                                                                .addOns,
                                                        'p_options':
                                                            currentLoop3Item
                                                                .options,
                                                      },
                                                    ),
                                                  });
                                                }
                                              }
                                              if (widget!.martRef != null) {
                                                // checkMartCart
                                                _model.martCart =
                                                    await queryCartRecordOnce(
                                                  queryBuilder: (cartRecord) =>
                                                      cartRecord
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
                                                for (int loop4Index = 0;
                                                    loop4Index <
                                                        _model.martCart!.length;
                                                    loop4Index++) {
                                                  final currentLoop4Item =
                                                      _model.martCart![
                                                          loop4Index];
                                                  // orderResProduct

                                                  await OrderedMartProductsRecord
                                                      .collection
                                                      .doc()
                                                      .set(
                                                          createOrderedMartProductsRecordData(
                                                        ordersRef: _model
                                                            .newOrder
                                                            ?.reference,
                                                        userRef:
                                                            currentUserReference,
                                                        pName: currentLoop4Item
                                                            .martProductName,
                                                        pDesc: currentLoop4Item
                                                            .martProductDesc,
                                                        qty: currentLoop4Item
                                                            .martProductQty,
                                                        martProductRef:
                                                            currentLoop4Item
                                                                .martProductRef,
                                                      ));
                                                }
                                              }
                                              if (widget!.resbasketSummary !=
                                                  null) {
                                                // deleteResUserBasket
                                                await widget!.resbasketSummary!
                                                    .delete();
                                              }
                                              if (widget!.martbasketSummary !=
                                                  null) {
                                                // deleteResUserMartBasket
                                                await widget!.martbasketSummary!
                                                    .delete();
                                              }
                                              // fecthResCart
                                              _model.checkResCart =
                                                  await queryCartRecordOnce(
                                                queryBuilder: (cartRecord) =>
                                                    cartRecord
                                                        .where(
                                                          'userRef',
                                                          isEqualTo:
                                                              currentUserReference,
                                                        )
                                                        .where(
                                                          'restaurantRef',
                                                          isEqualTo:
                                                              widget!.resRef,
                                                        ),
                                              );
                                              for (int loop5Index = 0;
                                                  loop5Index <
                                                      _model
                                                          .checkResCart!.length;
                                                  loop5Index++) {
                                                final currentLoop5Item = _model
                                                    .checkResCart![loop5Index];
                                                // deleteResCart
                                                await currentLoop5Item.reference
                                                    .delete();
                                              }
                                              // goToOrderDetailsOnOrderPaid

                                              context.goNamed(
                                                  OrderDetailItemsWidget
                                                      .routeName);
                                            }

                                            safeSetState(() {});
                                          },
                                          child: Container(
                                            width: 100.0,
                                            height: 48.9,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            child: Stack(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          68.0, 14.0, 0.0, 0.0),
                                                  child: Text(
                                                    'JáChegou saldo',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          6.0, 2.0, 0.0, 0.0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            0.0),
                                                    child: Image.asset(
                                                      'assets/images/image_3F6C10EF-6A8F-40E9-B1B0-84166DE562D6_1760560804.png',
                                                      width: 45.0,
                                                      height: 45.0,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(325.0,
                                                                12.0, 0.0, 0.0),
                                                    child: Icon(
                                                      Icons
                                                          .navigate_next_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      size: 24.0,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
