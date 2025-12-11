import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nav_bar_item_model.dart';
export 'nav_bar_item_model.dart';

class NavBarItemWidget extends StatefulWidget {
  const NavBarItemWidget({
    super.key,
    String? activePage,
    required this.unselectedIcon,
    required this.selectedIcon,
    this.action,
    required this.currentItemName,
    String? title,
  })  : this.activePage = activePage ?? 'Home',
        this.title = title ?? 'TITLE';

  final String activePage;
  final Widget? unselectedIcon;
  final Widget? selectedIcon;
  final Future Function()? action;
  final String? currentItemName;
  final String title;

  @override
  State<NavBarItemWidget> createState() => _NavBarItemWidgetState();
}

class _NavBarItemWidgetState extends State<NavBarItemWidget> {
  late NavBarItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavBarItemModel());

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

    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        if (widget!.currentItemName != widget!.activePage) {
          await widget.action?.call();
          FFAppState().activePage = widget!.currentItemName!;
          safeSetState(() {});
        }
      },
      child: Container(
        width: 48.0,
        height: 48.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 35.0,
              color: Color(0x15676E76),
              offset: Offset(
                0.0,
                15.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          shape: BoxShape.circle,
          border: Border.all(
            color: FlutterFlowTheme.of(context).secondaryText,
            width: 1.0,
          ),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Stack(
                  children: [
                    if (widget!.activePage != widget!.currentItemName)
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: widget!.unselectedIcon!,
                      ),
                    if (FFAppState().activePage == widget!.currentItemName)
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: widget!.selectedIcon!,
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
