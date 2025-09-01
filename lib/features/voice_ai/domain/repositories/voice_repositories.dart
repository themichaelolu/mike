import '../entities/message.dart';

abstract class VoiceRepository {
  Future<void> logMessage(Message message);
  Future<Message> getAIReply(String userInput);
  Future<void> speak(String text);
  Future<String?> listen();
  Future<void> stop();
}
