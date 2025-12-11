import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import '/pages/home/home_widget.dart'; // ✅ adjust this path if needed
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'pending_driver_approval_model.dart';
export 'pending_driver_approval_model.dart';

class PendingDriverApprovalWidget extends StatefulWidget {
  const PendingDriverApprovalWidget({super.key});

  static String routeName = 'PendingDriverApproval';
  static String routePath = '/pendingDriverApproval';

  @override
  State<PendingDriverApprovalWidget> createState() =>
      _PendingDriverApprovalWidgetState();
}

class _PendingDriverApprovalWidgetState
    extends State<PendingDriverApprovalWidget> {
  late PendingDriverApprovalModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // ✅ Updated type to match Firestore's new API
  Stream<DocumentSnapshot>? userStream;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PendingDriverApprovalModel());

    // ✅ Live Firestore listener for driver approval
    if (currentUserReference != null) {
      userStream = currentUserReference!.snapshots();
      userStream!.listen((snapshot) {
        final data = snapshot.data() as Map<String, dynamic>?;

        if (data != null) {
          final role = data['role'] ?? '';
          final approved = data['driverApproved'] ?? false;

          // ✅ If approved, redirect instantly
          if (approved == true && role == 'Driver') {
            context.goNamed(HomeWidget.routeName);
          }

          // ✅ If Customer, also redirect
          if (role == 'Customer') {
            context.goNamed(HomeWidget.routeName);
          }
        }
      });
    }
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
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Animated loader (with fallback)
              SizedBox(
                width: 100,
                height: 100,
                child: Lottie.asset(
                  'assets/jsons/loader-1-dark.json',
                  fit: BoxFit.contain,
                  animate: true,
                  errorBuilder: (context, error, stackTrace) =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'A sua conta está em análise',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      fontFamily: 'Gilroy',
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'Obrigado por se registar no JáChegou. A nossa equipa está a verificar os dados submetidos.',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Gilroy',
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
