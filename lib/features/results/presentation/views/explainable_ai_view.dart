import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/core/services/gradcam_service.dart';

class ExplainableAIView extends StatefulWidget {
  final File imageFile;
  final String result;
  final String cropName;
  final String modelPath;

  const ExplainableAIView({
    super.key,
    required this.imageFile,
    required this.result,
    required this.cropName,
    required this.modelPath,
  });

  @override
  State<ExplainableAIView> createState() => _ExplainableAIViewState();
}

class _ExplainableAIViewState extends State<ExplainableAIView> {
  Uint8List? _gradcamImage;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _generateGradCAM();
  }

  Future<void> _generateGradCAM() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final targetClass = GradCAMService.getTargetClassIndex(widget.result, widget.modelPath);
      debugPrint('Target class: $targetClass for result: ${widget.result}');
      
      final gradcamBytes = await GradCAMService.generateGradCAM(
        imageFile: widget.imageFile,
        modelPath: widget.modelPath,
        targetClass: targetClass,
      );

      if (gradcamBytes != null) {
        setState(() {
          _gradcamImage = gradcamBytes;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to generate GradCAM visualization';
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('GradCAM generation error: $e');
      setState(() {
        _errorMessage = 'Error generating visualization: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        title: Text(
          "Explainable AI",
          style: Styles.styleBold24,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back_ios_rounded),
        ),
        actions: [
          if (!_isLoading)
            IconButton(
              onPressed: _generateGradCAM,
              icon: const Icon(Icons.refresh),
              tooltip: 'Regenerate',
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header information
              Card(
                color: const Color(0xFF292929),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF838383), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Crop Analysis',
                        style: Styles.styleBold20.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Crop Type: ${widget.cropName}',
                        style: Styles.styleRegular16.copyWith(color: Colors.grey[300]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Prediction: ${widget.result}',
                        style: Styles.styleRegular16.copyWith(color: Colors.grey[300]),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // GradCAM explanation
              Card(
                color: const Color(0xFF292929),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF838383), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GradCAM Visualization',
                        style: Styles.styleBold20.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This heatmap shows the areas of the image that were most important for the AI model\'s prediction. Red areas indicate higher importance.',
                        style: Styles.styleRegular16.copyWith(color: Colors.grey[400], fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Image comparison
              if (_isLoading)
                const Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Generating GradCAM visualization...'),
                    ],
                  ),
                )
              else if (_errorMessage != null)
                Center(
                  child: Column(
                    children: [
                      const Icon(Icons.error, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _generateGradCAM,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              else if (_gradcamImage != null)
                Column(
                  children: [
                    // Original image
                    Card(
                      color: const Color(0xFF292929),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFF838383), width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Original Image',
                              style: Styles.styleBold20.copyWith(color: Colors.white, fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                widget.imageFile,
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // GradCAM image
                    Card(
                      color: const Color(0xFF292929),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFF838383), width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'GradCAM Heatmap',
                              style: Styles.styleBold20.copyWith(color: Colors.white, fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.memory(
                                _gradcamImage!,
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Explanation card
                    Card(
                      color: const Color(0xFF292929),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFF838383), width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'How to Interpret',
                              style: Styles.styleBold20.copyWith(color: Colors.white, fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            _buildExplanationItem(
                              'Red Areas',
                              'These regions had the highest influence on the AI\'s decision',
                              Icons.whatshot,
                              Colors.red,
                            ),
                            const SizedBox(height: 8),
                            _buildExplanationItem(
                              'Yellow/Orange Areas',
                              'These regions had moderate influence on the prediction',
                              Icons.warning,
                              Colors.orange,
                            ),
                            const SizedBox(height: 8),
                            _buildExplanationItem(
                              'Blue/Cool Areas',
                              'These regions had minimal influence on the prediction',
                              Icons.info,
                              Colors.blue,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplanationItem(String title, String description, IconData icon, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Styles.styleMediumLeagueSpartan16.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: Styles.styleRegular16.copyWith(color: Colors.grey[400], fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
} 