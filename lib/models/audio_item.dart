enum AudioType { Naat, Hamd, Nohay, Qawwali }

class AudioItem {
  final String title;
  final String artist;
  final String url;
  final AudioType type;
  bool isFavourite;

  AudioItem({
    required this.title,
    required this.artist,
    required this.url,
    required this.type,
    this.isFavourite = false,
  });

  // ✅ Override equality so indexOf works
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AudioItem && runtimeType == other.runtimeType && url == other.url;

  @override
  int get hashCode => url.hashCode;
}
