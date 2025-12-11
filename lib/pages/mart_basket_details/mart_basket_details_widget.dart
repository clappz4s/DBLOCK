import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/mart_delivery_fee_info_widget.dart';
import '/components/mart_fee_order_fee_info_widget.dart';
import '/componnents/header_icon_plus/header_icon_plus_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mart_basket_details_model.dart';
export 'mart_basket_details_model.dart';

class MartBasketDetailsWidget extends StatefulWidget {
  const MartBasketDetailsWidget({
    super.key,
    required this.martRefParam,
    required this.summaryBasketParam,
    required this.martTotalitesmParam,
  });

  final DocumentReference? martRefParam;
  final DocumentReference? summaryBasketParam;
  final int? martTotalitesmParam;

  static String routeName = 'martBasketDetails';
  static String routePath = '/martBasketDetails';

  @override
  State<MartBasketDetailsWidget> createState() =>
      _MartBasketDetailsWidgetState();
}

class _MartBasketDetailsWidgetState extends State<MartBasketDetailsWidget> {
  late MartBasketDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MartBasketDetailsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // totalItemsInCart
      _model.martTotalitemsVariable = widget!.martTotalitesmParam;
      safeSetState(() {});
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
    return StreamBuilder<List<CartRecord>>(
      stream: queryCartRecord(
        queryBuilder: (cartRecord) => cartRecord
            .where(
              'userRef',
              isEqualTo: currentUserReference,
            )
            .where(
              'martRef',
              isEqualTo: widget!.martRefParam,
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
        List<CartRecord> martBasketDetailsCartRecordList = snapshot.data!;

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
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 50.0, 16.0, 0.0),
                  child: StreamBuilder<MartRecord>(
                    stream: MartRecord.getDocument(widget!.martRefParam!),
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

                      final headerIconPlusMartRecord = snapshot.data!;

                      return wrapWithModel(
                        model: _model.headerIconPlusModel,
                        updateCallback: () => safeSetState(() {}),
                        child: HeaderIconPlusWidget(
                          title: headerIconPlusMartRecord.mName,
                          iconLeft: Icon(
                            Icons.arrow_back,
                          ),
                          iconRight: Icon(
                            Icons.ios_share,
                          ),
                          rightIconAction: () async {},
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
                  child: StreamBuilder<List<MartFeesRecord>>(
                    stream: queryMartFeesRecord(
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
                      List<MartFeesRecord> stackMartFeesRecordList =
                          snapshot.data!;
                      final stackMartFeesRecord =
                          stackMartFeesRecordList.isNotEmpty
                              ? stackMartFeesRecordList.first
                              : null;

                      return Stack(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 50.0, 0.0, 0.0),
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
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              Container(
                                                width: double.infinity,
                                                height: 579.8,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      StreamBuilder<
                                                          List<CartRecord>>(
                                                        stream: queryCartRecord(
                                                          queryBuilder:
                                                              (cartRecord) =>
                                                                  cartRecord
                                                                      .where(
                                                                        'userRef',
                                                                        isEqualTo:
                                                                            currentUserReference,
                                                                      )
                                                                      .where(
                                                                        'martRef',
                                                                        isEqualTo:
                                                                            widget!.martRefParam,
                                                                      ),
                                                        )..listen((snapshot) {
                                                            List<CartRecord>
                                                                listViewCartRecordList =
                                                                snapshot;
                                                            if (_model.listViewPreviousSnapshot !=
                                                                    null &&
                                                                !const ListEquality(
                                                                        CartRecordDocumentEquality())
                                                                    .equals(
                                                                        listViewCartRecordList,
                                                                        _model
                                                                            .listViewPreviousSnapshot)) {
                                                              () async {
                                                                if (!(listViewCartRecordList
                                                                        .isNotEmpty)
                                                                    ? true
                                                                    : false) {
                                                                  context.pushNamed(
                                                                      BasketsWidget
                                                                          .routeName);
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              }();
                                                            }
                                                            _model.listViewPreviousSnapshot =
                                                                snapshot;
                                                          }),
                                                        builder: (context,
                                                            snapshot) {
                                                          // Customize what your widget looks like when it's loading.
                                                          if (!snapshot
                                                              .hasData) {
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
                                                          List<CartRecord>
                                                              listViewCartRecordList =
                                                              snapshot.data!;

                                                          return ListView
                                                              .builder(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            primary: false,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            itemCount:
                                                                listViewCartRecordList
                                                                    .length,
                                                            itemBuilder: (context,
                                                                listViewIndex) {
                                                              final listViewCartRecord =
                                                                  listViewCartRecordList[
                                                                      listViewIndex];
                                                              return Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                child: StreamBuilder<
                                                                    MartProductRecord>(
                                                                  stream: MartProductRecord
                                                                      .getDocument(
                                                                          listViewCartRecord
                                                                              .martProductRef!),
                                                                  builder: (context,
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
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final martProductMartProductRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return Container(
                                                                      height:
                                                                          112.0,
                                                                      child:
                                                                          Stack(
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                double.infinity,
                                                                            height:
                                                                                103.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                            ),
                                                                            child:
                                                                                Stack(
                                                                              children: [
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 14.0, 0.0, 0.0),
                                                                                  child: ClipRRect(
                                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                                    child: Image.network(
                                                                                      martProductMartProductRecord.pImage,
                                                                                      width: 81.0,
                                                                                      height: 75.0,
                                                                                      fit: BoxFit.cover,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(90.0, 8.0, 0.0, 0.0),
                                                                                  child: Container(
                                                                                    width: 167.4,
                                                                                    height: 85.0,
                                                                                    child: Stack(
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 54.0, 0.0, 0.0),
                                                                                          child: Row(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            children: [
                                                                                              Text(
                                                                                                '${formatNumber(
                                                                                                  listViewCartRecord.finalPrice,
                                                                                                  formatType: FormatType.decimal,
                                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                                )} Kz',
                                                                                                maxLines: 1,
                                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                      fontFamily: 'Gilroy',
                                                                                                      color: FlutterFlowTheme.of(context).inkLight,
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                    ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                                                                                          child: Row(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            children: [
                                                                                              Flexible(
                                                                                                child: Text(
                                                                                                  martProductMartProductRecord.pName,
                                                                                                  maxLines: 2,
                                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                        fontFamily: 'Gilroy',
                                                                                                        color: Colors.black,
                                                                                                        fontSize: 15.0,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FontWeight.bold,
                                                                                                      ),
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment:
                                                                                AlignmentDirectional(1.0, -1.0),
                                                                            child:
                                                                                Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 39.0, 16.0, 0.0),
                                                                              child: Container(
                                                                                width: 84.0,
                                                                                height: 30.0,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).primary,
                                                                                  borderRadius: BorderRadius.circular(16.0),
                                                                                ),
                                                                                child: Stack(
                                                                                  children: [
                                                                                    Align(
                                                                                      alignment: AlignmentDirectional(0.0, 0.0),
                                                                                      child: Text(
                                                                                        listViewCartRecord.quantity.toString(),
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              fontFamily: 'Gilroy',
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              letterSpacing: 0.0,
                                                                                            ),
                                                                                      ),
                                                                                    ),
                                                                                    if (listViewCartRecord.quantity == 1 ? true : false)
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(7.0, 8.0, 0.0, 0.0),
                                                                                        child: InkWell(
                                                                                          splashColor: Colors.transparent,
                                                                                          focusColor: Colors.transparent,
                                                                                          hoverColor: Colors.transparent,
                                                                                          highlightColor: Colors.transparent,
                                                                                          onTap: () async {
                                                                                            // minus1ProductFromBasketSummary

                                                                                            await widget!.summaryBasketParam!.update({
                                                                                              ...mapToFirestore(
                                                                                                {
                                                                                                  'martTotal_items': FieldValue.increment(-(1)),
                                                                                                },
                                                                                              ),
                                                                                            });
                                                                                            // minues1ProductFromBasketPageLevl
                                                                                            _model.martTotalitemsVariable = _model.martTotalitemsVariable! + -1;
                                                                                            safeSetState(() {});
                                                                                            // deleteItemInCart
                                                                                            await listViewCartRecord.reference.delete();
                                                                                            // queryBasketCollection
                                                                                            _model.ii = await queryBasketSummaryRecordOnce(
                                                                                              queryBuilder: (basketSummaryRecord) => basketSummaryRecord
                                                                                                  .where(
                                                                                                    'userRef',
                                                                                                    isEqualTo: currentUserReference,
                                                                                                  )
                                                                                                  .where(
                                                                                                    'martRef',
                                                                                                    isEqualTo: widget!.martRefParam,
                                                                                                  ),
                                                                                              singleRecord: true,
                                                                                            ).then((s) => s.firstOrNull);
                                                                                            if (_model.ii!.martTotalItems < 1 ? true : false) {
                                                                                              // Delete
                                                                                              await _model.ii!.reference.delete();
                                                                                            }

                                                                                            safeSetState(() {});
                                                                                          },
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            child: FaIcon(
                                                                                              FontAwesomeIcons.trash,
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              size: 15.0,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    Padding(
                                                                                      padding: EdgeInsetsDirectional.fromSTEB(50.0, 5.5, 0.0, 0.0),
                                                                                      child: InkWell(
                                                                                        splashColor: Colors.transparent,
                                                                                        focusColor: Colors.transparent,
                                                                                        hoverColor: Colors.transparent,
                                                                                        highlightColor: Colors.transparent,
                                                                                        onTap: () async {
                                                                                          _model.updateRef = await queryCartRecordOnce(
                                                                                            queryBuilder: (cartRecord) => cartRecord
                                                                                                .where(
                                                                                                  'martProductRef',
                                                                                                  isEqualTo: martProductMartProductRecord.reference,
                                                                                                )
                                                                                                .where(
                                                                                                  'userRef',
                                                                                                  isEqualTo: currentUserReference,
                                                                                                ),
                                                                                            singleRecord: true,
                                                                                          ).then((s) => s.firstOrNull);
                                                                                          // addToQuanity

                                                                                          await _model.updateRef!.reference.update({
                                                                                            ...mapToFirestore(
                                                                                              {
                                                                                                'quantity': FieldValue.increment(1),
                                                                                                'finalPrice': FieldValue.increment(listViewCartRecord.ogMartProductPrice),
                                                                                                'martProductQty': FieldValue.increment(1),
                                                                                              },
                                                                                            ),
                                                                                          });

                                                                                          safeSetState(() {});
                                                                                        },
                                                                                        child: Container(
                                                                                          decoration: BoxDecoration(),
                                                                                          child: Icon(
                                                                                            Icons.add,
                                                                                            color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                            size: 19.0,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    if (listViewCartRecord.quantity == 1 ? false : true)
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(7.0, 1.5, 0.0, 0.0),
                                                                                        child: InkWell(
                                                                                          splashColor: Colors.transparent,
                                                                                          focusColor: Colors.transparent,
                                                                                          hoverColor: Colors.transparent,
                                                                                          highlightColor: Colors.transparent,
                                                                                          onTap: () async {
                                                                                            // updateQuanity

                                                                                            await listViewCartRecord.reference.update({
                                                                                              ...mapToFirestore(
                                                                                                {
                                                                                                  'quantity': FieldValue.increment(-(1)),
                                                                                                  'finalPrice': FieldValue.increment(-(listViewCartRecord.ogMartProductPrice)),
                                                                                                  'martProductQty': FieldValue.increment(-(1)),
                                                                                                },
                                                                                              ),
                                                                                            });
                                                                                          },
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            child: Icon(
                                                                                              Icons.minimize_sharp,
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              size: 17.0,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                  ],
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
                                                            },
                                                          );
                                                        },
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                1.0, 0.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      16.0,
                                                                      12.0),
                                                          child: StreamBuilder<
                                                              MartRecord>(
                                                            stream: MartRecord
                                                                .getDocument(widget!
                                                                    .martRefParam!),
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

                                                              final containerMartRecord =
                                                                  snapshot
                                                                      .data!;

                                                              return Container(
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: StreamBuilder<
                                                                    MartCategoryRecord>(
                                                                  stream: MartCategoryRecord
                                                                      .getDocument(
                                                                          containerMartRecord
                                                                              .mCategory!),
                                                                  builder: (context,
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
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final addmoreItemsButtonMartCategoryRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return FFButtonWidget(
                                                                      onPressed:
                                                                          () async {
                                                                        context
                                                                            .pushNamed(
                                                                          MartInfoWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'martRef':
                                                                                serializeParam(
                                                                              widget!.martRefParam,
                                                                              ParamType.DocumentReference,
                                                                            ),
                                                                            'selectedMartCategory':
                                                                                serializeParam(
                                                                              addmoreItemsButtonMartCategoryRecord.reference,
                                                                              ParamType.DocumentReference,
                                                                            ),
                                                                          }.withoutNulls,
                                                                        );
                                                                      },
                                                                      text:
                                                                          'Addicionar',
                                                                      icon:
                                                                          Icon(
                                                                        Icons
                                                                            .add,
                                                                        size:
                                                                            19.0,
                                                                      ),
                                                                      options:
                                                                          FFButtonOptions(
                                                                        width:
                                                                            130.0,
                                                                        height:
                                                                            35.0,
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            16.0,
                                                                            0.0,
                                                                            16.0,
                                                                            0.0),
                                                                        iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                        textStyle: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              fontSize: 15.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                            ),
                                                                        elevation:
                                                                            0.0,
                                                                        borderRadius:
                                                                            BorderRadius.circular(24.0),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: double.infinity,
                                                        height: 154.2,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                        ),
                                                        child: Stack(
                                                          children: [
                                                            Container(
                                                              width: double
                                                                  .infinity,
                                                              height: 3.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFFC7C7C7),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          16.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Container(
                                                                width: 187.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Text(
                                                                  'Subtotal',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Gilroy',
                                                                        color: Color(
                                                                            0xFF858585),
                                                                        fontSize:
                                                                            15.5,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        16.0,
                                                                        16.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 169.0,
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child: Text(
                                                                    '${functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!).toString()} Kz',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .end,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Gilroy',
                                                                          color:
                                                                              Color(0xFF858585),
                                                                          fontSize:
                                                                              15.5,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          42.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Container(
                                                                width: 187.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Stack(
                                                                  children: [
                                                                    Text(
                                                                      'Taxa de entrega',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'Gilroy',
                                                                            color:
                                                                                Color(0xFF858585),
                                                                            fontSize:
                                                                                15.5,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                          ),
                                                                    ),
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          120.0,
                                                                          2.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          await showModalBottomSheet(
                                                                            isScrollControlled:
                                                                                true,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            enableDrag:
                                                                                false,
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (context) {
                                                                              return GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(context).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: Padding(
                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                  child: MartDeliveryFeeInfoWidget(
                                                                                    martRef: widget!.martRefParam!,
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ).then((value) =>
                                                                              safeSetState(() {}));
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .info_outline,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          size:
                                                                              16.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          67.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Container(
                                                                width: 187.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Stack(
                                                                  children: [
                                                                    Text(
                                                                      'Taxas',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'Gilroy',
                                                                            color:
                                                                                Color(0xFF858585),
                                                                            fontSize:
                                                                                15.5,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                          ),
                                                                    ),
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          48.0,
                                                                          2.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          await showModalBottomSheet(
                                                                            isScrollControlled:
                                                                                true,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            enableDrag:
                                                                                false,
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (context) {
                                                                              return GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(context).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: Padding(
                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                  child: MartFeeOrderFeeInfoWidget(
                                                                                    martRef: widget!.martRefParam!,
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ).then((value) =>
                                                                              safeSetState(() {}));
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .info_outlined,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          size:
                                                                              16.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          95.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Container(
                                                                width: 187.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Text(
                                                                  'Total',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'Gilroy',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                        fontSize:
                                                                            17.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        42.0,
                                                                        16.0,
                                                                        0.0),
                                                                child: StreamBuilder<
                                                                    MartRecord>(
                                                                  stream: MartRecord
                                                                      .getDocument(
                                                                          widget!
                                                                              .martRefParam!),
                                                                  builder: (context,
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
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final deliveryFeeValueContainerMartRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return Container(
                                                                      width:
                                                                          169.0,
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child:
                                                                          AuthUserStreamWidget(
                                                                        builder:
                                                                            (context) =>
                                                                                Text(
                                                                          '${currentUserDocument?.rawLocation != null ? formatNumber(
                                                                              functions.calculateDeliveryFee(currentUserDocument!.rawLocation!, deliveryFeeValueContainerMartRecord.rawLocation!, deliveryFeeValueContainerMartRecord.mBaseFee, deliveryFeeValueContainerMartRecord.perKmFee),
                                                                              formatType: FormatType.decimal,
                                                                              decimalType: DecimalType.periodDecimal,
                                                                            ) : '0'} Kz',
                                                                          textAlign:
                                                                              TextAlign.end,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: Color(0xFF858585),
                                                                                fontSize: 15.5,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        67.0,
                                                                        16.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 169.0,
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child: Text(
                                                                    '${formatNumber(
                                                                      functions.calculateTotalServiceFee(
                                                                          functions.calculateMartSmallOrderFee(
                                                                              functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!,
                                                                              stackMartFeesRecord!.smallOrderThreshold,
                                                                              stackMartFeesRecord!.smallOrderFee),
                                                                          functions.calculateMartServiceFee(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, stackMartFeesRecord!.serviceFeeMin, stackMartFeesRecord!.serviceFeeMax, stackMartFeesRecord!.serviceFeePercent)),
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    )} Kz',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .end,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'Gilroy',
                                                                          color:
                                                                              Color(0xFF858585),
                                                                          fontSize:
                                                                              15.5,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        95.0,
                                                                        16.0,
                                                                        0.0),
                                                                child: StreamBuilder<
                                                                    MartRecord>(
                                                                  stream: MartRecord
                                                                      .getDocument(
                                                                          widget!
                                                                              .martRefParam!),
                                                                  builder: (context,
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
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final feeValueContainerMartRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return Container(
                                                                      width:
                                                                          169.0,
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child:
                                                                          AuthUserStreamWidget(
                                                                        builder:
                                                                            (context) =>
                                                                                Text(
                                                                          '${formatNumber(
                                                                            functions.calculateOrderTotal(
                                                                                functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!,
                                                                                currentUserDocument?.rawLocation != null ? functions.calculateDeliveryFee(currentUserDocument!.rawLocation!, feeValueContainerMartRecord.rawLocation!, feeValueContainerMartRecord.mBaseFee, feeValueContainerMartRecord.perKmFee) : 0.0,
                                                                                functions.calculateMartServiceFee(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, stackMartFeesRecord!.serviceFeeMin, stackMartFeesRecord!.serviceFeeMax, stackMartFeesRecord!.serviceFeePercent),
                                                                                functions.calculateMartSmallOrderFee(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, stackMartFeesRecord!.smallOrderThreshold, stackMartFeesRecord!.smallOrderFee)),
                                                                            formatType:
                                                                                FormatType.decimal,
                                                                            decimalType:
                                                                                DecimalType.periodDecimal,
                                                                          )} Kz',
                                                                          textAlign:
                                                                              TextAlign.end,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: 17.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ]
                                            .divide(SizedBox(height: 16.0))
                                            .addToStart(SizedBox(height: 24.0)),
                                      ),
                                    ),
                                  ),
                                  StreamBuilder<List<DeliveryFeesRecord>>(
                                    stream: queryDeliveryFeesRecord(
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
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<DeliveryFeesRecord>
                                          stackDeliveryFeesRecordList =
                                          snapshot.data!;
                                      final stackDeliveryFeesRecord =
                                          stackDeliveryFeesRecordList.isNotEmpty
                                              ? stackDeliveryFeesRecordList
                                                  .first
                                              : null;

                                      return Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 650.0, 0.0, 0.0),
                                              child: StreamBuilder<MartRecord>(
                                                stream: MartRecord.getDocument(
                                                    widget!.martRefParam!),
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

                                                  final goToCheckoutContainerMartRecord =
                                                      snapshot.data!;

                                                  return Container(
                                                    width: 400.4,
                                                    height: 61.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: StreamBuilder<
                                                        List<CartRecord>>(
                                                      stream: queryCartRecord(
                                                        queryBuilder:
                                                            (cartRecord) =>
                                                                cartRecord
                                                                    .where(
                                                                      'userRef',
                                                                      isEqualTo:
                                                                          currentUserReference,
                                                                    )
                                                                    .where(
                                                                      'martRef',
                                                                      isEqualTo:
                                                                          widget!
                                                                              .martRefParam,
                                                                    ),
                                                      ),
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
                                                        List<CartRecord>
                                                            stackCartRecordList =
                                                            snapshot.data!;

                                                        return Stack(
                                                          children: List.generate(
                                                              stackCartRecordList
                                                                  .length,
                                                              (stackIndex) {
                                                            final stackCartRecord =
                                                                stackCartRecordList[
                                                                    stackIndex];
                                                            return Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                child: StreamBuilder<
                                                                    MartProductRecord>(
                                                                  stream: MartProductRecord
                                                                      .getDocument(
                                                                          stackCartRecord
                                                                              .martProductRef!),
                                                                  builder: (context,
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
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }

                                                                    final buttonMartProductRecord =
                                                                        snapshot
                                                                            .data!;

                                                                    return FFButtonWidget(
                                                                      onPressed:
                                                                          () async {
                                                                        if (currentUserDocument?.rawLocation !=
                                                                                null
                                                                            ? true
                                                                            : false) {
                                                                          // fetchOrdersPage
                                                                          _model.check =
                                                                              await queryOrdersRecordOnce(
                                                                            queryBuilder: (ordersRecord) => ordersRecord
                                                                                .where(
                                                                                  'userRef',
                                                                                  isEqualTo: currentUserReference,
                                                                                )
                                                                                .where(
                                                                                  'status',
                                                                                  isEqualTo: 'Pendente',
                                                                                ),
                                                                          );
                                                                          if (_model.check?.elementAtOrNull(0)?.status == 'Pendente'
                                                                              ? true
                                                                              : false) {
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              SnackBar(
                                                                                content: Text(
                                                                                  'You have an on going order',
                                                                                  style: TextStyle(
                                                                                    color: FlutterFlowTheme.of(context).primaryText,
                                                                                  ),
                                                                                ),
                                                                                duration: Duration(milliseconds: 4000),
                                                                                backgroundColor: FlutterFlowTheme.of(context).secondary,
                                                                              ),
                                                                            );
                                                                          } else {
                                                                            _model.cartREF =
                                                                                await queryCartRecordOnce(
                                                                              queryBuilder: (cartRecord) => cartRecord
                                                                                  .where(
                                                                                    'userRef',
                                                                                    isEqualTo: currentUserReference,
                                                                                  )
                                                                                  .where(
                                                                                    'martRef',
                                                                                    isEqualTo: widget!.martRefParam,
                                                                                  ),
                                                                            );
                                                                            // goToPaymentMethod

                                                                            context.pushNamed(
                                                                              PaymentMethodWidget.routeName,
                                                                              queryParameters: {
                                                                                'clientTotal': serializeParam(
                                                                                  functions.calculateOrderTotal(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, functions.calculateDeliveryFee(currentUserDocument!.rawLocation!, goToCheckoutContainerMartRecord.rawLocation!, goToCheckoutContainerMartRecord.mBaseFee, goToCheckoutContainerMartRecord.perKmFee), functions.calculateMartServiceFee(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, stackMartFeesRecord!.serviceFeeMin, stackMartFeesRecord!.serviceFeeMax, stackMartFeesRecord!.serviceFeePercent), functions.calculateMartSmallOrderFee(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, stackMartFeesRecord!.smallOrderThreshold, stackMartFeesRecord!.smallOrderFee)),
                                                                                  ParamType.double,
                                                                                ),
                                                                                'amountOwedToDriver': serializeParam(
                                                                                  functions.amountPayedToDriver(functions.calculateDeliveryFee(currentUserDocument!.rawLocation!, goToCheckoutContainerMartRecord.rawLocation!, goToCheckoutContainerMartRecord.mBaseFee, goToCheckoutContainerMartRecord.perKmFee), functions.calculateDeliveryComission(functions.calculateDeliveryFee(currentUserDocument!.rawLocation!, goToCheckoutContainerMartRecord.rawLocation!, goToCheckoutContainerMartRecord.mBaseFee, goToCheckoutContainerMartRecord.perKmFee), stackDeliveryFeesRecord!.comissionPercentage)),
                                                                                  ParamType.double,
                                                                                ),
                                                                                'amountOwedToMart': serializeParam(
                                                                                  functions.amountPayedToMart(functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!, functions.martComissionCalculator(goToCheckoutContainerMartRecord.comissionPercent, goToCheckoutContainerMartRecord.minimumComissionFee, functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!)!)),
                                                                                  ParamType.double,
                                                                                ),
                                                                                'cartRef': serializeParam(
                                                                                  _model.cartREF?.firstOrNull?.reference,
                                                                                  ParamType.DocumentReference,
                                                                                ),
                                                                                'martbasketSummary': serializeParam(
                                                                                  widget!.summaryBasketParam,
                                                                                  ParamType.DocumentReference,
                                                                                ),
                                                                                'martRef': serializeParam(
                                                                                  goToCheckoutContainerMartRecord.reference,
                                                                                  ParamType.DocumentReference,
                                                                                ),
                                                                                'clientMartSubtotal': serializeParam(
                                                                                  functions.calculateMartSubtotal(martBasketDetailsCartRecordList.toList(), widget!.martRefParam!),
                                                                                  ParamType.double,
                                                                                ),
                                                                              }.withoutNulls,
                                                                            );
                                                                          }
                                                                        } else {
                                                                          // goToAddAdress

                                                                          context
                                                                              .pushNamed(AddAddressWidget.routeName);
                                                                        }

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      text:
                                                                          'Finalizar compra',
                                                                      options:
                                                                          FFButtonOptions(
                                                                        width: double
                                                                            .infinity,
                                                                        height:
                                                                            46.0,
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            17.0,
                                                                            0.0,
                                                                            17.0,
                                                                            0.0),
                                                                        iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                        textStyle: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .override(
                                                                              fontFamily: 'Gilroy',
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                        elevation:
                                                                            0.0,
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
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
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
