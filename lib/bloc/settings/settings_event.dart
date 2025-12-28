import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ChangeTheme extends SettingsEvent {
  final ThemeMode themeMode;
  ChangeTheme(this.themeMode);
  
  @override
  List<Object> get props => [themeMode];
}

class ChangeLanguage extends SettingsEvent {
  final Locale locale;
  ChangeLanguage(this.locale);

  @override
  List<Object> get props => [locale];
}