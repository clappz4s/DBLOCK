import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'navigator_model.dart';
export 'navigator_model.dart';

class NavigatorWidget extends StatefulWidget {
  const NavigatorWidget({
    super.key,
    bool? expanded,
  }) : this.expanded = expanded ?? false;

  final bool expanded;

  @override
  State<NavigatorWidget> createState() => _NavigatorWidgetState();
}

class _NavigatorWidgetState extends State<NavigatorWidget>
    with TickerProviderStateMixin {
  late NavigatorModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavigatorModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.expanded = widget!.expanded;
      safeSetState(() {});
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 3,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          MoveEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 400.0.ms,
            begin: Offset(400.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Stack(
              alignment: AlignmentDirectional(1.0, -1.0),
              children: [
                if (_model.expanded)
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Container(
                      width: 375.0,
                      height: 440.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 25.0,
                            color: Color(0x18000000),
                            offset: Offset(
                              0.0,
                              8.0,
                            ),
                          )
                        ],
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment(-1.0, 0),
                            child: TabBar(
                              isScrollable: true,
                              labelColor:
                                  FlutterFlowTheme.of(context).primaryText,
                              unselectedLabelColor:
                                  FlutterFlowTheme.of(context).secondaryText,
                              labelPadding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 8.0, 0.0),
                              labelStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: 'Gilroy',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                              unselectedLabelStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: 'Gilroy',
                                    letterSpacing: 0.0,
                                  ),
                              indicatorColor:
                                  FlutterFlowTheme.of(context).primary,
                              tabs: [
                                Tab(
                                  text: 'Pages',
                                ),
                                Tab(
                                  text: 'Modals',
                                ),
                                Tab(
                                  text: 'Builderking',
                                ),
                              ],
                              controller: _model.tabBarController,
                              onTap: (i) async {
                                [() async {}, () async {}, () async {}][i]();
                              },
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              controller: _model.tabBarController,
                              children: [
                                KeepAliveWidgetWrapper(
                                  builder: (context) => Container(),
                                ),
                                KeepAliveWidgetWrapper(
                                  builder: (context) => Container(),
                                ),
                                KeepAliveWidgetWrapper(
                                  builder: (context) => SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Html(
                                          data:
                                              '<!DOCTYPE html>\n<html>\n<head>\n  <title>About Builderking</title>\n</head>\n<body>\n\n  <h2>Builderking</h2>\n  <h4 style=\"font-style:italic;\">Build like a king</h4>\n\n  <p><strong>Website:</strong> <a href=\"https://builderking.io\" target=\"_blank\">builderking.io</a></p>\n  <p><strong>Support Email:</strong> <a href=\"mailto:support@builderking.io\">support@builderking.io</a></p>\n  \n  <h4>Follow Us:</h4>\n  <ul>\n    <li><a href=\"https://www.youtube.com/@builderkingio\" target=\"_blank\">Youtube</a></li>\n    <li><a href=\"https://x.com/builderking_io\" target=\"_blank\">Twitter (now x.com)</a></li>\n  </ul>\n\n  <h4>Who We Are:</h4>\n  <p>Builderking is your go-to resource in the no-code space. Specializing in Flutterflow and Weweb, we\'re dedicated to making your development journey a breeze. We provide educational content, best practices, and time-saving tips and tricks, all curated to help you build software like a king!</p>\n\n  <h4>What We Offer:</h4>\n  <ul>\n    <li><strong>Educational Excellence:</strong> Comprehensive resources to help you master Flutterflow and Weweb.</li>\n    <li><strong>Expert Templates:</strong> Our Flutterflow templates are professionally designed, feature-rich, and ready for a full build.</li>\n    <li><strong>Insider Tips:</strong> Find invaluable tips and tricks on our YouTube channel to optimize your building experience.</li>\n  </ul>\n\n  <h4>Our Goal:</h4>\n  <p>Empowering you to create software fit for a king!</p>\n\n</body>\n</html>\n',
                                          onLinkTap: (url, _, __) =>
                                              launchURL(url!),
                                        ),
                                      ].addToEnd(SizedBox(height: 24.0)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).animateOnPageLoad(
                        animationsMap['containerOnPageLoadAnimation']!),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
