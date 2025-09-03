import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import '../core/audio_player_manager.dart';
import '../models/audio_item.dart';
import '../core/app_themes.dart';

class PlayerScreen extends StatefulWidget {
  final AudioItem item;
  final List<AudioItem> queue; // mandatory queue for next/prev

  const PlayerScreen({super.key, required this.item, required this.queue});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late AudioPlayerManager manager;
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    manager = Provider.of<AudioPlayerManager>(context, listen: false);
    player = manager.player;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Set queue and play the selected item
      manager.setQueue(widget.queue);
      manager.playItem(widget.item);
    });
  }

  LinearGradient _getGradient(AudioType type) {
    switch (type) {
      case AudioType.Naat:
        return LinearGradient(
            colors: AppThemes.getNaatGradient(),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight);
      case AudioType.Hamd:
        return LinearGradient(
            colors: AppThemes.getHamdGradient(),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight);
      case AudioType.Nohay:
        return LinearGradient(
            colors: AppThemes.getNohayGradient(),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight);
      case AudioType.Qawwali:
        return LinearGradient(
            colors: AppThemes.getQawwaliGradient(),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight);
    }
  }

  @override
  Widget build(BuildContext context) {
     

    return Container(
      decoration: BoxDecoration(
        gradient: _getGradient(widget.item.type),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              // Top buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_downward,
                          color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    IconButton(
                      icon: Icon(Icons.close,
                          color: Colors.white, size: 28),
                      onPressed: () {
                        manager.stop();
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Album Art
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black26,
                          blurRadius: 30,
                          offset: Offset(0, 15))
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "assets/images/islamiplayer.png",
                      height: 260,
                      width: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Title & Artist
              ValueListenableBuilder<AudioItem?>(
                valueListenable: manager.currentItemNotifier,
                builder: (context, currentItem, _) {
                  final itemToShow = currentItem ?? widget.item;
                  return Column(
                    children: [
                      Text(
                        itemToShow.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        itemToShow.artist,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),

              // Progress bar
              StreamBuilder<Duration>(
                stream: player.positionStream,
                builder: (context, snapshot) {
                  final position = snapshot.data ?? Duration.zero;
                  final total = player.duration ?? Duration.zero;
                  return Column(
                    children: [
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: Colors.white,
                          inactiveTrackColor: Colors.white54,
                          thumbColor: Colors.white,
                          overlayColor: Colors.white24,
                          trackHeight: 4,
                          thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
                        ),
                        child: Slider(
                          value: position.inSeconds
                              .clamp(0, total.inSeconds)
                              .toDouble(),
                          max: total.inSeconds.toDouble() > 0
                              ? total.inSeconds.toDouble()
                              : 1,
                          onChanged: (val) =>
                              player.seek(Duration(seconds: val.toInt())),
                        ),
                      ),
                      Text(
                        "${_formatDuration(position)} / ${_formatDuration(total)}",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // Controls
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Previous
                    IconButton(
                      icon: Icon(Icons.skip_previous, color: Colors.white),
                      iconSize: 36,
                      onPressed: () => manager.playPrevious(),
                    ),

                    // Play/Pause
                    ValueListenableBuilder<bool>(
                      valueListenable: manager.isPlayingNotifier,
                      builder: (context, playing, _) {
                        return IconButton(
                          icon: Icon(
                              playing
                                  ? Icons.pause_circle_filled
                                  : Icons.play_circle_filled,
                              color: Colors.white),
                          iconSize: 60,
                          onPressed: () => manager.togglePlayPause(),
                        );
                      },
                    ),

                    // Next
                    IconButton(
                      icon: Icon(Icons.skip_next, color: Colors.white),
                      iconSize: 36,
                      onPressed: () => manager.playNext(),
                    ),

                    // Repeat
                    IconButton(
                      icon: Icon(
                        manager.isRepeating ? Icons.repeat_one : Icons.repeat,
                        color: Colors.white, // always white
                      ),
                      iconSize: 28,
                      onPressed: () {
                        setState(() {
                          manager.toggleRepeat();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }
}
