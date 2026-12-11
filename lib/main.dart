import 'package:flutter/material.dart';

void main() {
  runApp(AzkarApp());
}

class AzkarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أذكار الصباح والمساء',
      theme: ThemeData(
        primaryColor: Color(0xFF0D5C3F),
        scaffoldBackgroundColor: Color(0xFFF7F3E8),
      ),
      home: HomePage(),
    );
  }
}

class Zekr {
  final String text;
  final String virtue;
  final int count;
  Zekr(this.text, this.virtue, this.count);
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;

  List<Zekr> sabah = [
    Zekr('أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ', 'من قالها حين يصبح حفظه الله', 1),
    Zekr('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', 'حطت خطاياه وإن كانت مثل زبد البحر', 100),
    Zekr('أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ', 'من قالها غفر الله له', 100),
    Zekr('لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ', 'كانت له عدل عشر رقاب', 10),
    Zekr('بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ', 'لم تضره فجأة بلاء', 3),
    Zekr('أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ', 'لم تضره شيء', 3),
    Zekr('اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ', 'سيد الاستغفار، من قالها موقناً دخل الجنة', 1),
    Zekr('اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ', 'دعاء الصباح', 1),
  ];

  List<Zekr> masaa = [
    Zekr('أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ', 'من قالها حين يمسي حفظه الله', 1),
    Zekr('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', 'حطت خطاياه وإن كانت مثل زبد البحر', 100),
    Zekr('أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ', 'من قالها غفر الله له', 100),
    Zekr('بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ', 'لم تضره فجأة بلاء', 3),
    Zekr('أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ', 'لم تضره شيء', 3),
    Zekr('اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ', 'دعاء المساء', 1),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF0D5C3F),
          centerTitle: true,
          title: Text('أذكار الصباح والمساء', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 19)),
          bottom: TabBar(
            indicatorColor: Colors.amber,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            isScrollable: true,
            tabs: [
              Tab(text: '🌅 الصباح'),
              Tab(text: '🌙 المساء'),
              Tab(text: '📿 السبحة'),
              Tab(text: '👤 من نحن'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildList(sabah),
            buildList(masaa),
            buildCounter(),
            buildAbout(),
          ],
        ),
      ),
    );
  }

  Widget buildList(List<Zekr> list) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          margin: EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(list[index].text, textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: TextStyle(fontSize: 20, height: 1.8)),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(20)),
                  child: Text('الفضل: ${list[index].virtue}', textAlign: TextAlign.right, style: TextStyle(color: Color(0xFF0D5C3F), fontSize: 13)),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF0D5C3F), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                      child: Text('التكرار: ${list[index].count} مرة', style: TextStyle(color: Colors.white)),
                    ),
                    Icon(Icons.share, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildCounter() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('سبحان الله وبحمده', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0D5C3F))),
          SizedBox(height: 20),
          Container(
            width: 200, height: 200,
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
            child: Center(child: Text('$counter', style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Color(0xFF0D5C3F)))),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () { setState(() { counter++; }); },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF0D5C3F), padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                child: Text('اضغط للتسبيح', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () { setState(() { counter = 0; }); },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: CircleBorder(), padding: EdgeInsets.all(15)),
                child: Icon(Icons.refresh, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildAbout() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 20),
          Container(
            width: 120, height: 120,
            decoration: BoxDecoration(color: Color(0xFF0D5C3F), shape: BoxShape.circle),
            child: Center(child: Text('م', style: TextStyle(fontSize: 60, color: Colors.white, fontWeight: FontWeight.bold))),
          ),
          SizedBox(height: 15),
          Text('تطبيق أذكار الصباح والمساء', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D5C3F))),
          SizedBox(height: 5),
          Text('الإصدار 1.0.0', style: TextStyle(fontSize: 16, color: Colors.grey)),
          SizedBox(height: 20),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('نشر وتطوير', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 5),
                  Text('محمد فضل حسين الفقيه', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('انشر التطبيق ولك الأجر، الدال على الخير كفاعله', textAlign: TextAlign.center, style: TextStyle(fontSize: 15, height: 1.6)),
                ],
              ),
            ),
          ),
          SizedBox(height: 15),
          Text('تابعني على التواصل الاجتماعي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)]),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, color: Color(0xFF0D5C3F)),
                SizedBox(width: 8),
                Text('@mohmedfkeh77', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 15),
          Text('فيسبوك - انستقرام - ثريدز', style: TextStyle(color: Colors.grey)),
          SizedBox(height: 20),
          Text('© 2026 محمد فضل - جميع الحقوق محفوظة', style: TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}