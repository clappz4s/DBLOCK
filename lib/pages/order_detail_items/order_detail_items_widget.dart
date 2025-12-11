import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/loading_info_widget.dart';
import '/components/loading_widget.dart';
import '/componnents/empty_card/empty_card_widget.dart';
import '/componnents/header/header_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'order_detail_items_model.dart';
export 'order_detail_items_model.dart';

class OrderDetailItemsWidget extends StatefulWidget {
  const OrderDetailItemsWidget({super.key});

  static String routeName = 'OrderDetailItems';
  static String routePath = '/orderDetailItems';

  @override
  State<OrderDetailItemsWidget> createState() => _OrderDetailItemsWidgetState();
}

class _OrderDetailItemsWidgetState extends State<OrderDetailItemsWidget> {
  late OrderDetailItemsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrderDetailItemsModel());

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
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            wrapWithModel(
                              model: _model.headerModel,
                              updateCallback: () => safeSetState(() {}),
                              child: HeaderWidget(
                                title: 'Entregas',
                                showBackIcon: true,
                              ),
                            ),
                            SingleChildScrollView(
                              primary: false,
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Wrap(
                                    spacing: 0.0,
                                    runSpacing: 0.0,
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.horizontal,
                                    runAlignment: WrapAlignment.start,
                                    verticalDirection: VerticalDirection.down,
                                    clipBehavior: Clip.none,
                                    children: [
                                      StreamBuilder<List<OrdersRecord>>(
                                        stream: queryOrdersRecord(
                                          queryBuilder: (ordersRecord) =>
                                              ordersRecord
                                                  .where(
                                                    'orderBy',
                                                    isEqualTo:
                                                        currentUserReference,
                                                  )
                                                  .where(
                                                    'status',
                                                    isEqualTo: 'Entregue',
                                                  ),
                                        ),
                                        builder: (context, snapshot) {
                                          // Customize what your widget looks like when it's loading.
                                          if (!snapshot.hasData) {
                                            return Container(
                                              height: 536.0,
                                              child: LoadingInfoWidget(),
                                            );
                                          }
                                          List<OrdersRecord>
                                              driverOrdersListviewOrdersRecordList =
                                              snapshot.data!;

                                          return ListView.separated(
                                            padding: EdgeInsets.fromLTRB(
                                              0,
                                              0,
                                              0,
                                              16.0,
                                            ),
                                            primary: false,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            itemCount:
                                                driverOrdersListviewOrdersRecordList
                                                    .length,
                                            separatorBuilder: (_, __) =>
                                                SizedBox(height: 16.0),
                                            itemBuilder: (context,
                                                driverOrdersListviewIndex) {
                                              final driverOrdersListviewOrdersRecord =
                                                  driverOrdersListviewOrdersRecordList[
                                                      driverOrdersListviewIndex];
                                              return Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                child:
                                                    StreamBuilder<UserRecord>(
                                                  stream: UserRecord.getDocument(
                                                      driverOrdersListviewOrdersRecord
                                                          .userRef!),
                                                  builder: (context, snapshot) {
                                                    // Customize what your widget looks like when it's loading.
                                                    if (!snapshot.hasData) {
                                                      return Container(
                                                        height: 118.0,
                                                        child:
                                                            LoadingInfoWidget(),
                                                      );
                                                    }

                                                    final customerContainerUserRecord =
                                                        snapshot.data!;

                                                    return Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                width: 70.0,
                                                                height: 70.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  border: Border
                                                                      .all(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                    width: 2.0,
                                                                  ),
                                                                ),
                                                                child:
                                                                    Container(
                                                                  width: 70.0,
                                                                  height: 70.0,
                                                                  clipBehavior:
                                                                      Clip.antiAlias,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Image
                                                                      .network(
                                                                    customerContainerUserRecord
                                                                        .photoUrl,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                              Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Text(
                                                                        customerContainerUserRecord
                                                                            .firstName
                                                                            .maybeHandleOverflow(
                                                                          maxChars:
                                                                              14,
                                                                          replacement:
                                                                              '…',
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                              fontSize: 17.0,
                                                                              letterSpacing: 0.0,
                                                                              lineHeight: 0.0,
                                                                            ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  StreamBuilder<
                                                                      List<
                                                                          TrackingRecord>>(
                                                                    stream:
                                                                        queryTrackingRecord(
                                                                      queryBuilder:
                                                                          (trackingRecord) =>
                                                                              trackingRecord.where(
                                                                        'orderRef',
                                                                        isEqualTo:
                                                                            driverOrdersListviewOrdersRecord.reference,
                                                                      ),
                                                                      singleRecord:
                                                                          true,
                                                                    ),
                                                                    builder:
                                                                        (context,
                                                                            snapshot) {
                                                                      // Customize what your widget looks like when it's loading.
                                                                      if (!snapshot
                                                                          .hasData) {
                                                                        return Center(
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                50.0,
                                                                            height:
                                                                                50.0,
                                                                            child:
                                                                                CircularProgressIndicator(
                                                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                                                FlutterFlowTheme.of(context).primary,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }
                                                                      List<TrackingRecord>
                                                                          customerLocationRowTrackingRecordList =
                                                                          snapshot
                                                                              .data!;
                                                                      // Return an empty Container when the item does not exist.
                                                                      if (snapshot
                                                                          .data!
                                                                          .isEmpty) {
                                                                        return Container();
                                                                      }
                                                                      final customerLocationRowTrackingRecord = customerLocationRowTrackingRecordList
                                                                              .isNotEmpty
                                                                          ? customerLocationRowTrackingRecordList
                                                                              .first
                                                                          : null;

                                                                      return Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          FutureBuilder<
                                                                              ApiCallResponse>(
                                                                            future:
                                                                                ReverseGeocodeCall.call(
                                                                              latlng: functions.formatLatLng(customerLocationRowTrackingRecord!.destination!),
                                                                              apiKey: 'AIzaSyCx2rGeavtvXwi3EJ1_re4WHiumIE6Q-_c',
                                                                            ),
                                                                            builder:
                                                                                (context, snapshot) {
                                                                              // Customize what your widget looks like when it's loading.
                                                                              if (!snapshot.hasData) {
                                                                                return Container(
                                                                                  width: 40.0,
                                                                                  height: 30.0,
                                                                                  child: LoadingWidget(),
                                                                                );
                                                                              }
                                                                              final textReverseGeocodeResponse = snapshot.data!;

                                                                              return Text(
                                                                                '${valueOrDefault<String>(
                                                                                  ReverseGeocodeCall.streetName(
                                                                                    textReverseGeocodeResponse.jsonBody,
                                                                                  ),
                                                                                  'N/a',
                                                                                )}${(ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == 'Null') || (ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == null || ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == '') ? '' : ', '}${(ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == 'Null') || (ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == null || ReverseGeocodeCall.city(
                                                                                      textReverseGeocodeResponse.jsonBody,
                                                                                    ) == '') ? '' : ReverseGeocodeCall.city(
                                                                                    textReverseGeocodeResponse.jsonBody,
                                                                                  )}',
                                                                                maxLines: 2,
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      fontFamily: 'Gilroy',
                                                                                      color: FlutterFlowTheme.of(context).inkStandard,
                                                                                      letterSpacing: 0.0,
                                                                                    ),
                                                                              );
                                                                            },
                                                                          ),
                                                                        ].divide(SizedBox(width: 4.0)),
                                                                      );
                                                                    },
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Text(
                                                                        customerContainerUserRecord
                                                                            .phoneNumber,
                                                                        maxLines:
                                                                            2,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).inkStandard,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            4.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Text(
                                                                        driverOrdersListviewOrdersRecord
                                                                            .status,
                                                                        maxLines:
                                                                            2,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                      ),
                                                                      Container(
                                                                        width:
                                                                            3.0,
                                                                        height:
                                                                            3.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).inkStandard,
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        '${dateTimeFormat(
                                                                          "E, d MMM",
                                                                          driverOrdersListviewOrdersRecord
                                                                              .createdDate,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        )}. Às ${dateTimeFormat(
                                                                          "jm",
                                                                          driverOrdersListviewOrdersRecord
                                                                              .createdDate,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        )}',
                                                                        maxLines:
                                                                            2,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).inkStandard,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            4.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Text(
                                                                        '+${formatNumber(
                                                                          driverOrdersListviewOrdersRecord
                                                                              .deliveryFee,
                                                                          formatType:
                                                                              FormatType.decimal,
                                                                          decimalType:
                                                                              DecimalType.periodDecimal,
                                                                        )} Kz',
                                                                        maxLines:
                                                                            2,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).alternate,
                                                                              fontSize: 15.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            4.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        4.0)),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 14.0)),
                                                          ),
                                                          if (false)
                                                            InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                context
                                                                    .pushNamed(
                                                                  OrderDetailsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'orderRef':
                                                                        serializeParam(
                                                                      driverOrdersListviewOrdersRecord
                                                                          .reference,
                                                                      ParamType
                                                                          .DocumentReference,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              100.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          14.0,
                                                                          10.0,
                                                                          14.0,
                                                                          10.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          'Ver Pedido',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelLarge
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                fontSize: 15.0,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            10.0)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                        ].divide(SizedBox(
                                                            width: 0.0)),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  StreamBuilder<List<OrdersRecord>>(
                                    stream: queryOrdersRecord(
                                      queryBuilder: (ordersRecord) =>
                                          ordersRecord.where(
                                        'orderBy',
                                        isEqualTo: currentUserReference,
                                      ),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Container(
                                          height: 408.0,
                                          child: LoadingInfoWidget(),
                                        );
                                      }
                                      List<OrdersRecord>
                                          containerOrdersRecordList =
                                          snapshot.data!;

                                      return Container(
                                        decoration: BoxDecoration(),
                                        child: Visibility(
                                          visible: !(containerOrdersRecordList
                                              .isNotEmpty),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: wrapWithModel(
                                              model: _model.emptyCardModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              updateOnChange: true,
                                              child: EmptyCardWidget(
                                                photo:
                                                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-consumer-app-38yn7u/assets/n9kft5vhp1au/Screenshot_2024-03-10_at_15.42.01.png',
                                                title:
                                                    'Nenhuma entrega completa',
                                                description:
                                                    'Quando completares o teu primeiro pedido, ele aparecerá aqui.',
                                                buttonText: 'Procurar entregas',
                                                action: () async {
                                                  // Go To Home Page

                                                  context.pushNamed(
                                                      HomeWidget.routeName);
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ]
                                    .divide(SizedBox(height: 16.0))
                                    .addToStart(SizedBox(height: 24.0)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
