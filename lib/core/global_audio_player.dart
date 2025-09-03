// lib/core/global_audio_player.dart
import 'package:just_audio/just_audio.dart';

class GlobalAudioPlayer {
  static final AudioPlayer _player = AudioPlayer();

  static AudioPlayer get player => _player;
}
