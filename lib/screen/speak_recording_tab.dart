import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:speakrise/core/services/recording_service.dart';
import 'package:speakrise/core/constants/app_colors.dart';

class SpeakRecordingTab extends StatefulWidget {
  const SpeakRecordingTab({super.key});

  @override
  State<SpeakRecordingTab> createState() => _SpeakRecordingTabState();
}

class _SpeakRecordingTabState extends State<SpeakRecordingTab> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = 'Press the button and start speaking';
  double _confidence = 1.0;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) {
          if (val == 'done') {
            setState(() => _isListening = false);
            _saveRecording();
          }
        },
        onError: (val) => print('onError: $val'),
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _text = val.recognizedWords;
            if (val.hasConfidenceRating && val.confidence > 0) {
              _confidence = val.confidence;
            }
          }),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
      _saveRecording();
    }
  }

  void _saveRecording() async {
    if (_text.isNotEmpty && _text != 'Press the button and start speaking') {
      await RecordingService().addRecording(_text, DateTime.now());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Recording saved to Review tab"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
      setState(() {
        _text = 'Press the button and start speaking';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.shade200, width: 2),
            ),
            child: Text(
              _text,
              style: TextStyle(
                fontSize: 24,
                color: _isListening ? Colors.black87 : Colors.black54,
                fontWeight: _isListening ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
          if (_isListening)
            Text(
              "Confidence: ${(_confidence * 100.0).toStringAsFixed(1)}%",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          const SizedBox(height: 60),
          GestureDetector(
            onTap: _listen,
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: _isListening
                      ? [Colors.red, Colors.redAccent]
                      : [const Color(0xFFFF8A00), const Color(0xFFFF5E3A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _isListening
                        ? Colors.red.withOpacity(0.5)
                        : const Color(0xFFFF6A00).withOpacity(0.5),
                    blurRadius: _isListening ? 30 : 20,
                    spreadRadius: _isListening ? 10 : 5,
                  ),
                ],
              ),
              child: Icon(
                _isListening ? Icons.mic : Icons.mic_none,
                color: Colors.white,
                size: 50,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _isListening ? "Listening..." : "Tap to speak",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _isListening ? Colors.red : AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
