import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/domain.dart';
import '../../infrastructure/services/services.dart';
import '../components/components.dart';
import '../components/translate_options.dart';
import '../providers/providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static final languages = Language.values;
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sourceLanguage = ref.watch(sourceLanguageProvider);
    final targetLanguage = ref.watch(targetLanguageProvider);
    final translateTextProviderAsync = ref.watch(translateTextProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              spacing: 40,
              children: [
                TranslateOptions(languages: languages),
                TranslateBox(
                  controller: controller,
                  labelText: "Escreva Algo...",
                  onSubmitted: (text) {
                    ref
                        .read(translateTextProvider.notifier)
                        .translate(
                          TranslateTextParams(
                            text: text,
                            sourceLanguage: sourceLanguage,
                            targetLanguage: targetLanguage,
                          ),
                        );
                  },
                  icons: [
                    IconButton(
                      onPressed: () {
                        TextToSpeechService.speak(
                          controller.text,
                          language: LanguageMapper.mapLanguageToCode(
                            sourceLanguage,
                          ),
                        );
                      },
                      icon: Icon(Icons.volume_up),
                    ),
                    IconButton(
                      onPressed: () => ClipboardService.copy(controller.text),
                      icon: Icon(Icons.copy),
                    ),
                    IconButton(
                      onPressed: () {
                        ref.invalidate(translateTextProvider);
                        controller.clear();
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
                translateTextProviderAsync.whenOrNull(
                  data: (data) => TranslateBox(
                    translatedText:
                        data.translateTextEntity?.translatedText != ''
                        ? data.translateTextEntity?.translatedText
                        : "Tradução",
                    icons: [
                      IconButton(
                        onPressed: () {
                          TextToSpeechService.speak(
                            data.translateTextEntity?.translatedText ?? "",
                            language: LanguageMapper.mapLanguageToCode(
                              targetLanguage,
                            ),
                          );
                        },
                        icon: Icon(Icons.volume_up),
                      ),
                      IconButton(
                        onPressed: () => ClipboardService.copy(controller.text),
                        icon: Icon(Icons.copy),
                      ),
                    ],
                    isTextField: false,
                  ),
                )!,
                FilledButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blueGrey),
                    minimumSize: WidgetStatePropertyAll(Size(126, 44)),
                  ),
                  onPressed: () {
                    ref
                        .read(translateTextProvider.notifier)
                        .translate(
                          TranslateTextParams(
                            text: controller.text,
                            sourceLanguage: sourceLanguage,
                            targetLanguage: targetLanguage,
                          ),
                        );
                  },
                  child: translateTextProviderAsync.value?.isDownloading == true
                      ? CircularProgressIndicator.adaptive(
                          backgroundColor: Colors.white,
                        )
                      : Text("Traduzir"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
