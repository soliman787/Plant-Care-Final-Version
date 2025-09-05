import 'dart:developer';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiAPIService {
  final String apiKey;
  final String modelVersion;

  GeminiAPIService({
    required this.apiKey,
    this.modelVersion = 'gemini-2.0-flash-exp',
  });

Future<String?> generateContent(String prompt) async {
  try {
    final model = GenerativeModel(
      model: modelVersion,
      apiKey: apiKey,
    );

    final instruction = '''
You are an agricultural expert.
Only respond to questions strictly related to agriculture (e.g., crops, farming, irrigation, soil, climate for agriculture).
If the question is not related to agriculture, respond with: "I'm sorry, I can only answer agriculture-related questions."
Also, keep your answers concise and summarized.
''';

    final fullPrompt = '$instruction\n\nUser: $prompt';

    final response = await model.generateContent([Content.text(fullPrompt)]);

    return response.text;
  } catch (e) {
    log('Error generating content: $e');
    return null;
  }
}

  // Future<String?> generateContent(String prompt) async {
  //   try {
  //     final model = GenerativeModel(
  //       model: modelVersion,
  //       apiKey: apiKey,

  //     );
  //     final agriculturePrompt = "You are an agricultural expert. $prompt";

  //     final response = await model.generateContent([Content.text(agriculturePrompt)]);

  //     return response.text;
  //   } catch (e) {
  //     log('Error generating content: $e');
  //     return null;
  //   }
  // }
}