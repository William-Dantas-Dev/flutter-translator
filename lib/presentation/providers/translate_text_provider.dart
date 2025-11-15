import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/domain.dart';
import '../../infrastructure/translate_text_repository_impl.dart';

class TranslateTextState {
  TranslateTextEntity? translateTextEntity;
  bool? isDownloading;

  TranslateTextState({this.translateTextEntity, this.isDownloading});

  TranslateTextState copyWith({
    TranslateTextEntity? translateTextEntity,
    bool? isDownloading,
  }) {
    return TranslateTextState(
      translateTextEntity: translateTextEntity ?? this.translateTextEntity,
      isDownloading: isDownloading ?? this.isDownloading,
    );
  }
}

class TranslateTextNotifier extends StateNotifier<AsyncValue<TranslateTextState>> {
  final TranslateTextUseCase translateTextUseCase;
  TranslateTextNotifier(this.translateTextUseCase) : super(AsyncValue.data(TranslateTextState(translateTextEntity: null, isDownloading: null)));

  Future<void> translate(TranslateTextParams params) async{
    state = AsyncData(state.value!.copyWith(isDownloading: true));
    final translatedText = await translateTextUseCase(params).catchError((onError) {
      return "Algo errado Aconteceu $onError";
    });

    state = AsyncData(state.value!.copyWith(isDownloading: false, translateTextEntity: TranslateTextEntity(translatedText: translatedText)));
  }
}

final translateTextProvider = StateNotifierProvider<TranslateTextNotifier, AsyncValue<TranslateTextState>>((ref) => 
  TranslateTextNotifier(TranslateTextUseCase(TranslateTextRepositoryImpl()))
);