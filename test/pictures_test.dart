import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/pictures.dart';
import 'package:repeat/src/words.dart';

bool _hasFile(String id) =>
    File('assets/images/$id.webp').existsSync() ||
    File('assets/images/$id.png').existsSync() ||
    File('assets/images/$id.jpg').existsSync();

void main() {
  final ids = groups.map((g) => g.id).toSet();

  test('picture map points to real groups', () {
    for (final e in pictureOf.entries) {
      expect(ids, contains(e.key), reason: e.key);
      expect(ids, contains(e.value), reason: e.key);
      expect(e.key, isNot(e.value));
    }
  }, skip: !isEnglish ? 'лише англійські видання' : null);

  test('every group shows some picture', () {
    for (final g in groups) {
      expect(
        pictureIds(g.id).any(_hasFile),
        isTrue,
        reason: '${g.id}: add a picture or a line in pictureOf',
      );
    }
  });

  test('picture chain starts with the group itself', () {
    expect(pictureIds('wedding'), ['wedding', 'events', 'family']);
    expect(pictureIds('idioms4'), ['idioms4', 'idioms']);
    expect(pictureIds('family'), ['family']);
  });
}
