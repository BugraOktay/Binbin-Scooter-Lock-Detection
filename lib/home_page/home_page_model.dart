import '/backend/api_requests/api_calls.dart';
import '/components/dialog_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  double? scooter = 0.0;

  double? lock = 0.0;

  bool wait = false;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataX = false;
  FFUploadedFile uploadedLocalFile_uploadDataX =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Backend Call - API (Api)] action in Button widget.
  ApiCallResponse? apiResult67s;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
