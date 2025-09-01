import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_generative_ai/google_generative_ai.dart';

import 'firebase_options.dart';
import 'features/voice_ai/data/datasources/voice_remote_data_source.dart';
import 'features/voice_ai/data/repositories/voice_repository_impl.dart';
import 'features/voice_ai/domain/usecases/listen_and_reply.dart';
import 'features/voice_ai/domain/usecases/stop_conversation.dart';
import 'features/voice_ai/presentation/providers/voice_controller.dart';
import 'features/voice_ai/presentation/pages/voice_page.dart';

final firestoreProvider = Provider((ref) => FirebaseFirestore.instance);
final ttsProvider = Provider((ref) => FlutterTts());
final sttProvider = Provider((ref) => stt.SpeechToText());
final aiModelProvider = Provider((ref) {
  const apiKey = String.fromEnvironment("GEMINI_API_KEY");
  return GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
});

// Repository
final voiceRepositoryProvider = Provider((ref) {
  return VoiceRepositoryImpl(
    VoiceRemoteDataSource(
      firestore: ref.read(firestoreProvider),
      tts: ref.read(ttsProvider),
      sttEngine: ref.read(sttProvider),
      model: ref.read(aiModelProvider),
    ),
  );
});

// Use cases
final listenAndReplyProvider = Provider((ref) {
  return ListenAndReply(ref.read(voiceRepositoryProvider));
});
final stopConversationProvider = Provider((ref) {
  return StopConversation(ref.read(voiceRepositoryProvider));
});

// Controller
final voiceControllerProvider =
    StateNotifierProvider<VoiceController, AsyncValue<void>>((ref) {
  return VoiceController(
    listenAndReply: ref.read(listenAndReplyProvider),
    stopConversation: ref.read(stopConversationProvider),
  );
});

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Voice AI',
      home: VoicePage(),
    );
  }
}
