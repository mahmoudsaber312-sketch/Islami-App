import 'package:flutter/material.dart';
import 'package:islami_app/modules/splash/layout/hadith/hadith_view.dart';
import 'package:islami_app/modules/splash/layout/quraan/quran_view.dart';
import 'package:islami_app/modules/splash/layout/radio/radio_view.dart';
import 'package:islami_app/modules/splash/layout/tasbeh/tasbeh_view.dart';
import 'package:islami_app/modules/splash/layout/time/time_view.dart';
import '../../../core/gen/assets.gen.dart';

class HomeLayout extends StatefulWidget {
  static const String routeName = "/layout";

  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _selectedIndex = 0;
  List<Widget> screens = [
    QuranView(),
    HadithView(),
    TasbihView(),
    RadioView(),
    TimeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.quranIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.quranIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.hadithIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.hadithIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.sebhaIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.sebhaIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Tasbih",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.radioIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.radioIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.timeIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.timeIcn.svg(
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
