/*
 * Copyright 2025-2026 Julian Hofmann (+ Sheetopia contributors).
 *
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/.
 */

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sheetopia/ui/score/invert.dart';

void main() {
  test("inverting swaps paper and ink but keeps the hue", () {
    expect(invertedLightness(Colors.white).toARGB32(), 0xFF000000);
    expect(invertedLightness(Colors.black).toARGB32(), 0xFFFFFFFF);

    final red = invertedLightness(const Color(0xFFC00000));
    expect(red.r, greaterThan(red.g));
    expect(red.g, closeTo(red.b, 1e-9));
  });

  test("strokes keep their hue on an inverted page", () {
    expect(strokeColor(0xFF000000, inverted: true).toARGB32(), 0xFFFFFFFF);
    expect(strokeColor(0xFFFF0000, inverted: true).toARGB32(), 0xFFFF0000);
    expect(strokeColor(0x80000080, inverted: true).toARGB32(), 0x807F7FFF);
    expect(strokeColor(0xFF000000, inverted: false).toARGB32(), 0xFF000000);
  });
}
