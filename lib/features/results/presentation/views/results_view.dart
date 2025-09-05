import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/features/results/presentation/views/widgets/results_view_body.dart';
import 'dart:io';

import '../../../../generated/l10n.dart';

class ResultsView extends StatelessWidget {
  final File imageFile;
  final String result;
  final String cropName;
  final String medicine;
  final String modelPath;
  const ResultsView({
    super.key, 
    required this.imageFile, 
    required this.result, 
    required this.cropName, 
    required this.medicine,
    required this.modelPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
        title: Text(
          "Analysis Results",
          style: Styles.styleBold24.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF333333), width: 1),
          ),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: ResultsViewBody(
          imageFile: imageFile, 
          result: result, 
          cropName: cropName, 
          medicine: medicine,
          modelPath: modelPath,
        ),
      ),
    );
  }
}
