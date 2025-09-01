import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/listen_and_reply.dart';
import '../../domain/usecases/stop_conversation.dart';

class VoiceController extends StateNotifier<AsyncValue<void>> {
  final ListenAndReply listenAndReply;
  final StopConversation stopConversation;

  VoiceController({
    required this.listenAndReply,
    required this.stopConversation,
  }) : super(const AsyncValue.data(null));

  Future<void> startConversation() async {
    state = const AsyncValue.loading();
    try {
      await listenAndReply();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> stop() async {
    await stopConversation();
  }
}
