

import 'package:mike/features/voice_ai/domain/repositories/voice_repositories.dart';

class StopConversation {
  final VoiceRepository repository;

  StopConversation(this.repository);

  Future<void> call() async {
    await repository.stop();
  }
}
