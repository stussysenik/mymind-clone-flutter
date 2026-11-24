import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mymind/core/design/tokens.dart';

void main() {
  test('centralized tokens carry the canonical palette and touch target', () {
    expect(AppTokens.accent, const Color(0xFFFF6B4A));
    expect(AppTokens.lightBackground, const Color(0xFFF7F6F3));
    expect(AppTokens.darkBackground, const Color(0xFF0B1020));
    expect(AppTokens.touchTarget, greaterThanOrEqualTo(44));
  });
}
