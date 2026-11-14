class EntityId {
  static int _idCounter = 0;

  static String _newId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${_idCounter++}';

  final String _key;
  EntityId() : _key = _newId();

  EntityId.fromString(String? str) : _key = str ?? _newId();

  @override
  String toString() => _key;
}
