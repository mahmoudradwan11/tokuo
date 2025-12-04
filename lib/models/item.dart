import 'package:just_audio/just_audio.dart';

class ItemModel {
  final String? image;
  final String jpName;
  final String enName;
  final String sound;
  const ItemModel({
    this.image,
    required this.jpName,
    required this.enName,
    required this.sound,
  });
  void playItemSound() {
    final player = AudioPlayer();
    player.setAsset(sound);
    player.play();
  }
}
