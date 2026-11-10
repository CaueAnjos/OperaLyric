import 'model.dart';

/// One searchable key pointing at one slide.
class IndexEntry {
  const IndexEntry(this.key, this.slide);
  final String key;

  /// Position of the slide in the deck (0-based).
  final int slide;
}

/// Tidies a user-typed index: one line, single spaces, no surrounding blanks.
String sanitizeIndex(String raw) => raw.replaceAll(RegExp(r'\s+'), ' ').trim();

/// Matching is case- and whitespace-insensitive: `jo 1:1` finds `Jo1:1`.
String normalizeIndex(String s) => s.toLowerCase().replaceAll(RegExp(r'\s+'), '');

/// Orders `Jo1:2` before `Jo1:10` by comparing digit runs as numbers.
int naturalCompare(String a, String b) {
  final run = RegExp(r'\d+|\D+');
  final pa = run.allMatches(a.toLowerCase()).map((m) => m[0]!).toList();
  final pb = run.allMatches(b.toLowerCase()).map((m) => m[0]!).toList();
  for (var i = 0; i < pa.length && i < pb.length; i++) {
    final x = pa[i];
    final y = pb[i];
    final nx = int.tryParse(x);
    final ny = int.tryParse(y);
    final c = (nx != null && ny != null) ? nx.compareTo(ny) : x.compareTo(y);
    if (c != 0) return c;
  }
  return pa.length.compareTo(pb.length);
}

List<IndexEntry> buildIndex(List<Slide> slides) => [
      for (var i = 0; i < slides.length; i++)
        for (final k in slides[i].indexes)
          if (k.trim().isNotEmpty) IndexEntry(k, i),
    ];

int _byKeyThenSlide(IndexEntry a, IndexEntry b) {
  final c = naturalCompare(a.key, b.key);
  return c != 0 ? c : a.slide.compareTo(b.slide);
}

/// Dictionary lookup. An empty query lists every entry in natural order.
/// Otherwise exact matches come first, then prefix matches, then substring
/// matches; each group is in natural key order.
List<IndexEntry> searchIndex(List<IndexEntry> entries, String query) {
  final q = normalizeIndex(query);
  if (q.isEmpty) return [...entries]..sort(_byKeyThenSlide);

  final exact = <IndexEntry>[];
  final prefix = <IndexEntry>[];
  final contains = <IndexEntry>[];
  for (final e in entries) {
    final k = normalizeIndex(e.key);
    if (k == q) {
      exact.add(e);
    } else if (k.startsWith(q)) {
      prefix.add(e);
    } else if (k.contains(q)) {
      contains.add(e);
    }
  }
  exact.sort(_byKeyThenSlide);
  prefix.sort(_byKeyThenSlide);
  contains.sort(_byKeyThenSlide);
  return [...exact, ...prefix, ...contains];
}

/// Slide positions that match [query], best match first, without repeats.
List<int> matchingSlides(List<Slide> slides, String query) =>
    <int>{...searchIndex(buildIndex(slides), query).map((e) => e.slide)}.toList();

/// One-line description of a slide for result lists.
String slideSnippet(Slide s) {
  final firstBody = s.body.split('\n').map((l) => l.trim()).firstWhere(
        (l) => l.isNotEmpty,
        orElse: () => '',
      );
  final parts = [s.title.trim(), firstBody].where((p) => p.isNotEmpty);
  return parts.isEmpty ? '(empty slide)' : parts.join(' \u2014 ');
}
