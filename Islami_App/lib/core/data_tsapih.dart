class TasbihItem {
  String text; // النص
  int counter; // عدد الضغطات الحالية
  final int maxPress; // الحد الأقصى للضغطات

  TasbihItem({required this.text, this.counter = 0, this.maxPress = 10});

  // دالة بتزود العداد وترجع true لو المفروض ننتقل للذكر اللي بعده
  bool onPress() {
    counter++;
    if (counter >= maxPress) {
      counter = 0; // نصفر العداد
      return true; // معناه انتقل للذكر اللي بعده
    }
    return false;
  }
}

class Taspih {
  static List<TasbihItem> items = [
    TasbihItem(text: "سُبْحَانَ اللَّهِ"),
    TasbihItem(text: "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ"),
    TasbihItem(text: "سُبْحَانَ اللَّهِ وَالْحَمْدُ لِلَّهِ"),
    TasbihItem(text: "سُبْحَانَ اللهِ العَظِيمِ وَبِحَمْدِهِ"),
    TasbihItem(
      text: "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ ، سُبْحَانَ اللَّهِ الْعَظِيمِ",
    ),
    TasbihItem(text: "لا إلَه إلّا اللهُ وَحْدَهُ لَا شَرِيكَ لَهُ..."),
    TasbihItem(text: "لا حَوْلَ وَلا قُوَّةَ إِلا بِاللَّهِ"),
    TasbihItem(text: "الْحَمْدُ للّهِ رَبِّ الْعَالَمِينَ"),
    TasbihItem(
      text: "اللَّهُم صَلِّ وَسَلِم وَبَارِك عَلَى سَيِّدِنَا مُحَمَّد",
    ),
    TasbihItem(text: "أستغفر الله"),
    TasbihItem(text: "سُبْحَانَ الْلَّهِ، وَالْحَمْدُ لِلَّهِ..."),
    TasbihItem(text: "لَا إِلَهَ إِلَّا اللَّهُ"),
    TasbihItem(text: "اللَّهُ أَكْبَرُ"),
    TasbihItem(text: "سُبْحَانَ اللَّهِ ، وَالْحَمْدُ لِلَّهِ ..."),
    TasbihItem(text: "الْحَمْدُ لِلَّهِ حَمْدًا كَثِيرًا..."),
    TasbihItem(text: "اللَّهُ أَكْبَرُ كَبِيرًا ، وَالْحَمْدُ لِلَّهِ ..."),
    TasbihItem(
      text: "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ ...",
    ),
  ];
}
