import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mike/main.dart';


class VoicePage extends ConsumerWidget {
  const VoicePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(voiceControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Voice AI Assistant")),
      body: Center(
        child: state.when(
          data: (_) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(voiceControllerProvider.notifier).startConversation();
                },
                icon: const Icon(Icons.mic),
                label: const Text("Start Talking"),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(voiceControllerProvider.notifier).stop();
                },
                icon: const Icon(Icons.stop),
                label: const Text("Stop"),
              ),
            ],
          ),
          loading: () => const CircularProgressIndicator(),
          error: (err, _) => Text("Error: $err"),
        ),
      ),
    );
  }
}
