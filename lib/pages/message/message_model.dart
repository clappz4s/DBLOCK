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
import 'message_widget.dart' show MessageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class MessageModel extends FlutterFlowModel<MessageWidget> {
  ///  Local state fields for this page.

  List<MessageStruct> chats = [];
  void addToChats(MessageStruct item) => chats.add(item);
  void removeFromChats(MessageStruct item) => chats.remove(item);
  void removeAtIndexFromChats(int index) => chats.removeAt(index);
  void insertAtIndexInChats(int index, MessageStruct item) =>
      chats.insert(index, item);
  void updateChatsAtIndex(int index, Function(MessageStruct) updateFn) =>
      chats[index] = updateFn(chats[index]);

  bool? chatIsOpen;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Message widget.
  OrdersRecord? order;
  // Stores action output result for [Firestore Query - Query a collection] action in Message widget.
  List<MessagesRecord>? unreadCustomerMessages;
  List<MessagesRecord>? containerPreviousSnapshot;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<MessagesRecord>? liveUnreadMessages;
  List<MessagesRecord>? listViewPreviousSnapshot;
  // Stores action output result for [Firestore Query - Query a collection] action in ListView widget.
  List<MessagesRecord>? liveUnreadCustomerMessages;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for ChatTextField widget.
  final chatTextFieldKey = GlobalKey();
  FocusNode? chatTextFieldFocusNode;
  TextEditingController? chatTextFieldTextController;
  String? chatTextFieldSelectedOption;
  String? Function(BuildContext, String?)? chatTextFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  MessagesRecord? sentMessage;
  // Model for Navigator component.
  late NavigatorModel navigatorModel;

  @override
  void initState(BuildContext context) {
    navigatorModel = createModel(context, () => NavigatorModel());
  }

  @override
  void dispose() {
    chatTextFieldFocusNode?.dispose();

    navigatorModel.dispose();
  }
}
