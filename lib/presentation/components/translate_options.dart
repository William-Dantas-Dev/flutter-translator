import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/helpers/language.dart';
import 'components.dart';
import '../../presentation/providers/providers.dart';

class TranslateOptions extends ConsumerWidget {
  const TranslateOptions({super.key, required this.languages});
  final List<Language> languages;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sourceLanguage = ref.watch(sourceLanguageProvider);
    final targetLanguage = ref.watch(targetLanguageProvider);
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: ColoredBox(
        color: Colors.blueGrey,
        child: Row(
          children: [
            CustomDropdownMenu(
              languages: languages,
              initialSelection: sourceLanguage,
              onSelected: (lang) {
                if(lang == ref.read(targetLanguageProvider.notifier).state){
                  ref.read(targetLanguageProvider.notifier).state = sourceLanguage;
                }
                ref.read(sourceLanguageProvider.notifier).state = lang!;
              },
            ),
            Icon(Icons.arrow_forward, color: Colors.white),
            CustomDropdownMenu(
              languages: languages,
              initialSelection: targetLanguage,
              onSelected: (lang) {
                if(lang == ref.read(sourceLanguageProvider.notifier).state){
                  ref.read(sourceLanguageProvider.notifier).state = targetLanguage;
                }
                ref.read(targetLanguageProvider.notifier).state = lang!;
              },
            ),
          ],
        ),
      ),
    );
  }
}
