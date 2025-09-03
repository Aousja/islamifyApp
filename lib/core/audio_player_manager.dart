import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import '../models/audio_item.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AudioPlayerManager extends ChangeNotifier {
  static AudioPlayerManager? _instance;
  factory AudioPlayerManager() => _instance ??= AudioPlayerManager._internal();

  final AudioPlayer _player = AudioPlayer();
  AudioItem? _currentItem;
  List<AudioItem> _queue = [];

  /// Notifier for play/pause
  final ValueNotifier<bool> isPlayingNotifier = ValueNotifier(false);
  /// Notifier for current item
  final ValueNotifier<AudioItem?> currentItemNotifier = ValueNotifier(null);

  /// Repeat current track
  bool isRepeating = false;

  AudioPlayerManager._internal() {
    // Track play/pause state
    _player.playerStateStream.listen((state) {
      isPlayingNotifier.value = state.playing;
      notifyListeners();
    });

    // Auto-play next track when current finishes
    _player.processingStateStream.listen((state) {
      if (state == ProcessingState.completed) {
        if (isRepeating && _currentItem != null) {
          // Repeat the same track from the start
          _player.seek(Duration.zero);
          _player.play();
        } else {
          playNext();
        }
      }
    });
  }

  AudioPlayer get player => _player;
  AudioItem? get currentItem => _currentItem;
  List<AudioItem> get queue => List.unmodifiable(_queue);
  bool get isPlaying => _player.playing;

  /// Set the queue
  void setQueue(List<AudioItem> items) {
    _queue = items;
  }

  /// Toggle repeat
  void toggleRepeat() {
    isRepeating = !isRepeating;
    notifyListeners();
  }

  /// Play a specific item
  Future<void> playItem(AudioItem item) async {
    if (_currentItem?.url == item.url) {
      _player.play();
      return;
    }

    _currentItem = item;
    currentItemNotifier.value = item;

    try {
      await _player.setUrl(item.url);
      await _player.play();
      isPlayingNotifier.value = true;
    } catch (e) {
      debugPrint('Error playing ${item.title}: $e');
    }

    notifyListeners();
  }

  /// Stop playback
  Future<void> stop() async {
    await _player.stop();
    _currentItem = null;
    currentItemNotifier.value = null;
    isPlayingNotifier.value = false;
    notifyListeners();
  }

  /// Play next track
  void playNext() {
    if (_queue.isEmpty) return;

    int idx = _queue.indexWhere((e) => e.url == _currentItem?.url);
    int nextIdx = (idx + 1) % _queue.length;
    playItem(_queue[nextIdx]);
  }

  /// Play previous track
  void playPrevious() {
    if (_queue.isEmpty) return;

    int idx = _queue.indexWhere((e) => e.url == _currentItem?.url);
    int prevIdx = (idx - 1 + _queue.length) % _queue.length;
    playItem(_queue[prevIdx]);
  }

  /// Toggle play/pause
  void togglePlayPause() {
    if (_player.playing) {
      _player.pause();
      isPlayingNotifier.value = false;
    } else {
      _player.play();
      isPlayingNotifier.value = true;
    }
    notifyListeners();
  }

  /// 🚨 NEW: Dispose player when logging out
  Future<void> disposePlayer() async {
    await _player.stop();
    await _player.dispose();
    _currentItem = null;
    _queue = [];
    currentItemNotifier.value = null;
    isPlayingNotifier.value = false;
    _instance = null; // reset singleton
    notifyListeners();
  }
}

class FavouriteService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  /// Add favourite
  Future<void> addFavourite(String audioId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _db.collection("users")
        .doc(uid)
        .collection("favourites")
        .doc(audioId)
        .set({"createdAt": FieldValue.serverTimestamp()});
  }

  /// Remove favourite
  Future<void> removeFavourite(String audioId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _db.collection("users")
        .doc(uid)
        .collection("favourites")
        .doc(audioId)
        .delete();
  }

  /// Listen to favourites (realtime updates)
  Stream<List<String>> favouritesStream() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return const Stream.empty();
    return _db.collection("users")
        .doc(uid)
        .collection("favourites")
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.id).toList());
  }
}