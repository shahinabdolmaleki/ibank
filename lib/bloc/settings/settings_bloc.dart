import 'package:flutter_bloc/flutter_bloc.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    
    on<ChangeTheme>((event, emit) {
      emit(state.copyWith(themeMode: event.themeMode));
    });

    on<ChangeLanguage>((event, emit) {
      emit(state.copyWith(locale: event.locale));
    });
  }
}