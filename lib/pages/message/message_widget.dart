import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/componnents/chat_items/chat_items_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_autocomplete_options_list.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'message_model.dart';
export 'message_model.dart';

class MessageWidget extends StatefulWidget {
  const MessageWidget({
    super.key,
    required this.orderRef,
  });

  final DocumentReference? orderRef;

  static String routeName = 'Message';
  static String routePath = '/message';

  @override
  State<MessageWidget> createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<MessageWidget> {
  late MessageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MessageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // ChatIsOpen
      _model.chatIsOpen = true;
      safeSetState(() {});
      // Order
      _model.order = await OrdersRecord.getDocumentOnce(widget!.orderRef!);
      // Look4UnreadCustomerMessages
      _model.unreadCustomerMessages = await queryMessagesRecordOnce(
        queryBuilder: (messagesRecord) => messagesRecord.where(
          'orderRef',
          isEqualTo: widget!.orderRef,
        ),
      );
      if (_model.unreadCustomerMessages!.length >= 1 ? true : false) {
        for (int loop1Index = 0;
            loop1Index < _model.unreadCustomerMessages!.length;
            loop1Index++) {
          final currentLoop1Item = _model.unreadCustomerMessages![loop1Index];
          // Update To Read

          await currentLoop1Item.reference.update(createMessagesRecordData(
            status: 'Lido',
          ));
        }
      }
    });

    _model.chatTextFieldTextController ??= TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<OrdersRecord>(
      stream: OrdersRecord.getDocument(widget!.orderRef!),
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

        final messageOrdersRecord = snapshot.data!;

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
                    StreamBuilder<List<MessagesRecord>>(
                      stream: queryMessagesRecord(
                        queryBuilder: (messagesRecord) => messagesRecord
                            .where(
                              'orderRef',
                              isEqualTo: widget!.orderRef,
                            )
                            .where(
                              'senderIsCustomer',
                              isEqualTo: false,
                            ),
                      )..listen((snapshot) {
                          List<MessagesRecord> containerMessagesRecordList =
                              snapshot;
                          if (_model.containerPreviousSnapshot != null &&
                              !const ListEquality(
                                      MessagesRecordDocumentEquality())
                                  .equals(containerMessagesRecordList,
                                      _model.containerPreviousSnapshot)) {
                            () async {
                              // Look4UnreadMessages
                              _model.liveUnreadMessages =
                                  await queryMessagesRecordOnce(
                                queryBuilder: (messagesRecord) => messagesRecord
                                    .where(
                                      'orderRef',
                                      isEqualTo: widget!.orderRef,
                                    )
                                    .where(
                                      'senderIsCustomer',
                                      isEqualTo: true,
                                    )
                                    .where(
                                      'status',
                                      isNotEqualTo: 'Lido',
                                    ),
                              );
                              if (_model.liveUnreadMessages!.length >= 1
                                  ? true
                                  : false) {
                                for (int loop1Index = 0;
                                    loop1Index <
                                        _model.liveUnreadMessages!.length;
                                    loop1Index++) {
                                  final currentLoop1Item =
                                      _model.liveUnreadMessages![loop1Index];
                                  // Update All Driver Messages To Read

                                  await currentLoop1Item.reference
                                      .update(createMessagesRecordData(
                                    status: 'Lido',
                                  ));
                                }
                              }

                              safeSetState(() {});
                            }();
                          }
                          _model.containerPreviousSnapshot = snapshot;
                        }),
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
                        List<MessagesRecord> containerMessagesRecordList =
                            snapshot.data!;

                        return Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Container(
                                  decoration: BoxDecoration(),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      FlutterFlowIconButton(
                                        borderColor: Colors.transparent,
                                        borderRadius: 20.0,
                                        borderWidth: 1.0,
                                        buttonSize: 40.0,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .greyG200,
                                        icon: Icon(
                                          FFIcons.kx,
                                          color: FlutterFlowTheme.of(context)
                                              .inkLight,
                                          size: 24.0,
                                        ),
                                        onPressed: () async {
                                          // Close Chat
                                          _model.chatIsOpen = false;
                                          safeSetState(() {});
                                          // Go To Home Page

                                          context
                                              .pushNamed(HomeWidget.routeName);
                                        },
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 0.0),
                                            child: Container(
                                              width: 60.0,
                                              height: 60.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Color(0xFFFF3F6F),
                                                  width: 2.0,
                                                ),
                                              ),
                                              child: StreamBuilder<UserRecord>(
                                                stream: UserRecord.getDocument(
                                                    messageOrdersRecord
                                                        .userRef!),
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

                                                  final circleImageUserRecord =
                                                      snapshot.data!;

                                                  return Container(
                                                    width: 60.0,
                                                    height: 60.0,
                                                    clipBehavior:
                                                        Clip.antiAlias,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Image.network(
                                                      circleImageUserRecord
                                                          .photoUrl,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 4.0, 0.0, 0.0),
                                              child: StreamBuilder<UserRecord>(
                                                stream: UserRecord.getDocument(
                                                    messageOrdersRecord
                                                        .userRef!),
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

                                                  final textUserRecord =
                                                      snapshot.data!;

                                                  return Text(
                                                    textUserRecord.firstName,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleLarge
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          color:
                                                              Color(0xFFFF3F6F),
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      StreamBuilder<UserRecord>(
                                        stream: UserRecord.getDocument(
                                            messageOrdersRecord.userRef!),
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
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }

                                          final iconButtonUserRecord =
                                              snapshot.data!;

                                          return FlutterFlowIconButton(
                                            borderColor: Colors.transparent,
                                            borderRadius: 20.0,
                                            borderWidth: 1.0,
                                            buttonSize: 40.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            icon: Icon(
                                              Icons.call,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              await launchUrl(Uri(
                                                scheme: 'tel',
                                                path: iconButtonUserRecord
                                                    .phoneNumber,
                                              ));
                                            },
                                          );
                                        },
                                      ),
                                    ].divide(SizedBox(width: 8.0)),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Stack(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  children: [
                                    Align(
                                      alignment:
                                          AlignmentDirectional(0.0, -1.0),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            StreamBuilder<List<MessagesRecord>>(
                                              stream: queryMessagesRecord(
                                                queryBuilder:
                                                    (messagesRecord) =>
                                                        messagesRecord
                                                            .where(
                                                              'orderRef',
                                                              isEqualTo: widget!
                                                                  .orderRef,
                                                            )
                                                            .orderBy(
                                                                'timestamp'),
                                              )..listen((snapshot) {
                                                  List<MessagesRecord>
                                                      listViewMessagesRecordList =
                                                      snapshot;
                                                  if (_model.listViewPreviousSnapshot !=
                                                          null &&
                                                      !const ListEquality(
                                                              MessagesRecordDocumentEquality())
                                                          .equals(
                                                              listViewMessagesRecordList,
                                                              _model
                                                                  .listViewPreviousSnapshot)) {
                                                    () async {
                                                      if (_model.chatIsOpen ==
                                                              true
                                                          ? true
                                                          : false) {
                                                        // Look4UnreadCustomerMessages
                                                        _model.liveUnreadCustomerMessages =
                                                            await queryMessagesRecordOnce(
                                                          queryBuilder:
                                                              (messagesRecord) =>
                                                                  messagesRecord
                                                                      .where(
                                                                        'orderRef',
                                                                        isEqualTo:
                                                                            widget!.orderRef,
                                                                      )
                                                                      .where(
                                                                        'senderRef',
                                                                        isEqualTo: _model
                                                                            .order
                                                                            ?.userRef,
                                                                      )
                                                                      .where(
                                                                        'senderIsCustomer',
                                                                        isEqualTo:
                                                                            true,
                                                                      )
                                                                      .where(
                                                                        'status',
                                                                        isEqualTo:
                                                                            'Enviado',
                                                                      )
                                                                      .where(
                                                                        'receiverRef',
                                                                        isEqualTo:
                                                                            currentUserReference,
                                                                      ),
                                                        );
                                                        if (_model.liveUnreadCustomerMessages!
                                                                    .length >
                                                                0
                                                            ? true
                                                            : false) {
                                                          for (int loop1Index =
                                                                  0;
                                                              loop1Index <
                                                                  _model
                                                                      .liveUnreadCustomerMessages!
                                                                      .length;
                                                              loop1Index++) {
                                                            final currentLoop1Item =
                                                                _model.liveUnreadCustomerMessages![
                                                                    loop1Index];
                                                            // Update To Read

                                                            await currentLoop1Item
                                                                .reference
                                                                .update(
                                                                    createMessagesRecordData(
                                                              status: 'Lido',
                                                            ));
                                                          }
                                                        }
                                                      }

                                                      safeSetState(() {});
                                                    }();
                                                  }
                                                  _model.listViewPreviousSnapshot =
                                                      snapshot;
                                                }),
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
                                                List<MessagesRecord>
                                                    listViewMessagesRecordList =
                                                    snapshot.data!;

                                                return ListView.separated(
                                                  padding: EdgeInsets.zero,
                                                  primary: false,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      listViewMessagesRecordList
                                                          .length,
                                                  separatorBuilder: (_, __) =>
                                                      SizedBox(height: 16.0),
                                                  itemBuilder:
                                                      (context, listViewIndex) {
                                                    final listViewMessagesRecord =
                                                        listViewMessagesRecordList[
                                                            listViewIndex];
                                                    return Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, -1.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: ChatItemsWidget(
                                                          key: Key(
                                                              'Keybfh_${listViewIndex}_of_${listViewMessagesRecordList.length}'),
                                                          chatText:
                                                              listViewMessagesRecord
                                                                  .text,
                                                          status:
                                                              listViewMessagesRecord
                                                                  .status,
                                                          senderIsCurrentUser:
                                                              !listViewMessagesRecord
                                                                  .senderIsCustomer,
                                                          timeStamp:
                                                              getCurrentTimestamp,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ]
                                              .divide(SizedBox(height: 16.0))
                                              .addToStart(
                                                  SizedBox(height: 30.0))
                                              .addToEnd(SizedBox(height: 70.0)),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if (containerMessagesRecordList
                                                  .length <
                                              1)
                                            Expanded(
                                              child: FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('JáCheguei'),
                                                  ChipData(
                                                      'Estou à espera aqui fora')
                                                ],
                                                onChanged: (val) async {
                                                  safeSetState(() =>
                                                      _model.choiceChipsValue =
                                                          val?.firstOrNull);
                                                  safeSetState(() {
                                                    _model.chatTextFieldTextController
                                                            ?.text =
                                                        _model
                                                            .choiceChipsValue!;
                                                  });
                                                },
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  iconSize: 18.0,
                                                  labelPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 8.0,
                                                              0.0, 8.0),
                                                  elevation: 3.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          6.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryText,
                                                  iconSize: 18.0,
                                                  labelPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 8.0,
                                                              0.0, 8.0),
                                                  elevation: 3.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          6.0),
                                                ),
                                                chipSpacing: 10.0,
                                                rowSpacing: 12.0,
                                                multiselect: false,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .choiceChipsValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  [],
                                                ),
                                                wrapped: false,
                                              ),
                                            ),
                                        ].addToStart(SizedBox(width: 24.0)),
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
                                  children: [
                                    Expanded(
                                      child: StreamBuilder<UserRecord>(
                                        stream: UserRecord.getDocument(
                                            messageOrdersRecord.userRef!),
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
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }

                                          final chatTextFieldUserRecord =
                                              snapshot.data!;

                                          return Autocomplete<String>(
                                            initialValue: TextEditingValue(),
                                            optionsBuilder: (textEditingValue) {
                                              if (textEditingValue.text == '') {
                                                return const Iterable<
                                                    String>.empty();
                                              }
                                              return ['Option 1']
                                                  .where((option) {
                                                final lowercaseOption =
                                                    option.toLowerCase();
                                                return lowercaseOption.contains(
                                                    textEditingValue.text
                                                        .toLowerCase());
                                              });
                                            },
                                            optionsViewBuilder:
                                                (context, onSelected, options) {
                                              return AutocompleteOptionsList(
                                                textFieldKey:
                                                    _model.chatTextFieldKey,
                                                textController: _model
                                                    .chatTextFieldTextController!,
                                                options: options.toList(),
                                                onSelected: onSelected,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          letterSpacing: 0.0,
                                                        ),
                                                textHighlightStyle: TextStyle(),
                                                elevation: 4.0,
                                                optionBackgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                optionHighlightColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                maxHeight: 200.0,
                                              );
                                            },
                                            onSelected: (String selection) {
                                              safeSetState(() => _model
                                                      .chatTextFieldSelectedOption =
                                                  selection);
                                              FocusScope.of(context).unfocus();
                                            },
                                            fieldViewBuilder: (
                                              context,
                                              textEditingController,
                                              focusNode,
                                              onEditingComplete,
                                            ) {
                                              _model.chatTextFieldFocusNode =
                                                  focusNode;

                                              _model.chatTextFieldTextController =
                                                  textEditingController;
                                              return TextFormField(
                                                key: _model.chatTextFieldKey,
                                                controller:
                                                    textEditingController,
                                                focusNode: focusNode,
                                                onEditingComplete:
                                                    onEditingComplete,
                                                onChanged: (_) =>
                                                    EasyDebounce.debounce(
                                                  '_model.chatTextFieldTextController',
                                                  Duration(milliseconds: 500),
                                                  () => safeSetState(() {}),
                                                ),
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        fontSize: 0.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  hintText:
                                                      'Envia uma mensagem para ${chatTextFieldUserRecord.firstName}',
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleMedium
                                                      .override(
                                                        fontFamily: 'Gilroy',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .greyG75,
                                                      width: 0.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 0.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 0.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 0.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  filled: true,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                          fontFamily: 'Gilroy',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 17.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                validator: _model
                                                    .chatTextFieldTextControllerValidator
                                                    .asValidator(context),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                    FlutterFlowIconButton(
                                      borderRadius: 20.0,
                                      borderWidth: 1.0,
                                      buttonSize: 40.0,
                                      fillColor:
                                          FlutterFlowTheme.of(context).greyG200,
                                      disabledColor:
                                          FlutterFlowTheme.of(context).greyG200,
                                      disabledIconColor:
                                          FlutterFlowTheme.of(context).inkLight,
                                      icon: Icon(
                                        Icons.send,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 24.0,
                                      ),
                                      onPressed: (_model
                                                      .chatTextFieldTextController
                                                      .text ==
                                                  null ||
                                              _model.chatTextFieldTextController
                                                      .text ==
                                                  '')
                                          ? null
                                          : () async {
                                              // Send Message

                                              var messagesRecordReference =
                                                  MessagesRecord.collection
                                                      .doc();
                                              await messagesRecordReference
                                                  .set(createMessagesRecordData(
                                                orderRef: widget!.orderRef,
                                                senderRef: currentUserReference,
                                                receiverRef:
                                                    messageOrdersRecord.userRef,
                                                text: _model
                                                    .chatTextFieldTextController
                                                    .text,
                                                status: 'Enviado',
                                                senderIsCustomer: false,
                                                timestamp: getCurrentTimestamp,
                                              ));
                                              _model.sentMessage = MessagesRecord
                                                  .getDocumentFromData(
                                                      createMessagesRecordData(
                                                        orderRef:
                                                            widget!.orderRef,
                                                        senderRef:
                                                            currentUserReference,
                                                        receiverRef:
                                                            messageOrdersRecord
                                                                .userRef,
                                                        text: _model
                                                            .chatTextFieldTextController
                                                            .text,
                                                        status: 'Enviado',
                                                        senderIsCustomer: false,
                                                        timestamp:
                                                            getCurrentTimestamp,
                                                      ),
                                                      messagesRecordReference);
                                              // Clear Text Field
                                              safeSetState(() {
                                                _model
                                                    .chatTextFieldTextController
                                                    ?.clear();
                                              });

                                              safeSetState(() {});
                                            },
                                    ),
                                  ].divide(SizedBox(width: 16.0)),
                                ),
                              ),
                            ].addToEnd(SizedBox(height: 24.0)),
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
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
