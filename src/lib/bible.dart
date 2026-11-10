import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'model.dart';
import 'settings.dart';

// ─────────────────────────────────────────────────────────────────────────
// Data
// ─────────────────────────────────────────────────────────────────────────

class BibleBook {
  const BibleBook(this.name, this.abbrev, this.chapters);
  final String name;
  final String abbrev;

  /// chapters[c][v] is the text of chapter c+1, verse v+1.
  final List<List<String>> chapters;
}

class BibleRef {
  const BibleRef(this.book, this.chapter, this.from, this.to);
  final int book;
  final int chapter;
  final int from;
  final int to;
}

/// Result of typing something like "John 3:16-18" or "jo 3".
class Lookup {
  const Lookup({this.ref, this.explicitVerses = false, this.candidates = const [], this.error});
  final BibleRef? ref;

  /// True when the text named verses ("3:16"), false for a bare chapter ("3").
  final bool explicitVerses;

  /// Books matching a name that is still ambiguous or incomplete.
  final List<int> candidates;
  final String? error;
}

class Bible {
  Bible({required this.id, required this.abbr, required this.name, required this.books}) {
    _index = _BookIndex(books);
  }

  final String id;
  final String abbr;
  final String name;
  final List<BibleBook> books;
  late final _BookIndex _index;

  List<int> findBooks(String query) => _index.find(query);

  int verseCount(int book, int chapter) => books[book].chapters[chapter - 1].length;

  Lookup parse(String input) {
    final text = input.trim();
    if (text.isEmpty) return const Lookup();

    final m = RegExp(r'^(.*?)\s*(\d+)(?:\s*[:.,]\s*(\d+)(?:\s*[-\u2013\u2014]\s*(\d+))?)?$')
        .firstMatch(text);
    if (m == null || m.group(1)!.trim().isEmpty) {
      // No chapter yet: offer matching books while the user types.
      final found = findBooks(text);
      if (found.isEmpty) return Lookup(error: 'No book matches \u201C$text\u201D');
      return Lookup(candidates: found);
    }

    final bookQuery = m.group(1)!.trim();
    final found = findBooks(bookQuery);
    if (found.isEmpty) return Lookup(error: 'No book matches \u201C$bookQuery\u201D');
    if (found.length > 1) return Lookup(candidates: found);

    final book = found.single;
    final chapter = int.parse(m.group(2)!);
    final chapters = books[book].chapters.length;
    if (chapter < 1 || chapter > chapters) {
      return Lookup(error: '${books[book].name} has $chapters chapters');
    }
    final count = verseCount(book, chapter);
    final from = m.group(3) == null ? 1 : int.parse(m.group(3)!);
    if (from < 1 || from > count) {
      return Lookup(error: '${books[book].name} $chapter has $count verses');
    }
    var to = m.group(4) == null ? from : int.parse(m.group(4)!);
    if (to < from) to = from;
    if (to > count) to = count;
    return Lookup(ref: BibleRef(book, chapter, from, to), explicitVerses: m.group(3) != null);
  }

  String referenceText(BibleRef r) {
    final b = books[r.book];
    final range = r.to > r.from ? '\u2013${r.to}' : '';
    return '${b.name} ${r.chapter}:${r.from}$range';
  }

  /// One slide for the verses in [r]. Each body line starts with its number.
  Slide slideFor(BibleRef r, {int theme = kStageTheme}) {
    final verses = books[r.book].chapters[r.chapter - 1];
    return Slide(
      id: newId(),
      layout: SlideLayout.bible,
      theme: theme,
      title: referenceText(r),
      indexes: [referenceText(r)],
      label: abbr,
      body: [for (var v = r.from; v <= r.to; v++) '$v ${verses[v - 1]}'].join('\n'),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Book name matching
// ─────────────────────────────────────────────────────────────────────────

String _norm(String s) {
  var t = s.trim().toLowerCase();
  // "I John", "II Samuel", "III John" -> 1/2/3
  t = t.replaceFirstMapped(RegExp(r'^(iii|ii|i)\s+(?=\S)'), (m) => '${m.group(1)!.length} ');
  return t.replaceAll(RegExp(r'[\s.\-\u00BA\u00AA\u00B0]'), '');
}

String _fold(String s) {
  const from = '\u00E1\u00E0\u00E2\u00E3\u00E4\u00E9\u00E8\u00EA\u00EB\u00ED\u00EC\u00EE\u00EF\u00F3\u00F2\u00F4\u00F5\u00F6\u00FA\u00F9\u00FB\u00FC\u00E7\u00F1';
  const to = 'aaaaaeeeeiiiiooooouuuucn';
  final b = StringBuffer();
  for (final ch in s.split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString();
}

class _BookIndex {
  _BookIndex(List<BibleBook> books) {
    for (var i = 0; i < books.length; i++) {
      final aliases = <String>[
        books[i].name,
        books[i].abbrev,
        if (books.length == 66) ..._builtinAliases[i].split(','),
      ];
      for (final a in aliases) {
        final n = _norm(a);
        if (n.isEmpty) continue;
        _exact.putIfAbsent(n, () => <int>{}).add(i);
        final f = _fold(n);
        _folded.putIfAbsent(f, () => <int>{}).add(i);
        _prefixes.add((f, i));
      }
    }
  }

  final Map<String, Set<int>> _exact = {};
  final Map<String, Set<int>> _folded = {};
  final List<(String, int)> _prefixes = [];

  List<int> find(String query) {
    final n = _norm(query);
    if (n.isEmpty) return const [];
    final exact = _exact[n];
    if (exact != null) return exact.toList()..sort();
    final f = _fold(n);
    final folded = _folded[f];
    if (folded != null) return folded.toList()..sort();
    if (f.length < 2) return const [];
    final out = <int>{};
    for (final (alias, i) in _prefixes) {
      if (alias.startsWith(f)) out.add(i);
    }
    return out.toList()..sort();
  }
}

// Canonical order, English and Portuguese names/abbreviations, comma separated.
// Only used when a file has the usual 66 books.
const _builtinAliases = <String>[
  'genesis,gen,ge,gn,g\u00EAnesis',
  'exodus,exod,exo,ex,\u00EAxodo',
  'leviticus,lev,le,lv,lev\u00EDtico',
  'numbers,num,nu,nm,nb,n\u00FAmeros',
  'deuteronomy,deut,dt,de,deuteron\u00F4mio',
  'joshua,josh,jos,js,josu\u00E9',
  'judges,judg,jdg,jg,jz,ju\u00EDzes',
  'ruth,ru,rt',
  '1samuel,1sam,1sa,1sm',
  '2samuel,2sam,2sa,2sm',
  '1kings,1kgs,1ki,1rs,1reis',
  '2kings,2kgs,2ki,2rs,2reis',
  '1chronicles,1chron,1chr,1ch,1cr,1cr\u00F4nicas',
  '2chronicles,2chron,2chr,2ch,2cr,2cr\u00F4nicas',
  'ezra,ezr,esd,esdras',
  'nehemiah,neh,ne,neemias',
  'esther,esth,est,es,ester',
  'job,j\u00F3,jb',
  'psalms,psalm,ps,psa,pss,salmos,salmo,sl',
  'proverbs,prov,pro,prv,pr,prov\u00E9rbios,pv',
  'ecclesiastes,eccl,ecc,ec,eclesiastes,ecl',
  'songofsolomon,songofsongs,song,sos,ss,cantares,c\u00E2nticodoscant\u00EDcos,ct',
  'isaiah,isa,is,isa\u00EDas',
  'jeremiah,jer,je,jr,jeremias',
  'lamentations,lam,la,lm,lamenta\u00E7\u00F5es',
  'ezekiel,ezek,eze,ezk,ez,ezequiel',
  'daniel,dan,da,dn',
  'hosea,hos,ho,os,oseias',
  'joel,joe,jl',
  'amos,am,am\u00F3s',
  'obadiah,obad,ob,abdias',
  'jonah,jon,jnh,jonas',
  'micah,mic,mi,mq,miqueias',
  'nahum,nah,na,naum',
  'habakkuk,hab,hc,habacuque',
  'zephaniah,zeph,zep,zp,sofonias,sf',
  'haggai,hag,hg,ageu,ag',
  'zechariah,zech,zec,zc,zacarias',
  'malachi,mal,ml,malaquias',
  'matthew,matt,mat,mt,mateus',
  'mark,mar,mrk,mk,mc,marcos',
  'luke,luk,lk,lc,lucas',
  'john,joh,jhn,jn,jo,jo\u00E3o',
  'acts,act,ac,atos,at',
  'romans,rom,ro,rm,romanos',
  '1corinthians,1cor,1co,1corintios,1cor\u00EDntios',
  '2corinthians,2cor,2co,2corintios,2cor\u00EDntios',
  'galatians,gal,ga,gl,g\u00E1latas',
  'ephesians,eph,ep,ef,ef\u00E9sios',
  'philippians,phil,php,pp,fp,filipenses',
  'colossians,col,cl,colossenses',
  '1thessalonians,1thess,1th,1ts,1tessalonicenses',
  '2thessalonians,2thess,2th,2ts,2tessalonicenses',
  '1timothy,1tim,1ti,1tm,1tim\u00F3teo',
  '2timothy,2tim,2ti,2tm,2tim\u00F3teo',
  'titus,tit,tt,tito',
  'philemon,phm,phlm,fm,filemom',
  'hebrews,heb,he,hb,hebreus',
  'james,jas,jam,jm,tg,tiago',
  '1peter,1pet,1pe,1pd,1pedro',
  '2peter,2pet,2pe,2pd,2pedro',
  '1john,1joh,1jhn,1jn,1jo,1jo\u00E3o',
  '2john,2joh,2jhn,2jn,2jo,2jo\u00E3o',
  '3john,3joh,3jhn,3jn,3jo,3jo\u00E3o',
  'jude,jud,jd,judas',
  'revelation,revelations,rev,re,rv,apocalipse,ap',
];

// ─────────────────────────────────────────────────────────────────────────
// Loading
// ─────────────────────────────────────────────────────────────────────────

/// Loads a translation from its asset or imported file.
Future<Bible> loadBible(BibleSource src) async {
  final String text;
  if (src.asset != null) {
    text = await rootBundle.loadString(src.asset!);
  } else {
    text = utf8.decode(await File(src.path!).readAsBytes(), allowMalformed: true);
  }
  final books = await compute(parseBibleJson, text);
  return Bible(id: src.id, abbr: src.abbr, name: src.name, books: books);
}

String _cleanVerse(Object? v) =>
    '$v'.replaceAll(RegExp(r'<[^>]*>'), '').replaceAll(RegExp(r'\s+'), ' ').trim();

/// Understands two common JSON layouts:
///  * `[{"abbrev": "gn", "name": "Genesis", "chapters": [["verse", ...], ...]}, ...]`
///  * `{"books": [{"name": "...", "chapters": [{"chapter": 1, "verses": [{"verse": 1, "text": "..."}]}]}]}`
List<BibleBook> parseBibleJson(String raw) {
  final text = raw.startsWith('\uFEFF') ? raw.substring(1) : raw;
  final data = jsonDecode(text);
  final books = <BibleBook>[];

  List<List<String>> chaptersOf(Object? chapters) {
    final out = <List<String>>[];
    for (final c in chapters as List) {
      if (c is List) {
        out.add([for (final v in c) _cleanVerse(v)]);
      } else if (c is Map) {
        final verses = <int, String>{};
        for (final v in c['verses'] as List) {
          final m = v as Map;
          verses[(m['verse'] as num).toInt()] = _cleanVerse(m['text']);
        }
        final max = verses.keys.fold<int>(0, (a, b) => a > b ? a : b);
        out.add([for (var i = 1; i <= max; i++) verses[i] ?? '']);
      }
    }
    return out;
  }

  final list = data is List ? data : (data is Map ? data['books'] : null);
  if (list is List) {
    for (final b in list) {
      final m = b as Map;
      final chapters = chaptersOf(m['chapters']);
      if (chapters.isEmpty) continue;
      books.add(BibleBook(
        '${m['name'] ?? m['book'] ?? books.length + 1}',
        '${m['abbrev'] ?? m['abbr'] ?? ''}',
        chapters,
      ));
    }
  }
  if (books.isEmpty) {
    throw const FormatException('This file is not a Bible JSON in a supported layout.');
  }
  return books;
}
