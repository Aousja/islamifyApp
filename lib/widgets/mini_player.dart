import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/audio_player_manager.dart';
import '../screens/player_screen.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = Provider.of<AudioPlayerManager>(context);
    final current = manager.currentItem;

    if (current == null) return const SizedBox.shrink();

    final cs = Theme.of(context).colorScheme;
    final queue = manager.queue;
    final idx = queue.indexOf(current);
    final inQueue = idx != -1;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: cs.secondary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🔹 Icon thumbnail
          Container(
            decoration: BoxDecoration(
              color: cs.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                "assets/images/islamiplayer.png",
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // 🔹 Title + Artist
          Expanded(
            child: GestureDetector(
              onTap: () {
        Navigator.of(context).push(
  PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 350),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (_, animation, __) => PlayerScreen(
      item: current,   // currently tapped audio
      queue: manager.queue, // full list of Naat audios
    ),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Slide UP when opening (push)
      final slideIn = Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(animation);

      // Slide DOWN when closing (pop)
      final slideOut = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0, 1),
      ).animate(secondaryAnimation);

      return SlideTransition(
        position: slideIn, // handles push
        child: SlideTransition(
          position: slideOut, // handles pop
          child: child,
        ),
      );
    },
  ),
);

              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    current.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    current.artist,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Previous (disabled if first OR not in queue)
          IconButton(
            icon: Icon(
              Icons.skip_previous,
              color: (inQueue && idx > 0) ? Colors.white : Colors.white30,
              size: 26,
            ),
            onPressed: (inQueue && idx > 0) ? () => manager.playPrevious() : null,
          ),

          // 🔹 Play / Pause with StreamBuilder
          StreamBuilder<bool>(
            stream: manager.player.playingStream,
            initialData: manager.player.playing,
            builder: (context, snapshot) {
              final isPlaying = snapshot.data ?? false;
              return IconButton(
                icon: Icon(
                  isPlaying ? Icons.pause_circle : Icons.play_circle,
                  color: Colors.white,
                  size: 32,
                ),
                onPressed: () => manager.togglePlayPause(),
              );
            },
          ),

          // 🔹 Next (disabled if last OR not in queue)
          IconButton(
            icon: Icon(
              Icons.skip_next,
              color: (inQueue && idx < queue.length - 1)
                  ? Colors.white
                  : Colors.white30,
              size: 26,
            ),
            onPressed: (inQueue && idx < queue.length - 1)
                ? () => manager.playNext()
                : null,
          ),

          // 🔹 Close
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 22),
            onPressed: () => manager.stop(),
          ),
        ],
      ),
    );
  }
}
