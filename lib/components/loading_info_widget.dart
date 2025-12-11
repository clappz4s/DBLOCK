import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'loading_info_model.dart';
export 'loading_info_model.dart';

class LoadingInfoWidget extends StatefulWidget {
  const LoadingInfoWidget({super.key});

  @override
  State<LoadingInfoWidget> createState() => _LoadingInfoWidgetState();
}

class _LoadingInfoWidgetState extends State<LoadingInfoWidget> {
  late LoadingInfoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingInfoModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Lottie.asset(
        'assets/jsons/Untitled_file_19.json',
        width: 450.0,
        height: 450.0,
        fit: BoxFit.contain,
        frameRate: FrameRate(60.0),
        animate: true,
      ),
    );
  }
}
