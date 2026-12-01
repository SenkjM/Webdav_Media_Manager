// SPDX-License-Identifier: AGPL-3.0-or-later
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/screens/image_viewer_screen.dart';

Widget _error(
  BuildContext context,
  Object error,
  StackTrace? stackTrace,
) => const SizedBox.shrink();

void _expectWidthKeyedDecode(Image image, int decodeWidth) {
  expect(image.image, isA<ResizeImage>());
  final resize = image.image as ResizeImage;
  expect(resize.width, decodeWidth);
  // A height target makes the codec resize to an exact WxH bitmap, dropping
  // the source ratio (the stretched-page bug). It must stay null.
  expect(resize.height, isNull);
}

void main() {
  test('page images decode by width so the source aspect ratio survives', () {
    final img = imageFileForPage(
      File('${Directory.systemTemp.path}/page-image-test.png'),
      fit: BoxFit.contain,
      decodeWidth: 720,
      errorBuilder: _error,
    );

    expect(img.fit, BoxFit.contain);
    expect(img.width, double.infinity);
    expect(img.height, double.infinity);
    _expectWidthKeyedDecode(img, 720);
  });

  test('cover fit uses the same width-keyed decode', () {
    final img = imageFileForPage(
      File('${Directory.systemTemp.path}/page-image-cover-test.png'),
      fit: BoxFit.cover,
      decodeWidth: 480,
      errorBuilder: _error,
    );

    expect(img.fit, BoxFit.cover);
    _expectWidthKeyedDecode(img, 480);
  });
}
