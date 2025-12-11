import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/componnents/divider/divider_widget.dart';
import '/componnents/loading_animation/loading_animation_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'add_address_model.dart';
export 'add_address_model.dart';

class AddAddressWidget extends StatefulWidget {
  const AddAddressWidget({super.key});

  static String routeName = 'AddAddress';
  static String routePath = '/addAddress';

  @override
  State<AddAddressWidget> createState() => _AddAddressWidgetState();
}

class _AddAddressWidgetState extends State<AddAddressWidget> {
  late AddAddressModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddAddressModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (_model.userAddressTextFieldTextController.text != null &&
          _model.userAddressTextFieldTextController.text != '') {
        // enableCanSave
        _model.canSave = true;
        safeSetState(() {});
      }
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.userAddressTextFieldTextController ??= TextEditingController(
        text: currentUserDocument?.rawLocation != null
            ? '${valueOrDefault(currentUserDocument?.userStreetAdress, '')}, ${valueOrDefault(currentUserDocument?.userCityAdress, '')}'
            : '');
    _model.userAddressTextFieldFocusNode ??= FocusNode();

    _model.addinstructionsTextFieldTextController ??= TextEditingController(
        text: valueOrDefault(currentUserDocument?.deliveryInstructions, '') !=
                    null &&
                valueOrDefault(currentUserDocument?.deliveryInstructions, '') !=
                    ''
            ? valueOrDefault(currentUserDocument?.deliveryInstructions, '')
            : '');
    _model.addinstructionsTextFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Stack(
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
                  child: Container(
                    height: 42.0,
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 20.0,
                            borderWidth: 1.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context).greyG200,
                            icon: Icon(
                              FFIcons.karrowLeft,
                              color: FlutterFlowTheme.of(context).inkLight,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.pushNamed(DeliveryWidget.routeName);
                            },
                          ),
                          Text(
                            'Detalhes do endereço',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'Gilroy',
                                  color: FlutterFlowTheme.of(context).primary,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          Container(
                            width: 40.0,
                            decoration: BoxDecoration(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 110.0, 0.0, 0.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                height: 200.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: AuthUserStreamWidget(
                                        builder: (context) =>
                                            FlutterFlowGoogleMap(
                                          controller:
                                              _model.googleMapsController,
                                          onCameraIdle: (latLng) =>
                                              safeSetState(() => _model
                                                  .googleMapsCenter = latLng),
                                          initialLocation: _model
                                                  .googleMapsCenter ??=
                                              currentUserDocument
                                                          ?.rawLocation !=
                                                      null
                                                  ? currentUserDocument!
                                                      .rawLocation!
                                                  : currentUserLocationValue!,
                                          markerColor: GoogleMarkerColor.violet,
                                          mapType: MapType.normal,
                                          style: GoogleMapStyle.standard,
                                          initialZoom: 14.0,
                                          allowInteraction: false,
                                          allowZoom: false,
                                          showZoomControls: false,
                                          showLocation: true,
                                          showCompass: false,
                                          showMapToolbar: false,
                                          showTraffic: false,
                                          centerMapOnMarkerTap: true,
                                          mapTakesGesturePreference: false,
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(0.0, -1.0),
                                      child: PointerInterceptor(
                                        intercepting: isWeb,
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 120.0, 0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              context.pushNamed(
                                                  AddAddressCopyWidget
                                                      .routeName);
                                            },
                                            text: 'Definir no mapa',
                                            icon: Icon(
                                              Icons.push_pin_outlined,
                                              size: 15.0,
                                            ),
                                            options: FFButtonOptions(
                                              width: 170.0,
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily: 'Gilroy',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(40.0),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      '${valueOrDefault(currentUserDocument?.userStreetAdress, '')}${valueOrDefault(currentUserDocument?.userCityAdress, '') != null && valueOrDefault(currentUserDocument?.userCityAdress, '') != '' ? ', ' : ''}${valueOrDefault(currentUserDocument?.userCityAdress, '')}'
                                          .maybeHandleOverflow(
                                        maxChars: 43,
                                        replacement: '…',
                                      ),
                                      maxLines: 1,
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            lineHeight: 0.0,
                                          ),
                                    ),
                                  ),
                                  if (currentUserDocument?.rawLocation == null
                                      ? true
                                      : false)
                                    Flexible(
                                      child: AuthUserStreamWidget(
                                        builder: (context) => Text(
                                          'Selecione o endereço',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'Gilroy',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    FutureBuilder<ApiCallResponse>(
                                  future: PlaceAutocompleteCall.call(
                                    input: _model
                                        .userAddressTextFieldTextController
                                        .text,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Container(
                                        width: 25.0,
                                        height: 25.0,
                                        child: LoadingAnimationWidget(
                                          width: 25.0,
                                          height: 25.0,
                                          loadingAnimationNumner1to20: 1,
                                        ),
                                      );
                                    }
                                    final userAddressTextFieldPlaceAutocompleteResponse =
                                        snapshot.data!;

                                    return TextFormField(
                                      controller: _model
                                          .userAddressTextFieldTextController,
                                      focusNode:
                                          _model.userAddressTextFieldFocusNode,
                                      onChanged: (_) => EasyDebounce.debounce(
                                        '_model.userAddressTextFieldTextController',
                                        Duration(milliseconds: 500),
                                        () async {
                                          _model.apiResult62z =
                                              await PlaceAutocompleteCall.call(
                                            input: _model
                                                .userAddressTextFieldTextController
                                                .text,
                                          );

                                          if ((_model.apiResult62z?.succeeded ??
                                              true)) {
                                            _model.autocompleteResults =
                                                PlaceAutocompleteCall
                                                        .predictions(
                                              (_model.apiResult62z?.jsonBody ??
                                                  ''),
                                            )!
                                                    .toList()
                                                    .cast<dynamic>();
                                            safeSetState(() {});
                                          }
                                          if (_model
                                                  .userAddressTextFieldTextController
                                                  .text ==
                                              '') {
                                            // setCanNotSaveSwitch
                                            _model.canSave = false;
                                            safeSetState(() {});
                                          }

                                          safeSetState(() {});
                                        },
                                      ),
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Endereço da entrega',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'Gilroy',
                                              color: Color(0xFF6F6F6F),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                            ),
                                        hintText: 'Endereço da entrega',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'Gilroy',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .inkLight,
                                              fontSize: 15.0,
                                              letterSpacing: 0.0,
                                            ),
                                        enabledBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .greyG400,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                        ),
                                        focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .greyG400,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                        ),
                                        errorBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                        ),
                                        focusedErrorBorder:
                                            UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        prefixIcon: Icon(
                                          Icons.location_pin,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 19.0,
                                        ),
                                        suffixIcon: _model
                                                .userAddressTextFieldTextController!
                                                .text
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () async {
                                                  _model
                                                      .userAddressTextFieldTextController
                                                      ?.clear();
                                                  _model.apiResult62z =
                                                      await PlaceAutocompleteCall
                                                          .call(
                                                    input: _model
                                                        .userAddressTextFieldTextController
                                                        .text,
                                                  );

                                                  if ((_model.apiResult62z
                                                          ?.succeeded ??
                                                      true)) {
                                                    _model.autocompleteResults =
                                                        PlaceAutocompleteCall
                                                                .predictions(
                                                      (_model.apiResult62z
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!
                                                            .toList()
                                                            .cast<dynamic>();
                                                    safeSetState(() {});
                                                  }
                                                  if (_model
                                                          .userAddressTextFieldTextController
                                                          .text ==
                                                      '') {
                                                    // setCanNotSaveSwitch
                                                    _model.canSave = false;
                                                    safeSetState(() {});
                                                  }

                                                  safeSetState(() {});
                                                  safeSetState(() {});
                                                },
                                                child: Icon(
                                                  Icons.clear,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 21.0,
                                                ),
                                              )
                                            : null,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                          ),
                                      cursorColor:
                                          FlutterFlowTheme.of(context).primary,
                                      validator: _model
                                          .userAddressTextFieldTextControllerValidator
                                          .asValidator(context),
                                    );
                                  },
                                ),
                              ),
                              wrapWithModel(
                                model: _model.dividerModel,
                                updateCallback: () => safeSetState(() {}),
                                child: DividerWidget(
                                  hasText: false,
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Opções de entrega',
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: AuthUserStreamWidget(
                                      builder: (context) =>
                                          FlutterFlowChoiceChips(
                                        options: [
                                          ChipData('Deixa na porta',
                                              Icons.door_front_door_outlined),
                                          ChipData('Encontrar-me na porta',
                                              Icons.person)
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.choiceChipsValue =
                                                val?.firstOrNull),
                                        selectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .labelLarge
                                              .override(
                                                fontFamily: 'Gilroy',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                letterSpacing: 0.0,
                                              ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                          iconSize: 18.0,
                                          labelPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 14.0, 0.0),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(40.0),
                                        ),
                                        unselectedChipStyle: ChipStyle(
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .greyG200,
                                          textStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily: 'Gilroy',
                                                    color: Color(0xFF696969),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 18.0,
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(40.0),
                                        ),
                                        chipSpacing: 6.0,
                                        rowSpacing: 6.0,
                                        multiselect: false,
                                        initialized:
                                            _model.choiceChipsValue != null,
                                        alignment: WrapAlignment.start,
                                        controller: _model
                                                .choiceChipsValueController ??=
                                            FormFieldController<List<String>>(
                                          [
                                            valueOrDefault(
                                                            currentUserDocument
                                                                ?.dropOffOptions,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.dropOffOptions,
                                                            '') !=
                                                        ''
                                                ? valueOrDefault(
                                                    currentUserDocument
                                                        ?.dropOffOptions,
                                                    '')
                                                : 'Encontrar-me na porta'
                                          ],
                                        ),
                                        wrapped: false,
                                      ),
                                    ),
                                  ),
                                ].addToStart(SizedBox(width: 16.0)),
                              ),
                              AuthUserStreamWidget(
                                builder: (context) => TextFormField(
                                  controller: _model
                                      .addinstructionsTextFieldTextController,
                                  focusNode:
                                      _model.addinstructionsTextFieldFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.addinstructionsTextFieldTextController',
                                    Duration(milliseconds: 500),
                                    () => safeSetState(() {}),
                                  ),
                                  autofocus: false,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily: 'Gilroy',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText: 'Instruções de Entrega',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily: 'Gilroy',
                                          color: FlutterFlowTheme.of(context)
                                              .inkLight,
                                          letterSpacing: 0.0,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .greyG75,
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .greyG75,
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                    filled: true,
                                    fillColor:
                                        FlutterFlowTheme.of(context).greyG75,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Gilroy',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  maxLines: 7,
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primary,
                                  validator: _model
                                      .addinstructionsTextFieldTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ].divide(SizedBox(height: 14.0)),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Expanded(
                                          child: FFButtonWidget(
                                            onPressed: (_model.canSave == true
                                                    ? false
                                                    : true)
                                                ? null
                                                : () async {
                                                    // setDropOffOptionsandDeliveryInstructions

                                                    await currentUserReference!
                                                        .update(
                                                            createUserRecordData(
                                                      dropOffOptions: _model
                                                          .choiceChipsValue,
                                                      deliveryInstructions: _model
                                                          .addinstructionsTextFieldTextController
                                                          .text,
                                                      rawLocation: _model
                                                          .rawSelectedLocation,
                                                      userStreetAdress: _model
                                                          .selectedStreetVariable,
                                                      userCityAdress: _model
                                                          .selectedCityVariable,
                                                    ));

                                                    context.pushNamed(
                                                        HomeWidget.routeName);
                                                  },
                                            text: 'Salvar e continuar',
                                            options: FFButtonOptions(
                                              height: 60.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        letterSpacing: 0.0,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              disabledColor:
                                                  FlutterFlowTheme.of(context)
                                                      .greyG60,
                                              disabledTextColor:
                                                  FlutterFlowTheme.of(context)
                                                      .inkLighter,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 420.0, 0.0, 0.0),
                  child: Stack(
                    children: [
                      Builder(
                        builder: (context) {
                          final predictionItem =
                              _model.autocompleteResults.toList();

                          return SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: List.generate(predictionItem.length,
                                  (predictionItemIndex) {
                                final predictionItemItem =
                                    predictionItem[predictionItemIndex];
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    // setSelectedAdressInTextField
                                    safeSetState(() {
                                      _model.userAddressTextFieldTextController
                                          ?.text = '${getJsonField(
                                        predictionItemItem,
                                        r'''$.structured_formatting.main_text''',
                                      ).toString()}, ${getJsonField(
                                        predictionItemItem,
                                        r'''$.structured_formatting.secondary_text''',
                                      ).toString()}';
                                    });
                                    // setSelectedPlaceId
                                    _model.placeid = getJsonField(
                                      predictionItemItem,
                                      r'''$.place_id''',
                                    ).toString();
                                    safeSetState(() {});
                                    // Convert
                                    _model.apiResulte3x =
                                        await ConvertPlaceIdToLatLngCall.call(
                                      placeid: _model.placeid,
                                    );

                                    if ((_model.apiResulte3x?.succeeded ??
                                        true)) {
                                      // setUpRawSelectedLocatoin
                                      _model.rawSelectedLocation = functions
                                          .latAndLngToLatLngVariableFormatConverterFlutterflow(
                                              ConvertPlaceIdToLatLngCall.lat(
                                                (_model.apiResulte3x
                                                        ?.jsonBody ??
                                                    ''),
                                              )!,
                                              ConvertPlaceIdToLatLngCall.lng(
                                                (_model.apiResulte3x
                                                        ?.jsonBody ??
                                                    ''),
                                              )!);
                                      safeSetState(() {});
                                      // getAdressFromLatlng
                                      _model.freshie =
                                          await ReverseGeocodeCall.call(
                                        latlng: _model.rawSelectedLocation
                                            ?.toString(),
                                      );

                                      // updateAdressVariables
                                      _model.selectedStreetVariable =
                                          getJsonField(
                                        predictionItemItem,
                                        r'''$.structured_formatting.main_text''',
                                      ).toString();
                                      _model.selectedCityVariable =
                                          getJsonField(
                                        predictionItemItem,
                                        r'''$.structured_formatting.secondary_text''',
                                      ).toString();
                                      safeSetState(() {});
                                      // allowSave
                                      _model.canSave = true;
                                      safeSetState(() {});
                                    }
                                    // closeCustomDropdown
                                    _model.autocompleteResults = [];
                                    safeSetState(() {});

                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 40.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                    ),
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  49.0, 5.0, 0.0, 0.0),
                                          child: Text(
                                            getJsonField(
                                              predictionItemItem,
                                              r'''$.structured_formatting.main_text''',
                                            ).toString(),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'Gilroy',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  49.0, 19.0, 0.0, 0.0),
                                          child: Text(
                                            getJsonField(
                                              predictionItemItem,
                                              r'''$.structured_formatting.secondary_text''',
                                            ).toString(),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'Gilroy',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  30.0, 6.0, 0.0, 0.0),
                                          child: Icon(
                                            Icons.location_pin,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 18.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
