import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:path/path.dart';

part 'deck.freezed.dart';
part 'deck.g.dart';

// TODO: Use URI instead of string for filePath
@freezed
@JsonSerializable()
final class const Deck({
  required final String id,
  final String? filePath,
  final List<Slide> slides = const [
    Slide(
      id: '799c4b86-eb63-4e7c-b246-3ba5d08aeb36',
      title: 'Utitled',
      layout: SlideLayout.title,
    ),
  ],
}) with _$Deck {
  String get name => nameFromPath(filePath);

  static String nameFromPath(String? path) =>
      basename(path?.split('.').firstOrNull ?? 'Utitled');

  factory Deck.fromJson(Map<String, dynamic> json) => _$DeckFromJson(json);

  Map<String, dynamic> toJson() => _$DeckToJson(this);
}
