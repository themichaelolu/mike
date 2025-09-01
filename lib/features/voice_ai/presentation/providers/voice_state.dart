class VoiceState {
  final bool isInCall;
  final bool isSpeaking;

  const VoiceState({
    this.isInCall = false,
    this.isSpeaking = false,
  });

  VoiceState copyWith({
    bool? isInCall,
    bool? isSpeaking,
  }) {
    return VoiceState(
      isInCall: isInCall ?? this.isInCall,
      isSpeaking: isSpeaking ?? this.isSpeaking,
    );
  }
}
