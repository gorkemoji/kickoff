import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/service/locale_service.dart';
import 'package:material_ui/material_ui.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  final LocaleService _localeService;

  LocaleCubit(this._localeService) : super(const LocaleState(Locale('en', 'US'))) {
    _initLocale();
  }

  Future<void> _initLocale() async {
    final savedCode = await _localeService.getSavedLocaleCode();

    if (savedCode != null && savedCode.isNotEmpty) {
      emit(LocaleState(Locale(savedCode)));
    } else {
      emit(const LocaleState(Locale('en', 'US')));
    }

    await syncLocaleFromFirestore();
  }

  Future<void> changeLanguage(String languageCode) async {
    if (state.locale.languageCode == languageCode) return;

    final newLocale = Locale(languageCode);
    emit(LocaleState(newLocale));

    await _localeService.saveLocaleCode(languageCode);
    await _localeService.saveLocaleToFirestore(languageCode);
  }

  Future<void> syncLocaleFromFirestore() async {
    final firestoreLanguage = await _localeService.getLocaleFromFirestore();
    if (firestoreLanguage != null && firestoreLanguage.isNotEmpty) {
      if (state.locale.languageCode != firestoreLanguage) {
        emit(LocaleState(Locale(firestoreLanguage)));
        await _localeService.saveLocaleCode(firestoreLanguage);
      }
    }
  }
}