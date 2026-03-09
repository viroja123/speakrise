import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ListeningTab extends StatefulWidget {
  const ListeningTab({super.key});

  @override
  State<ListeningTab> createState() => _ListeningTabState();
}

class _ListeningTabState extends State<ListeningTab> {
  late FlutterTts flutterTts;
  int? _playingIndex;

  final List<Map<String, String>> listeningMaterials = List.generate(
    10,
    (index) => {
      "title": "Audio Lesson ${index + 1}",
      "duration": "Duration: ${(index + 1) * 3 + 2} mins",
      "description":
          "Improve your listening comprehension by tuning into this immersive audio lesson focused on everyday conversations and pronunciation.",
    },
  );

  @override
  void initState() {
    super.initState();
    initTts();
  }

  initTts() {
    flutterTts = FlutterTts();

    flutterTts.setCompletionHandler(() {
      setState(() {
        _playingIndex = null;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        _playingIndex = null;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        _playingIndex = null;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    flutterTts.stop();
  }

  Future _speak(int index, String text) async {
    await flutterTts.setVolume(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setPitch(1.0);

    try {
      List<dynamic> voices = await flutterTts.getVoices;
      for (var voice in voices) {
        String name = voice["name"].toString().toLowerCase();
        // Standard Android/iOS male voice identifiers
        if (name.contains("male") ||
            name.contains("tpd") ||
            name.contains("iom") ||
            name.contains("rjs") ||
            name.contains("ind")) {
          await flutterTts.setVoice({
            "name": voice["name"],
            "locale": voice["locale"],
          });
          break;
        }
      }
    } catch (e) {
      debugPrint("Voice setting error: $e");
    }

    if (text.isNotEmpty) {
      await flutterTts.speak(text);
      setState(() {
        _playingIndex = index;
      });
    }
  }

  Future _stop() async {
    var result = await flutterTts.stop();
    if (result == 1) {
      setState(() {
        _playingIndex = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
      itemCount: listeningMaterials.length,
      separatorBuilder: (context, index) => const SizedBox(height: 15),
      itemBuilder: (context, index) {
        final item = listeningMaterials[index];
        bool isPlaying = _playingIndex == index;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.headphones,
                      color: Color(0xFFFF7417),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["title"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_filled,
                              size: 14,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item["duration"]!,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (isPlaying) {
                        _stop();
                      } else {
                        // Stop any currently playing audio before starting a new one
                        if (_playingIndex != null) _stop();
                        _speak(index, item["description"]!);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isPlaying ? Colors.red : const Color(0xFFFF7417),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPlaying ? Icons.stop : Icons.play_arrow,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                item["description"]!,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
