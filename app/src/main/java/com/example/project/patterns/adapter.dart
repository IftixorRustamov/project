abstract class MediaPlayer {
  void play(String filename);
}

class Mp3Player {
  void playMp3(String filename) {
    //* logicb e
    print("Playing MP3: $filename");
  }
}

class Mp3Adapter implements MediaPlayer {
  final Mp3Player mp3;

  Mp3Adapter(this.mp3);

  @override
  void play(String filename) {
    //* logic
    mp3.playMp3(filename);
  }
}

void main() {
  Mp3Player mp3 = Mp3Player();
  MediaPlayer player = Mp3Adapter(mp3);

  player.play("song.mp3");
}
