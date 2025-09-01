import 'package:mike/features/voice_ai/domain/repositories/voice_repositories.dart';

import '../entities/message.dart';

class ListenAndReply {
  final VoiceRepository repository;

  ListenAndReply(this.repository);

  Future<void> call() async {
    final userInput = await repository.listen();
    if (userInput == null || userInput.isEmpty) return;

    final userMessage = Message(role: "user", text: userInput);
    await repository.logMessage(userMessage);

    final aiMessage = await repository.getAIReply(userInput);
    await repository.logMessage(aiMessage);

    await repository.speak(aiMessage.text);
  }
}
