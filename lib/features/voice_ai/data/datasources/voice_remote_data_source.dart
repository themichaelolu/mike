import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_generative_ai/google_generative_ai.dart';

import '../../domain/entities/message.dart';

class VoiceRemoteDataSource {
  final FirebaseFirestore firestore;
  final FlutterTts tts;
  final stt.SpeechToText sttEngine;
  final GenerativeModel model;

  VoiceRemoteDataSource({
    required this.firestore,
    required this.tts,
    required this.sttEngine,
    required this.model,
  });

  Future<void> logMessage(Message message) async {
    await firestore.collection("voice_logs").add({
      "role": message.role,
      "text": message.text,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  Future<Message> getAIReply(String input) async {
    final response = await model.generateContent([Content.text(input)]);
    return Message(
      role: "ai",
      text: response.text ?? "Sorry, I didn’t catch that.",
      
    );
  }

  Future<void> speak(String text) async {
    await tts.speak(text);
  }

  Future<String?> listen() async {
    bool available = await sttEngine.initialize();
    if (!available) return null;

    String? spokenText;
    await sttEngine.listen(
      onResult: (result) {
        spokenText = result.recognizedWords;
      },
    );

    // Wait for speech-to-text to complete
    await Future.delayed(const Duration(seconds: 3));
    return spokenText;
  }

  Future<void> stop() async {
    await sttEngine.stop();
    await tts.stop();
  }
}
