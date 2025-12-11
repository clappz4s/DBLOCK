import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'account_email_sign_in_model.dart';
export 'account_email_sign_in_model.dart';

class AccountEmailSignInWidget extends StatefulWidget {
  const AccountEmailSignInWidget({super.key});

  static String routeName = 'AccountEmailSignIn';
  static String routePath = '/accountEmailSignIn';

  @override
  State<AccountEmailSignInWidget> createState() =>
      _AccountEmailSignInWidgetState();
}

class _AccountEmailSignInWidgetState extends State<AccountEmailSignInWidget> {
  late AccountEmailSignInModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AccountEmailSignInModel());

    _model.emailaddressTextFieldTextController ??= TextEditingController();
    _model.emailaddressTextFieldFocusNode ??= FocusNode();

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
            Container(
              width: double.infinity,
              height: double.infinity,
              child: Stack(
                alignment: AlignmentDirectional(1.0, -1.0),
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Container(
                      width: double.infinity,
                      height: 228.44,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).primary,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24.0),
                          bottomRight: Radius.circular(24.0),
                          topLeft: Radius.circular(0.0),
                          topRight: Radius.circular(0.0),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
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
                                          'Qual é o seu e-mail?',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'Gilroy',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 16.0, 16.0, 0.0),
                                  child: Material(
                                    color: Colors.transparent,
                                    elevation: 0.0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                    child: Container(
                                      height: 55.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .greyG60,
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        border: Border.all(
                                          color: valueOrDefault<Color>(
                                            () {
                                              if (/* NOT RECOMMENDED */ _model
                                                      .emailaddressTextFieldTextController
                                                      .text ==
                                                  'true') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .primaryText;
                                              } else if (_model
                                                          .emailaddressTextFieldTextController
                                                          .text !=
                                                      null &&
                                                  _model.emailaddressTextFieldTextController
                                                          .text !=
                                                      '') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .primaryText;
                                              } else {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .greyG200;
                                              }
                                            }(),
                                            FlutterFlowTheme.of(context)
                                                .greyG200,
                                          ),
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 4.0, 16.0, 4.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: TextFormField(
                                                        controller: _model
                                                            .emailaddressTextFieldTextController,
                                                        focusNode: _model
                                                            .emailaddressTextFieldFocusNode,
                                                        onChanged: (_) =>
                                                            EasyDebounce
                                                                .debounce(
                                                          '_model.emailaddressTextFieldTextController',
                                                          Duration(
                                                              milliseconds:
                                                                  200),
                                                          () => safeSetState(
                                                              () {}),
                                                        ),
                                                        autofocus: false,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          labelStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gilroy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                          hintText:
                                                              'Endereço de e-mail',
                                                          hintStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gilroy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                          enabledBorder:
                                                              InputBorder.none,
                                                          focusedBorder:
                                                              InputBorder.none,
                                                          errorBorder:
                                                              InputBorder.none,
                                                          focusedErrorBorder:
                                                              InputBorder.none,
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  fontFamily:
                                                                      'Gilroy',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                ),
                                                        cursorColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        validator: _model
                                                            .emailaddressTextFieldTextControllerValidator
                                                            .asValidator(
                                                                context),
                                                      ),
                                                    ),
                                                    if (_model.emailaddressTextFieldTextController
                                                                .text !=
                                                            null &&
                                                        _model.emailaddressTextFieldTextController
                                                                .text !=
                                                            '')
                                                      FlutterFlowIconButton(
                                                        borderRadius: 20.0,
                                                        borderWidth: 1.0,
                                                        buttonSize: 30.0,
                                                        fillColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        icon: Icon(
                                                          FFIcons.kx,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          size: 14.0,
                                                        ),
                                                        onPressed: () async {
                                                          safeSetState(() {
                                                            _model
                                                                .emailaddressTextFieldTextController
                                                                ?.clear();
                                                          });
                                                        },
                                                      ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 4.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FlutterFlowIconButton(
                                  borderRadius: 20.0,
                                  borderWidth: 1.0,
                                  buttonSize: 40.0,
                                  fillColor:
                                      FlutterFlowTheme.of(context).greyG200,
                                  icon: Icon(
                                    FFIcons.karrowLeft,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.safePop();
                                  },
                                ),
                                FFButtonWidget(
                                  onPressed:
                                      (_model.emailaddressTextFieldTextController
                                                      .text ==
                                                  null ||
                                              _model.emailaddressTextFieldTextController
                                                      .text ==
                                                  '')
                                          ? null
                                          : () async {
                                              // QueryMatchedEmail
                                              _model.queryMatchedEmail =
                                                  await queryUserRecordOnce(
                                                queryBuilder: (userRecord) =>
                                                    userRecord.where(
                                                  'email',
                                                  isEqualTo: _model
                                                      .emailaddressTextFieldTextController
                                                      .text,
                                                ),
                                              );
                                              if (_model.queryMatchedEmail!
                                                          .length >
                                                      0
                                                  ? true
                                                  : false) {
                                                // generate4digitOTP
                                                _model.emailOtpCode = functions
                                                    .generateFourDigitCode();
                                                safeSetState(() {});
                                                // sendEmail
                                                _model.sentEmail =
                                                    await EngageLabSendEmailCall
                                                        .call(
                                                  emailAdress: _model
                                                      .emailaddressTextFieldTextController
                                                      .text,
                                                  fourDigitsCode:
                                                      _model.emailOtpCode,
                                                  accountFirstName: _model
                                                      .queryMatchedEmail
                                                      ?.elementAtOrNull(0)
                                                      ?.firstName,
                                                );

                                                // verifyEmail

                                                context.pushNamed(
                                                  AccountEmailSignInVerifyWidget
                                                      .routeName,
                                                  queryParameters: {
                                                    'emailToVerify':
                                                        serializeParam(
                                                      _model
                                                          .emailaddressTextFieldTextController
                                                          .text,
                                                      ParamType.String,
                                                    ),
                                                    'accountFirstName':
                                                        serializeParam(
                                                      _model.queryMatchedEmail
                                                          ?.elementAtOrNull(0)
                                                          ?.firstName,
                                                      ParamType.String,
                                                    ),
                                                    'sentOTP': serializeParam(
                                                      _model.emailOtpCode,
                                                      ParamType.String,
                                                    ),
                                                    'accountPassword':
                                                        serializeParam(
                                                      _model.queryMatchedEmail
                                                          ?.elementAtOrNull(0)
                                                          ?.password,
                                                      ParamType.String,
                                                    ),
                                                    'accountOGEmail':
                                                        serializeParam(
                                                      _model.queryMatchedEmail
                                                          ?.elementAtOrNull(0)
                                                          ?.oGEmail,
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'O e-mail introduzido não existe ou é inválido.',
                                                      style: TextStyle(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                    ),
                                                    duration: Duration(
                                                        milliseconds: 4000),
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                  ),
                                                );
                                              }

                                              safeSetState(() {});
                                            },
                                  text: 'prosseguir',
                                  icon: Icon(
                                    FFIcons.karrowRight,
                                    size: 24.0,
                                  ),
                                  options: FFButtonOptions(
                                    height: 55.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 10.0, 16.0, 10.0),
                                    iconAlignment: IconAlignment.end,
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconColor:
                                        _model.emailaddressTextFieldTextController
                                                        .text ==
                                                    null ||
                                                _model.emailaddressTextFieldTextController
                                                        .text ==
                                                    ''
                                            ? FlutterFlowTheme.of(context)
                                                .inkLight
                                            : FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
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
                                    borderRadius: BorderRadius.circular(40.0),
                                    disabledColor:
                                        FlutterFlowTheme.of(context).greyG200,
                                    disabledTextColor:
                                        FlutterFlowTheme.of(context).inkLight,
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
          ],
        ),
      ),
    );
  }
}
