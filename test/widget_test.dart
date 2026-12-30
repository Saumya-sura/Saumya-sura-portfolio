import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_website/providers/color_provider.dart';
import 'package:portfolio_website/services/sound_service.dart';

void main() {
  test('SoundService toggles mute state cleanly on VM', () {
    final sound = SoundService();
    final initial = sound.isMuted;
    sound.toggleMute();
    expect(sound.isMuted, isNot(initial));
    sound.playClick();
    sound.toggleMute();
    expect(sound.isMuted, initial);
  });

  test('ColorProvider updates active accent color and name', () {
    final provider = ColorProvider();
    expect(provider.colorName, 'Electric Blue');

    provider.setColor(Colors.teal, 'Teal');
    expect(provider.color, Colors.teal);
    expect(provider.colorName, 'Teal');
  });
}
