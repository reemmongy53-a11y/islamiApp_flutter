import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider {
  static const String _Chapters_Key = "Most_Recent";
  late SharedPreferences _sharedPreferences;

  MostRecentProvider._() {
    _initSharedPreferences();
  }

  static MostRecentProvider? _mostRecentProvider = null;

  static Future<void> init() async {
    if (_mostRecentProvider == null) {
      _mostRecentProvider = MostRecentProvider._();
      await _mostRecentProvider?._initSharedPreferences();
    }
  }

  static MostRecentProvider getInstant() {
    if (_mostRecentProvider == null) {
      throw Exception(
        "make sure to call init before useing "
        "get Instance",
      );
    }
    return _mostRecentProvider!;
  }

  Future<void> _initSharedPreferences() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  void saveChapter(int index) async {
    var storedList = (_sharedPreferences.getStringList(_Chapters_Key) ?? [])
        .map((chapterIndexString) => int.parse(chapterIndexString))
        .toList();
    storedList.remove(index);
    storedList.insert(0, index);
    await _sharedPreferences.setStringList(
      _Chapters_Key,
      storedList.map((e) => e.toString()).toList(),
    );
  }

  List<int> grtMostRecentChapter() {
    return (_sharedPreferences.getStringList(_Chapters_Key) ?? [])
        .map((chapterIndexString) => int.parse(chapterIndexString))
        .toList();
  }
}
