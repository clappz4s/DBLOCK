import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pin_code_model.dart';
export 'pin_code_model.dart';

class PinCodeWidget extends StatefulWidget {
  const PinCodeWidget({
    super.key,
    required this.phoneNumber,
    required this.otpPhoneNumber,
  });

  final String? phoneNumber;
  final String? otpPhoneNumber;

  static String routeName = 'PinCode';
  static String routePath = '/pinCode';

  @override
  State<PinCodeWidget> createState() => _PinCodeWidgetState();
}

class _PinCodeWidgetState extends State<PinCodeWidget> {
  late PinCodeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PinCodeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // startResendPinCodeTimer
      _model.timerController.onStartTimer();
      _model.showTimer = true;
      safeSetState(() {});
    });

    _model.pinCodeFocusNode ??= FocusNode();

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
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              width: 450.0,
              height: 314.27,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primary,
                shape: BoxShape.rectangle,
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: Container(
                width: 450.0,
                height: 550.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0.0),
                    bottomRight: Radius.circular(0.0),
                    topLeft: Radius.circular(24.0),
                    topRight: Radius.circular(24.0),
                  ),
                  shape: BoxShape.rectangle,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  alignment: AlignmentDirectional(1.0, -1.0),
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Insira o código de 4 dígitos enviado para ${widget!.phoneNumber}',
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 8.0, 16.0, 3.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'O código gerado expira em 5 minutos',
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          fontFamily: 'Gilroy',
                                          color: FlutterFlowTheme.of(context)
                                              .accent3,
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 16.0, 0.0, 0.0),
                                    child: PinCodeTextField(
                                      autoDisposeControllers: false,
                                      appContext: context,
                                      length: 4,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Gilroy',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                          ),
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      enableActiveFill: true,
                                      autoFocus: true,
                                      focusNode: _model.pinCodeFocusNode,
                                      enablePinAutofill: true,
                                      errorTextSpace: 24.0,
                                      showCursor: true,
                                      cursorColor:
                                          FlutterFlowTheme.of(context).primary,
                                      obscureText: false,
                                      keyboardType: TextInputType.number,
                                      pinTheme: PinTheme(
                                        fieldHeight: 50.0,
                                        fieldWidth: 50.0,
                                        borderWidth: 2.0,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(8.0),
                                          bottomRight: Radius.circular(8.0),
                                          topLeft: Radius.circular(8.0),
                                          topRight: Radius.circular(8.0),
                                        ),
                                        shape: PinCodeFieldShape.box,
                                        activeColor: Colors.white,
                                        inactiveColor: Colors.white,
                                        selectedColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        activeFillColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        inactiveFillColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        selectedFillColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                      ),
                                      controller: _model.pinCodeController,
                                      onChanged: (_) {},
                                      onCompleted: (_) async {
                                        // VerifyOTP
                                        _model.verifyOtpCode =
                                            await PreludeVerifyOTPCall.call(
                                          phoneNumber: widget!.otpPhoneNumber,
                                          otpCode:
                                              _model.pinCodeController!.text,
                                        );

                                        if ((PreludeVerifyOTPCall.status(
                                                      (_model.verifyOtpCode
                                                              ?.jsonBody ??
                                                          ''),
                                                    ) !=
                                                    'failure') &&
                                                (PreludeVerifyOTPCall.status(
                                                      (_model.verifyOtpCode
                                                              ?.jsonBody ??
                                                          ''),
                                                    ) !=
                                                    'expired_or_not_found')
                                            ? true
                                            : false) {
                                          // CheckDriverWithSamePhoneNumber
                                          _model.driverWithPhoneNumber =
                                              await queryUserRecordOnce(
                                            queryBuilder: (userRecord) =>
                                                userRecord
                                                    .where(
                                                      'role',
                                                      isEqualTo: 'Driver',
                                                    )
                                                    .where(
                                                      'phone_number',
                                                      isEqualTo: widget!
                                                          .otpPhoneNumber,
                                                    ),
                                          );
                                          if (_model.driverWithPhoneNumber
                                                      ?.elementAtOrNull(0)
                                                      ?.phoneNumber ==
                                                  widget!.otpPhoneNumber
                                              ? true
                                              : false) {
                                            // LogUserIn
                                            GoRouter.of(context)
                                                .prepareAuthEvent();

                                            final user = await authManager
                                                .signInWithEmail(
                                              context,
                                              _model.driverWithPhoneNumber!
                                                  .elementAtOrNull(0)!
                                                  .oGEmail,
                                              _model.driverWithPhoneNumber!
                                                  .elementAtOrNull(0)!
                                                  .password,
                                            );
                                            if (user == null) {
                                              return;
                                            }

                                            // phoneNumberVerified

                                            await currentUserReference!
                                                .update(createUserRecordData(
                                              phoneNumberVerified: true,
                                            ));
                                            if (valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.driverApproved,
                                                        false) ==
                                                    true
                                                ? true
                                                : false) {
                                              // goToHomePage

                                              context.goNamedAuth(
                                                  HomeWidget.routeName,
                                                  context.mounted);
                                            } else {
                                              // GoToPendingDriverApprovalPage

                                              context.pushNamedAuth(
                                                  PendingDriverApprovalWidget
                                                      .routeName,
                                                  context.mounted);
                                            }
                                          } else {
                                            // createNewDriverAccount

                                            context.goNamedAuth(
                                              DriverAccountCreationWidget
                                                  .routeName,
                                              context.mounted,
                                              queryParameters: {
                                                'otpPhoneNumber':
                                                    serializeParam(
                                                  widget!.otpPhoneNumber,
                                                  ParamType.String,
                                                ),
                                              }.withoutNulls,
                                              ignoreRedirect: true,
                                            );
                                          }
                                        } else {
                                          // IncorrectOTP
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Please enter the correct pin',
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

                                        safeSetState(() {});
                                      },
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: _model
                                          .pinCodeControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (_model.showTimer == true)
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: _model.timerMilliseconds == 0
                                            ? FlutterFlowTheme.of(context)
                                                .secondary
                                            : FlutterFlowTheme.of(context)
                                                .greyG60,
                                        borderRadius:
                                            BorderRadius.circular(40.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 12.0, 16.0, 12.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              'Ainda não recebi o código',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color: _model
                                                                    .timerMilliseconds ==
                                                                0
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText
                                                            : Color(0xFFAEABAF),
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            Text(
                                              '(',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .inkLighter,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            FlutterFlowTimer(
                                              initialTime:
                                                  _model.timerInitialTimeMs,
                                              getDisplayTime: (value) =>
                                                  StopWatchTimer.getDisplayTime(
                                                value,
                                                hours: false,
                                                milliSecond: false,
                                              ),
                                              controller:
                                                  _model.timerController,
                                              updateStateInterval:
                                                  Duration(milliseconds: 1000),
                                              onChanged: (value, displayTime,
                                                  shouldUpdate) {
                                                _model.timerMilliseconds =
                                                    value;
                                                _model.timerValue = displayTime;
                                                if (shouldUpdate)
                                                  safeSetState(() {});
                                              },
                                              onEnded: () async {
                                                _model.showTimer = false;
                                                safeSetState(() {});
                                              },
                                              textAlign: TextAlign.start,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            Color(0xFFAEABAF),
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            Text(
                                              ')',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .inkLighter,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ].divide(SizedBox(width: 4.0)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (_model.showTimer == false)
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        // SendNumberForOTP
                                        _model.sendOtpCode =
                                            await PreludeSendOTPCall.call(
                                          phoneNumber: widget!.otpPhoneNumber,
                                        );

                                        if ((_model.sendOtpCode?.succeeded ??
                                                true)
                                            ? true
                                            : false) {
                                          // Hide
                                          _model.showTimer = true;
                                          safeSetState(() {});
                                          // ResetTimer
                                          _model.timerController.onResetTimer();

                                          // startTimer
                                          _model.timerController.onStartTimer();
                                          // showMessage
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'code resent',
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

                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(40.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 12.0, 16.0, 12.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'Re-enviar código',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ].divide(SizedBox(width: 4.0)),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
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
            ),
          ],
        ),
      ),
    );
  }
}
