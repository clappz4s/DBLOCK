import '/componnents/empty_card/empty_card_widget.dart';
import '/componnents/header/header_widget.dart';
import '/componnents/navigator/navigator_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'basket_your_orders_model.dart';
export 'basket_your_orders_model.dart';

class BasketYourOrdersWidget extends StatefulWidget {
  const BasketYourOrdersWidget({super.key});

  static String routeName = 'BasketYourOrders';
  static String routePath = '/basketYourOrders';

  @override
  State<BasketYourOrdersWidget> createState() => _BasketYourOrdersWidgetState();
}

class _BasketYourOrdersWidgetState extends State<BasketYourOrdersWidget> {
  late BasketYourOrdersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BasketYourOrdersModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.0,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          body: SafeArea(
            top: true,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              child: Stack(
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
                            title: 'Your orderes',
                            showBackIcon: true,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 100.0, 0.0, 0.0),
                                    child: wrapWithModel(
                                      model: _model.emptyCardModel,
                                      updateCallback: () => safeSetState(() {}),
                                      updateOnChange: true,
                                      child: EmptyCardWidget(
                                        photo:
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-consumer-app-38yn7u/assets/n9kft5vhp1au/Screenshot_2024-03-10_at_15.42.01.png',
                                        title: 'Ainda não há pedido',
                                        description:
                                            'Quando fizeres o teu primeiro pedido, ele vai aparecer aqui',
                                        buttonText: 'Encontrar comida',
                                        action: () async {},
                                      ),
                                    ),
                                  ),
                                ),
                              ]
                                  .addToStart(SizedBox(height: 20.0))
                                  .addToEnd(SizedBox(height: 24.0)),
                            ),
                          ],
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
      ),
    );
  }
}
