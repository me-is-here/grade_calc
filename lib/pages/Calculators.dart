import 'package:flutter/material.dart';
import 'package:grade_calc/components/utility/Drawer.dart';
import 'package:grade_calc/tabs/WhatIf.dart';
import 'package:grade_calc/tabs/howToGetX.dart';
import 'package:grade_calc/tabs/WhatGotX.dart';

class Calculators extends StatefulWidget {
  const Calculators({super.key});

  @override
  State<Calculators> createState() => _CalculatorsState();
}

class _CalculatorsState extends State<Calculators> {
  int currentIndex = 0;
  
  final _navBarItems = <BottomNavigationBarItem>[
    BottomNavigationBarItem(
      icon: Icon(Icons.bar_chart),
      label: "What if"
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.calculate),
      label: "How to get X CGPA"
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.cabin),
      label: "What CGPA will i get"
    ),
  ];
  final pages = [
    WhatIf(),
    Howtogetx(),
    Whatgotx(),
  ];
  final PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(currentPage: AppPage.calculators),
      appBar: AppBar(
        title: Text("Calculators",),
      ),
      body: PageView(
        controller: pageController,
        children: pages,
        onPageChanged: (index) => setState(() {currentIndex = index;}),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        items: _navBarItems,
        onTap: (idx) {
          setState(() {currentIndex = idx;});
          pageController.animateToPage(idx, duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
        }
      ),
    );
  }
}