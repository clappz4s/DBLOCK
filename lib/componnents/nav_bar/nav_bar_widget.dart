import '/componnents/nav_bar_item/nav_bar_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nav_bar_model.dart';
export 'nav_bar_model.dart';

class NavBarWidget extends StatefulWidget {
  const NavBarWidget({
    super.key,
    String? activePage,
  }) : this.activePage = activePage ?? 'Home';

  final String activePage;

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget> {
  late NavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: Container(
            width: double.infinity,
            height: 65.0,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 60.0,
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  offset: Offset(
                    0.0,
                    66.0,
                  ),
                  spreadRadius: 60.0,
                )
              ],
            ),
            child: Stack(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Flexible(
                      child: Align(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(HomeWidget.routeName);

                            FFAppState().activePage = 'Início';
                            safeSetState(() {});
                          },
                          child: wrapWithModel(
                            model: _model.navBarItemModel1,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: NavBarItemWidget(
                              activePage: FFAppState().activePage,
                              unselectedIcon: Icon(
                                Icons.home_outlined,
                                color: FlutterFlowTheme.of(context).greyG500,
                                size: 32.0,
                              ),
                              selectedIcon: Icon(
                                Icons.home_outlined,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 32.0,
                              ),
                              currentItemName: 'Início',
                              title: 'Início',
                              action: () async {
                                context.goNamed(
                                  HomeWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      child: Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(AccountWidget.routeName);

                            FFAppState().activePage = 'Account';
                            safeSetState(() {});
                          },
                          child: wrapWithModel(
                            model: _model.navBarItemModel2,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: NavBarItemWidget(
                              activePage: widget!.activePage,
                              unselectedIcon: Icon(
                                Icons.person_outline_sharp,
                                color: FlutterFlowTheme.of(context).greyG500,
                                size: 32.0,
                              ),
                              selectedIcon: Icon(
                                Icons.person_outline,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 32.0,
                              ),
                              currentItemName: 'Account',
                              title: 'Account',
                              action: () async {
                                context.goNamed(
                                  AccountWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 30.0)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
