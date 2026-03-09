import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SubCategoryDetailScreen extends StatefulWidget {
  final String title;
  final String description;

  const SubCategoryDetailScreen({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<SubCategoryDetailScreen> createState() =>
      _SubCategoryDetailScreenState();
}

class _SubCategoryDetailScreenState extends State<SubCategoryDetailScreen> {
  late FlutterTts flutterTts;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    initTts();
  }

  initTts() {
    flutterTts = FlutterTts();

    flutterTts.setStartHandler(() {
      setState(() {
        isPlaying = true;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        isPlaying = false;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        isPlaying = false;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        isPlaying = false;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    flutterTts.stop();
  }

  Future _speak() async {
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

    if (widget.description.isNotEmpty) {
      await flutterTts.speak(widget.description);
      setState(() {
        isPlaying = true;
      });
    }
  }

  Future _stop() async {
    var result = await flutterTts.stop();
    if (result == 1) {
      setState(() {
        isPlaying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Details",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF7417),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.orange.shade100),
              ),
              child: Text(
                widget.description,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Center(
              child: FloatingActionButton.extended(
                backgroundColor: isPlaying
                    ? Colors.red
                    : const Color(0xFFFF7417),
                onPressed: () {
                  if (isPlaying) {
                    _stop();
                  } else {
                    _speak();
                  }
                },
                icon: Icon(
                  isPlaying ? Icons.stop : Icons.volume_up,
                  color: Colors.white,
                ),
                label: Text(
                  isPlaying ? "Stop Audio" : "Play Audio",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
