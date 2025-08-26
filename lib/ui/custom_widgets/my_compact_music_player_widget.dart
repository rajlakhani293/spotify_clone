import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:spotify_clone/domain/ui_helper.dart';

class MyCompactMusicPlayerWidget extends StatefulWidget {
  final String songTitle;
  final String aLbumTitle;
  final String thumbnailPath;
  final bool isBluetooth;
  final String bluetoothName;
  final double mHeight;
  final Color bgColor;

  const MyCompactMusicPlayerWidget({
    super.key,
    required this.songTitle,
    required this.aLbumTitle,
    required this.thumbnailPath,
    this.isBluetooth = false,
    this.bluetoothName = "",
    this.mHeight = 60,
    this.bgColor = Colors.grey,
  });

  @override
  State<MyCompactMusicPlayerWidget> createState() =>
      _MyCompactMusicPlayerWidgetState();
}

class _MyCompactMusicPlayerWidgetState
    extends State<MyCompactMusicPlayerWidget> {
  PaletteGenerator? paletteGenerator;

  @override
  void initState() {
    super.initState();
    initializeColorPalette();
  }

  initializeColorPalette() async {
    paletteGenerator = await getColorPalette(widget.thumbnailPath);
    setState(() {

    });

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.mHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color:
            paletteGenerator != null
                ? paletteGenerator!.dominantColor!.color.withOpacity(0.4)
                : widget.bgColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          children: [
            Row(
              children: [
                // Thumbnail
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    image: DecorationImage(
                      image: AssetImage(widget.thumbnailPath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: widget.songTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(
                              text: " • ${widget.aLbumTitle}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 11,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),

                      if (widget.isBluetooth)
                        Row(
                          children: [
                            const Icon(
                              Icons.bluetooth,
                              size: 13,
                              color: Colors.green,
                            ),
                            Flexible(
                              child: Text(
                                widget.bluetoothName,
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 11,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.bluetooth, color: Colors.green, size: 20),
                const SizedBox(width: 16),
                const Icon(Icons.pause, color: Colors.white, size: 22),
              ],
            ),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: 0.4,
                valueColor: AlwaysStoppedAnimation<Color>(
                  paletteGenerator?.darkVibrantColor?.color.withOpacity(1) ??
                      Colors.grey,
                ),
                backgroundColor: Colors.white.withOpacity(0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }


}
