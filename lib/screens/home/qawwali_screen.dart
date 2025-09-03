// lib/screens/home/qawwali_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/audio_card.dart';
import '../../models/audio_item.dart';
import '../../core/cloudinary_service.dart';
import '../../core/audio_player_manager.dart';   // ✅ global manager
import '../../widgets/mini_player.dart';         // ✅ mini player
import '../player_screen.dart';                  // ✅ full player screen
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert'; // ✅ for base64 encoding

/// ✅ Firestore Favourite Service
class FavouriteService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  /// Convert URL → safe docId
  String _safeId(String url) => base64Url.encode(utf8.encode(url));

  /// Add favourite (doc.id = encoded url, but store real url in field)
  Future<void> addFavourite(String url) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db
        .collection('users')
        .doc(user.uid)
        .collection('favourites')
        .doc(_safeId(url))
        .set({
      "url": url,
      "type": "Qawwali", // ✅ mark type
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// Remove favourite
  Future<void> removeFavourite(String url) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db
        .collection('users')
        .doc(user.uid)
        .collection('favourites')
        .doc(_safeId(url))
        .delete();
  }

  /// Stream favourites (list of URLs)
  Stream<List<String>> favouritesStream() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();

    return _db
        .collection('users')
        .doc(user.uid)
        .collection('favourites')
        .where("type", isEqualTo: "Qawwali") // ✅ only qawwalis
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => doc['url'] as String).toList());
  }
}

final favService = FavouriteService();

class QawwaliScreen extends StatefulWidget {
  final bool showPlaylist;
  final bool showFavourites;
  final String? searchQuery; // ✅ Add this

  const QawwaliScreen({
    super.key,
    this.showPlaylist = false,
    this.showFavourites = false,
    this.searchQuery,
  });

  @override
  State<QawwaliScreen> createState() => _QawwaliScreenState();
}

class _QawwaliScreenState extends State<QawwaliScreen> {
  List<AudioItem> _qawwalis = [];
  bool _localShowFavourites = false;
  final CloudinaryService _cloudinaryService = CloudinaryService();

  @override
  void initState() {
    super.initState();
    _localShowFavourites = widget.showFavourites;
    _fetchAudios();
  }

  Future<void> _fetchAudios() async {
    final items = await _cloudinaryService.fetchQawwalis();
    if (!mounted) return;
    setState(() => _qawwalis = items);
  }

  // 🔎 Apply filters
  List<AudioItem> _applyFilters(List<String> favUrls) {
    List<AudioItem> list = _qawwalis;

    // mark each audio with favourite status
    for (var a in list) {
      a.isFavourite = favUrls.contains(a.url);
    }

    if (_localShowFavourites) {
      list = list.where((a) => a.isFavourite).toList();
    }

    if (widget.searchQuery != null && widget.searchQuery!.isNotEmpty) {
      final query = widget.searchQuery!.toLowerCase();
      list = list
          .where((a) =>
              a.title.toLowerCase().contains(query) ||
              a.artist.toLowerCase().contains(query))
          .toList();
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final manager = Provider.of<AudioPlayerManager>(context);

    return StreamBuilder<List<String>>(
      stream: favService.favouritesStream(),
      builder: (context, snapshot) {
        final favUrls = snapshot.data ?? [];
        final displayedList = _applyFilters(favUrls);

        return Scaffold(
          body: Stack(
            children: [
              _qawwalis.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(9, 12, 9, 120),
                            itemCount: displayedList.length,
                            separatorBuilder: (_, __) => const SizedBox(),
                            itemBuilder: (_, i) {
                              final audio = displayedList[i];

                              return AudioCard(
                                title: audio.title,
                                subtitle: audio.artist,
                                background: cs.primary,
                                titleColor: cs.onPrimary,
                                subtitleColor:
                                    cs.onPrimary.withOpacity(.85),
                                leading: Container(
                                  decoration: BoxDecoration(
                                    color: cs.secondary,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(5),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.asset(
                                      "assets/images/tabla.png",
                                      width: 36,
                                      height: 36,
                                      fit: BoxFit.cover,
                                      color: cs.tertiary,
                                      colorBlendMode: BlendMode.modulate,
                                    ),
                                  ),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // ▶️ Play / Pause → open full PlayerScreen
                                    StreamBuilder<bool>(
                                      stream: manager.player.playingStream,
                                      initialData: manager.player.playing,
                                      builder: (context, snapshot) {
                                        final isPlaying =
                                            snapshot.data ?? false;
                                        final isCurrent =
                                            manager.currentItem == audio;

                                        return IconButton(
                                          icon: Icon(
                                            isCurrent && isPlaying
                                                ? Icons.pause_circle
                                                : Icons.play_circle,
                                            color: Colors.white,
                                            size: 32,
                                          ),
                                          onPressed: () {
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                            Navigator.of(context).push(
                                              PageRouteBuilder(
                                                transitionDuration:
                                                    const Duration(
                                                        milliseconds: 350),
                                                reverseTransitionDuration:
                                                    const Duration(
                                                        milliseconds: 350),
                                                pageBuilder: (_,
                                                        animation, __) =>
                                                    PlayerScreen(
                                                  item: audio,
                                                  queue: _qawwalis,
                                                ),
                                                transitionsBuilder: (context,
                                                    animation,
                                                    secondaryAnimation,
                                                    child) {
                                                  final slideIn =
                                                      Tween<Offset>(
                                                    begin:
                                                        const Offset(0, 1),
                                                    end: Offset.zero,
                                                  ).animate(animation);

                                                  final slideOut =
                                                      Tween<Offset>(
                                                    begin: Offset.zero,
                                                    end:
                                                        const Offset(0, 1),
                                                  ).animate(
                                                          secondaryAnimation);

                                                  return SlideTransition(
                                                    position: slideIn,
                                                    child: SlideTransition(
                                                      position: slideOut,
                                                      child: child,
                                                    ),
                                                  );
                                                },
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),

                                    // ❤️ Favourite button
                                    IconButton(
                                      icon: Icon(
                                        audio.isFavourite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        if (audio.isFavourite) {
                                          favService
                                              .removeFavourite(audio.url);
                                        } else {
                                          favService
                                              .addFavourite(audio.url);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

              // 🔹 MiniPlayer fixed at bottom
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: MiniPlayer(),
                  ),
                ),
              ),

              // 🔹 FAB above MiniPlayer
              if (!widget.showFavourites)
                Positioned(
                  right: 16,
                  bottom: 100,
                  child: FloatingActionButton(
                    backgroundColor: cs.secondary,
                    child: Icon(
                      _localShowFavourites
                          ? Icons.star
                          : Icons.music_note,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      setState(() =>
                          _localShowFavourites = !_localShowFavourites);
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
