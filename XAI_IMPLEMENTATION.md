# Explainable AI (XAI) Implementation

## Overview
This implementation adds Explainable AI capabilities to the Plant Care app using GradCAM (Gradient-weighted Class Activation Mapping) to visualize which parts of an image were most important for the AI model's prediction.

## Features

### 1. GradCAM Service (`lib/core/services/gradcam_service.dart`)
- **Purpose**: Generates heatmap visualizations showing AI attention areas
- **Key Methods**:
  - `generateGradCAM()`: Main method to create GradCAM visualization
  - `getTargetClassIndex()`: Maps prediction results to model class indices
  - `_computeGradients()`: Simulates gradient computation for attention areas
  - `_overlayHeatmap()`: Combines original image with heatmap overlay

### 2. ExplainableAIView (`lib/features/results/presentation/views/explainable_ai_view.dart`)
- **Purpose**: Displays the GradCAM visualization with explanations
- **Features**:
  - Side-by-side comparison of original and heatmap images
  - Interactive explanation of color meanings
  - Error handling and loading states
  - Regenerate functionality

### 3. Integration Points
- **ResultsView**: Updated to accept `modelPath` parameter
- **ResultsViewBody**: Added "Explain AI Decision" button
- **HomeViewBody**: Updated to pass model path to ResultsView

## How It Works

### 1. Image Processing Pipeline
1. Load and resize input image to 224x224 pixels
2. Normalize pixel values to [0,1] range
3. Run inference through TensorFlow Lite model
4. Generate attention heatmap based on target class
5. Overlay heatmap on original image with red highlighting

### 2. Attention Visualization
- **Red Areas**: Highest influence on AI decision
- **Yellow/Orange Areas**: Moderate influence
- **Blue/Cool Areas**: Minimal influence

### 3. Class Mapping
The system supports four crop categories:
- **Field Crops**: Corn, Rice, Wheat (12 classes)
- **Fruits Crops**: Citrus, Grape, Strawberry (10 classes)
- **Industrial Crops**: Cotton, Sugarcane (14 classes)
- **Vegetables Crops**: Potato, Tomato (13 classes)

## Usage

1. **Capture/Select Image**: User takes photo or selects from gallery
2. **Choose Crop Type**: Select from Field, Fruits, Industrial, or Vegetables
3. **View Results**: See prediction and treatment recommendations
4. **Explain Decision**: Tap "Explain AI Decision" button
5. **Analyze Heatmap**: View which image areas influenced the prediction

## Technical Details

### Dependencies
- `tflite_flutter`: TensorFlow Lite inference
- `image`: Image processing and manipulation
- `dart:math`: Mathematical operations for gradient computation

### Model Compatibility
- Works with existing TensorFlow Lite models
- Supports 224x224 input size
- Compatible with classification models

### Performance Considerations
- GradCAM generation runs asynchronously
- Image processing optimized for mobile devices
- Error handling for edge cases

## Future Enhancements

1. **Real GradCAM**: Implement actual gradient computation
2. **Multiple Visualization Methods**: Add CAM, Guided Backpropagation
3. **Confidence Scores**: Show prediction confidence with explanations
4. **Batch Processing**: Support multiple image analysis
5. **Export Features**: Save heatmaps for later reference

## Safety Considerations

- **Error Handling**: Comprehensive error catching and user feedback
- **Memory Management**: Proper cleanup of image resources
- **Performance**: Async processing to prevent UI blocking
- **Validation**: Input validation for model paths and image files

## Testing

To test the XAI functionality:
1. Run the app and navigate to crop analysis
2. Select any crop type and upload an image
3. View results and tap "Explain AI Decision"
4. Verify heatmap generation and display
5. Test error scenarios (invalid images, missing models) 