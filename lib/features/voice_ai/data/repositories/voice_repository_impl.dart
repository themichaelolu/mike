import 'package:mike/features/voice_ai/data/datasources/voice_remote_data_source.dart';
import 'package:mike/features/voice_ai/domain/repositories/voice_repositories.dart';

import '../../domain/entities/message.dart';


class VoiceRepositoryImpl implements VoiceRepository {
  final VoiceRemoteDataSource remoteDataSource;

  VoiceRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> logMessage(Message message) async {
    return remoteDataSource.logMessage(message);
  }

  @override
  Future<Message> getAIReply(String userInput) {
    return remoteDataSource.getAIReply(userInput);
  }

  @override
  Future<void> speak(String text) {
    return remoteDataSource.speak(text);
  }

  @override
  Future<String?> listen() {
    return remoteDataSource.listen();
  }

  @override
  Future<void> stop() {
    return remoteDataSource.stop();
  }
}
