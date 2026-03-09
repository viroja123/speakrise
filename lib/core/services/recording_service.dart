import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class RecordingService {
  static final RecordingService _instance = RecordingService._internal();

  factory RecordingService() {
    return _instance;
  }

  RecordingService._internal();

  List<Map<String, dynamic>> _savedRecordings = [];

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final String? recordingsJson = prefs.getString('saved_recordings');
    if (recordingsJson != null) {
      final List<dynamic> decoded = jsonDecode(recordingsJson);
      _savedRecordings = decoded
          .map(
            (e) => {
              "id": e["id"] ?? DateTime.now().millisecondsSinceEpoch.toString(),
              "text": e["text"],
              "date": DateTime.parse(e["date"]),
            },
          )
          .toList();
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> toSave = _savedRecordings
        .map(
          (e) => {
            "id": e["id"],
            "text": e["text"],
            "date": (e["date"] as DateTime).toIso8601String(),
          },
        )
        .toList();
    await prefs.setString('saved_recordings', jsonEncode(toSave));
  }

  Future<void> addRecording(String text, DateTime date) async {
    _savedRecordings.add({
      "id": DateTime.now().millisecondsSinceEpoch.toString(),
      "text": text,
      "date": date,
    });
    await _saveToPrefs();
  }

  Future<void> removeRecording(String id) async {
    _savedRecordings.removeWhere((element) => element["id"] == id);
    await _saveToPrefs();
  }

  List<Map<String, dynamic>> getRecordings() {
    return _savedRecordings.reversed.toList();
  }
}
