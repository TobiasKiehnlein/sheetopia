/*
 * Copyright 2025-2026 Julian Hofmann (+ Sheetopia contributors).
 *
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/.
 */

import 'package:material_ui/material_ui.dart';

// An inversion followed by a hue rotation of 180 degrees: white paper becomes
// black while tinted paper and colored print keep their hue.
const _matrix = <double>[
  0.574, -1.43, -0.144, 0, 255, //
  -0.426, -0.43, -0.144, 0, 255, //
  -0.426, -1.43, 0.856, 0, 255, //
  0, 0, 0, 1, 0, //
];

const invertLightness = ColorFilter.matrix(_matrix);

/// What [invertLightness] makes of an opaque [color].
Color invertedLightness(Color color) {
  double channel(int row) =>
      (_matrix[row * 5] * color.r +
              _matrix[row * 5 + 1] * color.g +
              _matrix[row * 5 + 2] * color.b +
              1)
          .clamp(0.0, 1.0);
  return Color.from(
    alpha: color.a,
    red: channel(0),
    green: channel(1),
    blue: channel(2),
  );
}

/// The color of a stroke on a page shown with [invertLightness]: same hue,
/// opposite lightness, so black ink turns white and red stays red.
Color strokeColor(int colorValue, {required bool inverted}) {
  final color = Color(colorValue);
  if (!inverted) return color;
  final hsl = HSLColor.fromColor(color);
  return hsl.withLightness(1 - hsl.lightness).toColor();
}
