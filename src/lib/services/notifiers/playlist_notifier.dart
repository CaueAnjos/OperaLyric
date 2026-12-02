import 'package:OperaLyric/domain/entities/id.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef DeckRef = (EntityId, String);

class PlaylistNotifier extends ChangeNotifier {
  static const _key = 'playlist.v1';

  List<DeckRef> _paths = [];
  List<DeckRef> get paths => _paths;

  EntityId? _edit;
  EntityId? get edit => _edit;

  void selectForEdit(EntityId id) {
    final e = _paths.where((e) => e.$1 == id).firstOrNull;
    if (e == null) return;

    _edit = e.$1;
    notifyListeners();
  }

  EntityId? _present;
  EntityId? get present => _present;

  void selectForPresent(EntityId id) {
    final e = _paths.where((e) => e.$1 == id).firstOrNull;
    if (e == null) return;

    _present = e.$1;
    notifyListeners();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.get(_key) case List<String>? playlist) {
      _paths = playlist?.map((e) => (EntityId(), e)).toList() ?? [];
    }

    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, _paths.map((e) => e.$2).toList());
  }

  void add(Iterable<String> more) {
    _paths.addAll(more.map((p) => (EntityId(), p)));
    notifyListeners();
    _save();
  }

  void remove(EntityId id) {
    _paths.removeWhere((e) => e.$1 == id);
    notifyListeners();
    _save();
  }

  void removeAt(int i) {
    _paths.removeAt(i);
    notifyListeners();
    _save();
  }

  void move(int from, int to) {
    final path = _paths.removeAt(from);
    _paths.insert(to, path);
    notifyListeners();
    _save();
  }

  void clear() {
    _paths = [];
    notifyListeners();
    _save();
  }
}
