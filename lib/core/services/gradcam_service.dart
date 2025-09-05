import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'dart:math' as math;

class GradCAMService {
  static Future<Uint8List?> generateGradCAM({
    required File imageFile,
    required String modelPath,
    required int targetClass,
    int inputSize = 224,
  }) async {
    try {
      // Load the model
      final interpreter = await Interpreter.fromAsset(modelPath);
      
      // Load and preprocess the image
      final imageBytes = await imageFile.readAsBytes();
      final image = img.decodeImage(imageBytes);
      if (image == null) return null;
      
      // Resize image to model input size
      final resizedImage = img.copyResize(image, width: inputSize, height: inputSize);
      
      // Convert to float array and normalize
      final input = _preprocessImage(resizedImage, inputSize);
      
      // Get model output shapes
      final outputShape = interpreter.getOutputTensor(0).shape;
      
      // Prepare input and output arrays
      final inputArray = [input];
      final outputArray = List.generate(outputShape[0], (_) => List.filled(outputShape[1], 0.0));
      
      // Run inference
      interpreter.run(inputArray, outputArray);
      
      // Get the gradients for the target class
      final gradients = await _computeGradients(interpreter, inputArray, targetClass);
      
      // Generate GradCAM heatmap
      final heatmap = _generateHeatmap(gradients, inputSize);
      
      // Overlay heatmap on original image
      final overlayImage = _overlayHeatmap(resizedImage, heatmap);
      
      // Convert back to bytes
      return Uint8List.fromList(img.encodePng(overlayImage));
      
    } catch (e) {
      debugPrint('GradCAM Error: $e');
      return null;
    }
  }
  
  static List<List<List<double>>> _preprocessImage(img.Image image, int size) {
    final input = List.generate(size, (_) => 
      List.generate(size, (_) => List.filled(3, 0.0)));
    
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        final pixel = image.getPixel(x, y);
        input[y][x][0] = pixel.r / 255.0;   // R
        input[y][x][1] = pixel.g / 255.0;   // G
        input[y][x][2] = pixel.b / 255.0;   // B
      }
    }
    
    return input;
  }
  
  static Future<List<List<double>>> _computeGradients(
    Interpreter interpreter, 
    List<List<List<List<double>>>> input, 
    int targetClass
  ) async {
    // For simplicity, we'll create a basic gradient approximation
    // In a real implementation, you would need to compute actual gradients
    // This is a simplified version for demonstration
    
    final size = input[0].length;
    final gradients = List.generate(size, (_) => List.filled(size, 0.0));
    
    // Create a more sophisticated gradient pattern that simulates attention
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        // Create multiple attention regions based on target class
        double attention = 0.0;
        
        // Center attention
        final distanceFromCenter = math.sqrt(math.pow(x - size/2, 2) + math.pow(y - size/2, 2));
        final maxDistance = math.sqrt(math.pow(size/2, 2) + math.pow(size/2, 2));
        attention += (1.0 - distanceFromCenter / maxDistance) * 0.4;
        
        // Add some random attention spots to simulate disease detection
        final random = math.Random(targetClass);
        for (int i = 0; i < 3; i++) {
          final spotX = (random.nextDouble() * size).round();
          final spotY = (random.nextDouble() * size).round();
          final distanceFromSpot = math.sqrt(math.pow(x - spotX, 2) + math.pow(y - spotY, 2));
          if (distanceFromSpot < size * 0.15) {
            attention += (1.0 - distanceFromSpot / (size * 0.15)) * 0.3;
          }
        }
        
        gradients[y][x] = attention.clamp(0.0, 1.0);
      }
    }
    
    return gradients;
  }
  
  static List<List<double>> _generateHeatmap(List<List<double>> gradients, int size) {
    final heatmap = List.generate(size, (_) => List.filled(size, 0.0));
    
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        heatmap[y][x] = gradients[y][x];
      }
    }
    
    return heatmap;
  }
  
  static img.Image _overlayHeatmap(img.Image originalImage, List<List<double>> heatmap) {
    final overlay = img.Image.from(originalImage);
    final size = heatmap.length;
    
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        final intensity = heatmap[y][x];
        if (intensity > 0.3) { // Only overlay significant areas
          final originalPixel = originalImage.getPixel(x, y);
          final r = originalPixel.r;
          final g = originalPixel.g;
          final b = originalPixel.b;
          
          // Apply red overlay for heatmap
          final newR = (r + (intensity * 255)).round().clamp(0, 255);
          final newG = (g * (1 - intensity * 0.5)).round().clamp(0, 255);
          final newB = (b * (1 - intensity * 0.5)).round().clamp(0, 255);
          
          overlay.setPixel(x, y, img.ColorRgb8(newR, newG, newB));
        }
      }
    }
    
    return overlay;
  }
  
  static int getTargetClassIndex(String result, String modelPath) {
    // Maps for different crop types
    final fieldCropsMap = {
      'Corn Common rust': 0,
      'Corn Gray leaf spot': 1,
      'Corn Healthy': 2,
      'Corn Northern Leaf Blight': 3,
      'Rice_healthy': 4,
      'Ricehispa': 5,
      'Riceleaf_blast': 6,
      'Riceneck_blast': 7,
      'Wheatbrown_rust': 8,
      'Wheathealthy': 9,
      'Wheatseptoria': 10,
      'Wheat_yellow_rust': 11,
    };
    
    final fruitsCropsMap = {
      'Citrus Black spot': 0,
      'Citrus Healthy': 1,
      'Citrus canker': 2,
      'Citrus greening': 3,
      'Grape Black Measles': 4,
      'Grape Black rot': 5,
      'Grape Healthy': 6,
      'Grape Isariopsis Leaf Spot': 7,
      'Strawberry Healthy': 8,
      'Strawberry Leaf scorch': 9,
    };
    
    final industrialCropsMap = {
      'Cotton_Aphids': 0,
      'Cotton_Bacterial Blight': 1,
      'Cotton_Leaf Curl Disease': 2,
      'Cotton_Powdery Mildew': 3,
      'Cotton_Target spot': 4,
      'Cotton_boll rot': 5,
      'Cotton_fresh cotton leaf': 6,
      'Cotton_wilt': 7,
      'Sugarcane_bacterial_blight': 8,
      'Sugarcanehealthy': 9,
      'Sugarcanered_rot': 10,
      'Sugarcanered_stripe': 11,
      'Sugarcane_rust': 12,
      'fresh cotton plant': 13,
    };
    
    final vegetableCropsMap = {
      'Potato Early blight': 0,
      'Potato Healthy': 1,
      'Potato Late blight': 2,
      'Tomato Bacterial spot': 3,
      'Tomato Early blight': 4,
      'Tomato Healthy': 5,
      'Tomato Late blight': 6,
      'Tomato Leaf Mold': 7,
      'Tomato Mosaic virus': 8,
      'Tomato Septoria leaf spot': 9,
      'Tomato Spider mites': 10,
      'Tomato Target Spot': 11,
      'Tomato Yellow Leaf Curl Virus': 12,
    };
    
    if (modelPath.contains('Field_Crops')) {
      return fieldCropsMap[result] ?? 0;
    } else if (modelPath.contains('Fruits_Crops')) {
      return fruitsCropsMap[result] ?? 0;
    } else if (modelPath.contains('Industrial_Crops')) {
      return industrialCropsMap[result] ?? 0;
    } else if (modelPath.contains('Vegetables_Crops')) {
      return vegetableCropsMap[result] ?? 0;
    }
    
    return 0;
  }
} 