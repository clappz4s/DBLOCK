import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/clear_basket_bottom_sheet_mart_widget.dart';
import '/components/clear_basket_bottom_sheet_widget.dart';
import '/componnents/empty_card/empty_card_widget.dart';
import '/componnents/loading_animation/loading_animation_widget.dart';
import '/componnents/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'baskets_model.dart';
export 'baskets_model.dart';

class BasketsWidget extends StatefulWidget {
  const BasketsWidget({super.key});

  static String routeName = 'Baskets';
  static String routePath = '/baskets';

  @override
  State<BasketsWidget> createState() => _BasketsWidgetState();
}

class _BasketsWidgetState extends State<BasketsWidget> {
  late BasketsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BasketsModel());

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
        queryBuilder: (cartRecord) => cartRecord.where(
          'userRef',
          isEqualTo: currentUserReference,
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Colors.white,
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
        List<CartRecord> basketsCartRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Colors.white,
            body: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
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
                  List<RestaurantFeesRecord>
                      wholePageStackRestaurantFeesRecordList = snapshot.data!;
                  final wholePageStackRestaurantFeesRecord =
                      wholePageStackRestaurantFeesRecordList.isNotEmpty
                          ? wholePageStackRestaurantFeesRecordList.first
                          : null;

                  return Stack(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: FutureBuilder<int>(
                                  future: queryOrdersRecordCount(
                                    queryBuilder: (ordersRecord) =>
                                        ordersRecord.where(
                                      'status',
                                      isEqualTo: 'Pendente',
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
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    int containerCount = snapshot.data!;

                                    return Container(
                                      decoration: BoxDecoration(),
                                      child: SingleChildScrollView(
                                        primary: false,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  StreamBuilder<
                                                      List<IconsRecord>>(
                                                    stream: queryIconsRecord(
                                                      queryBuilder:
                                                          (iconsRecord) =>
                                                              iconsRecord.where(
                                                        'ordersIcon',
                                                        isNotEqualTo: null,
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
                                                      List<IconsRecord>
                                                          containerIconsRecordList =
                                                          snapshot.data!;

                                                      return InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          context.pushNamed(
                                                              OrderDetailItemsWidget
                                                                  .routeName);
                                                        },
                                                        child: Container(
                                                          width: 40.0,
                                                          height: 40.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .asset(
                                                                    'assets/images/image_465BEB6F-1CB9-4ADD-899F-24E24ED1B462_1760288282.gif',
                                                                    width: 40.0,
                                                                    height:
                                                                        40.0,
                                                                    fit: BoxFit
                                                                        .contain,
                                                                  ),
                                                                ),
                                                              ),
                                                              if (containerCount >=
                                                                  1)
                                                                FutureBuilder<
                                                                    int>(
                                                                  future:
                                                                      queryOrdersRecordCount(
                                                                    queryBuilder:
                                                                        (ordersRecord) =>
                                                                            ordersRecord.where(
                                                                      'status',
                                                                      isEqualTo:
                                                                          'Pendente',
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return LoadingAnimationWidget(
                                                                        width:
                                                                            15.0,
                                                                        height:
                                                                            15.0,
                                                                        loadingAnimationNumner1to20:
                                                                            1,
                                                                      );
                                                                    }
                                                                    int containerCount =
                                                                        snapshot
                                                                            .data!;

                                                                    return Container(
                                                                      width:
                                                                          15.0,
                                                                      height:
                                                                          15.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                        shape: BoxShape
                                                                            .circle,
                                                                      ),
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          formatNumber(
                                                                            containerCount,
                                                                            formatType:
                                                                                FormatType.custom,
                                                                            format:
                                                                                '',
                                                                            locale:
                                                                                '',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: 'Gilroy',
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                fontSize: 9.0,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (basketsCartRecordList.isNotEmpty
                                                ? false
                                                : true)
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 100.0, 0.0, 0.0),
                                                  child: wrapWithModel(
                                                    model:
                                                        _model.emptyCartModel,
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child: EmptyCardWidget(
                                                      photo:
                                                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/jm3tdtcnyq03/D8E70884-3A20-4FA3-A204-0FEBE542A69A_(1).png',
                                                      title:
                                                          'Opa! Carrinho  mais vazio que o\n teu estômago!',
                                                      description:
                                                          'Não sabes por onde começar? Espreita os restaurantes, temos opções para todos os gostos!',
                                                      buttonText: 'Tenho Fome!',
                                                      action: () async {},
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 16.0, 0.0, 16.0),
                                              child: Wrap(
                                                spacing: 0.0,
                                                runSpacing: 0.0,
                                                alignment: WrapAlignment.start,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                direction: Axis.horizontal,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                verticalDirection:
                                                    VerticalDirection.down,
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: StreamBuilder<
                                                        List<
                                                            BasketSummaryRecord>>(
                                                      stream:
                                                          queryBasketSummaryRecord(
                                                        queryBuilder: (basketSummaryRecord) =>
                                                            basketSummaryRecord
                                                                .where(
                                                                  'userRef',
                                                                  isEqualTo:
                                                                      currentUserReference,
                                                                )
                                                                .where(
                                                                  'total_items',
                                                                  isGreaterThan:
                                                                      0,
                                                                )
                                                                .orderBy(
                                                                    'total_items',
                                                                    descending:
                                                                        true),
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
                                                        List<BasketSummaryRecord>
                                                            restaurantColumnBasketSummaryRecordList =
                                                            snapshot.data!;

                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: List.generate(
                                                              restaurantColumnBasketSummaryRecordList
                                                                  .length,
                                                              (restaurantColumnIndex) {
                                                            final restaurantColumnBasketSummaryRecord =
                                                                restaurantColumnBasketSummaryRecordList[
                                                                    restaurantColumnIndex];
                                                            return Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          8.0),
                                                              child: StreamBuilder<
                                                                  RestaurantRecord>(
                                                                stream: RestaurantRecord
                                                                    .getDocument(
                                                                        restaurantColumnBasketSummaryRecord
                                                                            .restaurantRef!),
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

                                                                  final containerRestaurantRecord =
                                                                      snapshot
                                                                          .data!;

                                                                  return Container(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        250.8,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .accent3,
                                                                        width:
                                                                            2.5,
                                                                      ),
                                                                    ),
                                                                    child: FutureBuilder<
                                                                        ApiCallResponse>(
                                                                      future: GetOpenClosingTimeInfoCall
                                                                          .call(
                                                                        placeid:
                                                                            containerRestaurantRecord.placeId,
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
                                                                        final stackGetOpenClosingTimeInfoResponse =
                                                                            snapshot.data!;

                                                                        return Stack(
                                                                          children: [
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 137.0, 17.0, 0.0),
                                                                              child: FFButtonWidget(
                                                                                onPressed: (GetOpenClosingTimeInfoCall.openNow(
                                                                                          stackGetOpenClosingTimeInfoResponse.jsonBody,
                                                                                        ) ==
                                                                                        false)
                                                                                    ? null
                                                                                    : () async {
                                                                                        context.pushNamed(
                                                                                          BasketsDetailsWidget.routeName,
                                                                                          queryParameters: {
                                                                                            'restaurantRefParam': serializeParam(
                                                                                              containerRestaurantRecord.reference,
                                                                                              ParamType.DocumentReference,
                                                                                            ),
                                                                                            'summaryBasketParam': serializeParam(
                                                                                              restaurantColumnBasketSummaryRecord.reference,
                                                                                              ParamType.DocumentReference,
                                                                                            ),
                                                                                            'restaurantTotalitesmParam': serializeParam(
                                                                                              restaurantColumnBasketSummaryRecord.totalItems,
                                                                                              ParamType.int,
                                                                                            ),
                                                                                          }.withoutNulls,
                                                                                        );
                                                                                      },
                                                                                text: 'Ver Carrinho',
                                                                                options: FFButtonOptions(
                                                                                  width: double.infinity,
                                                                                  height: 45.0,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                  color: FlutterFlowTheme.of(context).primary,
                                                                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                        fontFamily: 'Gilroy',
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                  elevation: 0.0,
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                  disabledColor: FlutterFlowTheme.of(context).greyG200,
                                                                                  disabledTextColor: FlutterFlowTheme.of(context).primaryText,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 190.0, 17.0, 0.0),
                                                                              child: FFButtonWidget(
                                                                                onPressed: () async {
                                                                                  context.pushNamed(
                                                                                    StoreInfoWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'refRestaurant': serializeParam(
                                                                                        containerRestaurantRecord.reference,
                                                                                        ParamType.DocumentReference,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                },
                                                                                text: 'Ver Restaurante',
                                                                                options: FFButtonOptions(
                                                                                  width: double.infinity,
                                                                                  height: 45.0,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                  color: Color(0xFFD0D0D0),
                                                                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                        fontFamily: 'Gilroy',
                                                                                        color: FlutterFlowTheme.of(context).primaryText,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                  elevation: 0.0,
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 29.0, 0.0, 0.0),
                                                                              child: Container(
                                                                                width: 80.0,
                                                                                height: 80.0,
                                                                                clipBehavior: Clip.antiAlias,
                                                                                decoration: BoxDecoration(
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: CachedNetworkImage(
                                                                                  fadeInDuration: Duration(milliseconds: 500),
                                                                                  fadeOutDuration: Duration(milliseconds: 500),
                                                                                  imageUrl: containerRestaurantRecord.rImage,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Align(
                                                                              alignment: AlignmentDirectional(1.0, 0.0),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(300.0, 0.0, 17.0, 90.0),
                                                                                child: InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    await showModalBottomSheet(
                                                                                      isScrollControlled: true,
                                                                                      backgroundColor: Colors.transparent,
                                                                                      enableDrag: false,
                                                                                      context: context,
                                                                                      builder: (context) {
                                                                                        return GestureDetector(
                                                                                          onTap: () {
                                                                                            FocusScope.of(context).unfocus();
                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                          },
                                                                                          child: Padding(
                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                            child: ClearBasketBottomSheetWidget(
                                                                                              baskeSummaryRef: restaurantColumnBasketSummaryRecord.reference,
                                                                                              restaurantRef: containerRestaurantRecord.reference,
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                    ).then((value) => safeSetState(() {}));
                                                                                  },
                                                                                  child: Container(
                                                                                    width: 30.0,
                                                                                    height: 30.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: FlutterFlowTheme.of(context).primary,
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    child: Icon(
                                                                                      Icons.keyboard_control_rounded,
                                                                                      color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      size: 20.0,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(110.0, 30.0, 0.0, 0.0),
                                                                              child: Container(
                                                                                width: 190.0,
                                                                                height: 85.0,
                                                                                child: Stack(
                                                                                  children: [
                                                                                    Wrap(
                                                                                      spacing: 0.0,
                                                                                      runSpacing: 0.0,
                                                                                      alignment: WrapAlignment.start,
                                                                                      crossAxisAlignment: WrapCrossAlignment.start,
                                                                                      direction: Axis.horizontal,
                                                                                      runAlignment: WrapAlignment.start,
                                                                                      verticalDirection: VerticalDirection.down,
                                                                                      clipBehavior: Clip.none,
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
                                                                                          child: Row(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            children: [
                                                                                              Container(
                                                                                                decoration: BoxDecoration(),
                                                                                                child: Text(
                                                                                                  containerRestaurantRecord.rName.maybeHandleOverflow(
                                                                                                    maxChars: 18,
                                                                                                    replacement: '…',
                                                                                                  ),
                                                                                                  textAlign: TextAlign.start,
                                                                                                  maxLines: 1,
                                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                        fontFamily: 'Gilroy',
                                                                                                        color: FlutterFlowTheme.of(context).primary,
                                                                                                        fontSize: 15.0,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FontWeight.bold,
                                                                                                        lineHeight: 0.0,
                                                                                                      ),
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              decoration: BoxDecoration(),
                                                                                              child: Text(
                                                                                                '${restaurantColumnBasketSummaryRecord.totalItems.toString()} iten(s) • ${formatNumber(
                                                                                                  functions.calculateSubtotal(basketsCartRecordList.toList(), containerRestaurantRecord.reference),
                                                                                                  formatType: FormatType.decimal,
                                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                                )} Kz'
                                                                                                    .maybeHandleOverflow(
                                                                                                  maxChars: 22,
                                                                                                  replacement: '…',
                                                                                                ),
                                                                                                maxLines: 1,
                                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                      fontFamily: 'Gilroy',
                                                                                                      color: Color(0xFF636363),
                                                                                                      fontSize: 14.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              decoration: BoxDecoration(),
                                                                                              child: AuthUserStreamWidget(
                                                                                                builder: (context) => Text(
                                                                                                  '${currentUserDocument?.rawLocation != null ? valueOrDefault(currentUserDocument?.userStreetAdress, '') : 'Sem endereço'}${currentUserDocument?.rawLocation != null ? '? ' : ''}${currentUserDocument?.rawLocation != null ? 'Já vai cair aí!' : ''}'.maybeHandleOverflow(
                                                                                                    maxChars: 22,
                                                                                                    replacement: '…',
                                                                                                  ),
                                                                                                  maxLines: 1,
                                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                        fontFamily: 'Gilroy',
                                                                                                        color: Color(0xFF636363),
                                                                                                        fontSize: 14.0,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        lineHeight: 0.0,
                                                                                                      ),
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        StreamBuilder<List<CartRecord>>(
                                                                                          stream: queryCartRecord(
                                                                                            queryBuilder: (cartRecord) => cartRecord
                                                                                                .where(
                                                                                                  'userRef',
                                                                                                  isEqualTo: currentUserReference,
                                                                                                )
                                                                                                .where(
                                                                                                  'restaurantRef',
                                                                                                  isEqualTo: containerRestaurantRecord.reference,
                                                                                                ),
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
                                                                                            List<CartRecord> restaurantAvailabilityRowCartRecordList = snapshot.data!;
                                                                                            final restaurantAvailabilityRowCartRecord = restaurantAvailabilityRowCartRecordList.isNotEmpty ? restaurantAvailabilityRowCartRecordList.first : null;

                                                                                            return Row(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: [
                                                                                                FutureBuilder<ApiCallResponse>(
                                                                                                  future: GetOpenClosingTimeInfoCall.call(
                                                                                                    placeid: containerRestaurantRecord.placeId,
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
                                                                                                    final containerGetOpenClosingTimeInfoResponse = snapshot.data!;

                                                                                                    return Container(
                                                                                                      decoration: BoxDecoration(),
                                                                                                      child: Text(
                                                                                                        '${valueOrDefault<String>(
                                                                                                          restaurantAvailabilityRowCartRecord?.orderMode,
                                                                                                          'Escolhe um método de entrega',
                                                                                                        )} ${GetOpenClosingTimeInfoCall.openNow(
                                                                                                              containerGetOpenClosingTimeInfoResponse.jsonBody,
                                                                                                            ) != null ? 'disponível' : 'indisponível'}',
                                                                                                        maxLines: 1,
                                                                                                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                              fontFamily: 'Gilroy',
                                                                                                              color: Color(0xFF363636),
                                                                                                              fontSize: 14.0,
                                                                                                              letterSpacing: 0.0,
                                                                                                              fontWeight: FontWeight.bold,
                                                                                                            ),
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ),
                                                                                              ],
                                                                                            );
                                                                                          },
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: StreamBuilder<
                                                        List<
                                                            BasketSummaryRecord>>(
                                                      stream:
                                                          queryBasketSummaryRecord(
                                                        queryBuilder: (basketSummaryRecord) =>
                                                            basketSummaryRecord
                                                                .where(
                                                                  'userRef',
                                                                  isEqualTo:
                                                                      currentUserReference,
                                                                )
                                                                .where(
                                                                  'martTotal_items',
                                                                  isGreaterThan:
                                                                      0,
                                                                )
                                                                .orderBy(
                                                                    'martTotal_items',
                                                                    descending:
                                                                        true),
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
                                                        List<BasketSummaryRecord>
                                                            martColumnBasketSummaryRecordList =
                                                            snapshot.data!;

                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: List.generate(
                                                              martColumnBasketSummaryRecordList
                                                                  .length,
                                                              (martColumnIndex) {
                                                            final martColumnBasketSummaryRecord =
                                                                martColumnBasketSummaryRecordList[
                                                                    martColumnIndex];
                                                            return Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          8.0),
                                                              child:
                                                                  StreamBuilder<
                                                                      MartRecord>(
                                                                stream: MartRecord
                                                                    .getDocument(
                                                                        martColumnBasketSummaryRecord
                                                                            .martRef!),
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

                                                                  final containerMartRecord =
                                                                      snapshot
                                                                          .data!;

                                                                  return Container(
                                                                    width: double
                                                                        .infinity,
                                                                    height:
                                                                        250.8,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .accent3,
                                                                        width:
                                                                            2.5,
                                                                      ),
                                                                    ),
                                                                    child: FutureBuilder<
                                                                        ApiCallResponse>(
                                                                      future: GetOpenClosingTimeInfoCall
                                                                          .call(
                                                                        placeid:
                                                                            containerMartRecord.placeId,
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
                                                                        final stackGetOpenClosingTimeInfoResponse =
                                                                            snapshot.data!;

                                                                        return Stack(
                                                                          children: [
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 137.0, 17.0, 0.0),
                                                                              child: FFButtonWidget(
                                                                                onPressed: (GetOpenClosingTimeInfoCall.openNow(
                                                                                          stackGetOpenClosingTimeInfoResponse.jsonBody,
                                                                                        ) ==
                                                                                        false)
                                                                                    ? null
                                                                                    : () async {
                                                                                        context.pushNamed(
                                                                                          MartBasketDetailsWidget.routeName,
                                                                                          queryParameters: {
                                                                                            'martRefParam': serializeParam(
                                                                                              containerMartRecord.reference,
                                                                                              ParamType.DocumentReference,
                                                                                            ),
                                                                                            'summaryBasketParam': serializeParam(
                                                                                              martColumnBasketSummaryRecord.reference,
                                                                                              ParamType.DocumentReference,
                                                                                            ),
                                                                                            'martTotalitesmParam': serializeParam(
                                                                                              martColumnBasketSummaryRecord.martTotalItems,
                                                                                              ParamType.int,
                                                                                            ),
                                                                                          }.withoutNulls,
                                                                                        );
                                                                                      },
                                                                                text: 'Ver Carrinho',
                                                                                options: FFButtonOptions(
                                                                                  width: double.infinity,
                                                                                  height: 45.0,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                  color: FlutterFlowTheme.of(context).primary,
                                                                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                        fontFamily: 'Gilroy',
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.bold,
                                                                                      ),
                                                                                  elevation: 0.0,
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                  disabledColor: FlutterFlowTheme.of(context).greyG300,
                                                                                  disabledTextColor: FlutterFlowTheme.of(context).primaryText,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 190.0, 17.0, 0.0),
                                                                              child: StreamBuilder<MartCategoryRecord>(
                                                                                stream: MartCategoryRecord.getDocument(containerMartRecord.mCategory!),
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

                                                                                  final buttonMartCategoryRecord = snapshot.data!;

                                                                                  return FFButtonWidget(
                                                                                    onPressed: () async {
                                                                                      context.pushNamed(
                                                                                        MartInfoWidget.routeName,
                                                                                        queryParameters: {
                                                                                          'martRef': serializeParam(
                                                                                            containerMartRecord.reference,
                                                                                            ParamType.DocumentReference,
                                                                                          ),
                                                                                          'selectedMartCategory': serializeParam(
                                                                                            buttonMartCategoryRecord.reference,
                                                                                            ParamType.DocumentReference,
                                                                                          ),
                                                                                        }.withoutNulls,
                                                                                      );
                                                                                    },
                                                                                    text: 'Ver ${buttonMartCategoryRecord.cName}',
                                                                                    options: FFButtonOptions(
                                                                                      width: double.infinity,
                                                                                      height: 45.0,
                                                                                      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                      color: Color(0xFFD0D0D0),
                                                                                      textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                            fontFamily: 'Gilroy',
                                                                                            color: FlutterFlowTheme.of(context).primaryText,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.bold,
                                                                                          ),
                                                                                      elevation: 0.0,
                                                                                      borderRadius: BorderRadius.circular(8.0),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(17.0, 26.0, 0.0, 0.0),
                                                                              child: Container(
                                                                                width: 80.0,
                                                                                height: 80.0,
                                                                                clipBehavior: Clip.antiAlias,
                                                                                decoration: BoxDecoration(
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: CachedNetworkImage(
                                                                                  fadeInDuration: Duration(milliseconds: 500),
                                                                                  fadeOutDuration: Duration(milliseconds: 500),
                                                                                  imageUrl: containerMartRecord.mImage,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Align(
                                                                              alignment: AlignmentDirectional(1.0, 0.0),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(300.0, 0.0, 17.0, 90.0),
                                                                                child: InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    await showModalBottomSheet(
                                                                                      isScrollControlled: true,
                                                                                      backgroundColor: Colors.transparent,
                                                                                      enableDrag: false,
                                                                                      context: context,
                                                                                      builder: (context) {
                                                                                        return GestureDetector(
                                                                                          onTap: () {
                                                                                            FocusScope.of(context).unfocus();
                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                          },
                                                                                          child: Padding(
                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                            child: ClearBasketBottomSheetMartWidget(
                                                                                              basketSummary: martColumnBasketSummaryRecord.reference,
                                                                                              martRef: martColumnBasketSummaryRecord.martRef!,
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                    ).then((value) => safeSetState(() {}));
                                                                                  },
                                                                                  child: Container(
                                                                                    width: 30.0,
                                                                                    height: 30.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: FlutterFlowTheme.of(context).primary,
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    child: Icon(
                                                                                      Icons.keyboard_control_rounded,
                                                                                      color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      size: 20.0,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(110.0, 30.0, 0.0, 0.0),
                                                                              child: Container(
                                                                                width: 190.0,
                                                                                height: 85.0,
                                                                                child: Stack(
                                                                                  children: [
                                                                                    Wrap(
                                                                                      spacing: 0.0,
                                                                                      runSpacing: 0.0,
                                                                                      alignment: WrapAlignment.start,
                                                                                      crossAxisAlignment: WrapCrossAlignment.start,
                                                                                      direction: Axis.horizontal,
                                                                                      runAlignment: WrapAlignment.start,
                                                                                      verticalDirection: VerticalDirection.down,
                                                                                      clipBehavior: Clip.none,
                                                                                      children: [
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              decoration: BoxDecoration(),
                                                                                              child: Text(
                                                                                                containerMartRecord.mName.maybeHandleOverflow(
                                                                                                  maxChars: 18,
                                                                                                  replacement: '…',
                                                                                                ),
                                                                                                textAlign: TextAlign.start,
                                                                                                maxLines: 1,
                                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                      fontFamily: 'Gilroy',
                                                                                                      color: FlutterFlowTheme.of(context).primary,
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.bold,
                                                                                                      lineHeight: 0.0,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              decoration: BoxDecoration(),
                                                                                              child: Text(
                                                                                                '${martColumnBasketSummaryRecord.martTotalItems.toString()} Iten(s) • ${formatNumber(
                                                                                                  functions.calculateSubtotalMart(basketsCartRecordList.toList(), containerMartRecord.reference),
                                                                                                  formatType: FormatType.decimal,
                                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                                )} Kz'
                                                                                                    .maybeHandleOverflow(
                                                                                                  maxChars: 22,
                                                                                                  replacement: '…',
                                                                                                ),
                                                                                                maxLines: 1,
                                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                      fontFamily: 'Gilroy',
                                                                                                      color: Color(0xFF636363),
                                                                                                      fontSize: 14.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      lineHeight: 0.0,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              decoration: BoxDecoration(),
                                                                                              child: AuthUserStreamWidget(
                                                                                                builder: (context) => Text(
                                                                                                  '${currentUserDocument?.rawLocation != null ? valueOrDefault(currentUserDocument?.userStreetAdress, '') : 'Sem endereço'}${currentUserDocument?.rawLocation != null ? '? ' : ''}${currentUserDocument?.rawLocation != null ? 'Já vai cair aí!' : ''}'.maybeHandleOverflow(
                                                                                                    maxChars: 22,
                                                                                                    replacement: '…',
                                                                                                  ),
                                                                                                  maxLines: 1,
                                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                        fontFamily: 'Gilroy',
                                                                                                        color: Color(0xFF636363),
                                                                                                        fontSize: 14.0,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        lineHeight: 0.0,
                                                                                                      ),
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        StreamBuilder<List<CartRecord>>(
                                                                                          stream: queryCartRecord(
                                                                                            queryBuilder: (cartRecord) => cartRecord
                                                                                                .where(
                                                                                                  'userRef',
                                                                                                  isEqualTo: currentUserReference,
                                                                                                )
                                                                                                .where(
                                                                                                  'martRef',
                                                                                                  isEqualTo: martColumnBasketSummaryRecord.martRef,
                                                                                                ),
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
                                                                                            List<CartRecord> martAvailabilityRowCartRecordList = snapshot.data!;
                                                                                            final martAvailabilityRowCartRecord = martAvailabilityRowCartRecordList.isNotEmpty ? martAvailabilityRowCartRecordList.first : null;

                                                                                            return Row(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: [
                                                                                                FutureBuilder<ApiCallResponse>(
                                                                                                  future: GetOpenClosingTimeInfoCall.call(
                                                                                                    placeid: containerMartRecord.placeId,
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
                                                                                                    final containerGetOpenClosingTimeInfoResponse = snapshot.data!;

                                                                                                    return Container(
                                                                                                      decoration: BoxDecoration(),
                                                                                                      child: Text(
                                                                                                        '${martAvailabilityRowCartRecord?.orderMode} ${GetOpenClosingTimeInfoCall.openNow(
                                                                                                          containerGetOpenClosingTimeInfoResponse.jsonBody,
                                                                                                        )! ? 'disponível' : 'indisponível'}',
                                                                                                        maxLines: 1,
                                                                                                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                              fontFamily: 'Gilroy',
                                                                                                              color: Color(0xFF363636),
                                                                                                              fontSize: 14.0,
                                                                                                              letterSpacing: 0.0,
                                                                                                              fontWeight: FontWeight.bold,
                                                                                                            ),
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ),
                                                                                              ],
                                                                                            );
                                                                                          },
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              wrapWithModel(
                                model: _model.navBarModel,
                                updateCallback: () => safeSetState(() {}),
                                child: NavBarWidget(
                                  activePage: 'Baskets',
                                ),
                              ),
                            ]
                                .divide(SizedBox(height: 0.0))
                                .addToStart(SizedBox(height: 0.0)),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
