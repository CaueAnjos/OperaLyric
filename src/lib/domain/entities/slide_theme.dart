import 'package:flutter/material.dart';

final class SlideTheme {
  const SlideTheme(this.name, this.gradient, this.accent, {this.dark = true});
  factory SlideTheme.fromName(String? name) => kThemes[name] ?? stage;

  // NOTE: name should be unique!
  final String name;

  final List<Color> gradient;
  final Color accent;
  final bool dark;
  Color get fg => dark ? Colors.white : const Color(0xFF1C1917);

  @override
  String toString() => name;

  @override
  operator ==(other) {
    if (other is SlideTheme && name.hashCode == other.hashCode) {
      return true;
    }
    return false;
  }

  @override
  int get hashCode => name.hashCode;

  // TODO: create a way to add new themes using UI
  static const midnight = SlideTheme(
      'Midnight', [Color(0xFF0F172A), Color(0xFF312E81)], Color(0xFF93C5FD));

  static const coral = SlideTheme(
      'Coral', [Color(0xFF4C0519), Color(0xFFE11D48)], Color(0xFFFDE68A));

  static const lagoon = SlideTheme(
      'Lagoon', [Color(0xFF042F2E), Color(0xFF0E7490)], Color(0xFF5EEAD4));

  static const moss = SlideTheme(
      'Moss', [Color(0xFF14290F), Color(0xFF3F6212)], Color(0xFFD9F99D));

  static const paper = SlideTheme(
      'Paper', [Color(0xFFFAFAF9), Color(0xFFE7E5E4)], Color(0xFFEA580C),
      dark: false);

  static const graphite = SlideTheme(
      'Graphite', [Color(0xFF09090B), Color(0xFF3F3F46)], Color(0xFFF4F4F5));

  static const stage = SlideTheme(
      'Stage', [Color(0xFF000000), Color(0xFF050509)], Color(0xFFFBBF24));

  static const kThemes = {
    'Midnight': midnight,
    'Coral': coral,
    'Lagoon': lagoon,
    'Moss': moss,
    'Paper': paper,
    'Graphite': graphite,
    'Stage': stage,
  };
}
