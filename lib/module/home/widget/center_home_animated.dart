import 'package:flutter/material.dart';
import 'dart:async';


class AnimationHomePage extends StatefulWidget {
  const AnimationHomePage({super.key});

  @override
  _AnimationHomePageState createState() => _AnimationHomePageState();
}

class _AnimationHomePageState extends State<AnimationHomePage> {
  final List<String> verticalItems = ["Item 1", "Item 2", "Item 3"];
  final List<String> horizontalItems = ["A", "B"];
  int currentIndex = 0;
  late PageController _pageController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    startVerticalScroll();
  }

  void startVerticalScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        currentIndex = (currentIndex + 1) % verticalItems.length;
      });
      _pageController.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      height: MediaQuery.of(context).size.height * 0.4,
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.2,

        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: verticalItems.length,
                    itemBuilder: (context, index) {
                      return Center(
                        child: Container(
                          width: 200,
                          height: MediaQuery.of(context).size.height * 0.1,

                          color: Colors.blueAccent,
                          alignment: Alignment.center,
                          child: Text(
                            verticalItems[index],
                            style: const TextStyle(color: Colors.white, fontSize: 24),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Horizontal Scroll List
                SizedBox(
                  height: 100,
                  child: PageView.builder(
                    itemCount: horizontalItems.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 200,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.center,
                        color: Colors.green,
                        child: Text(
                          horizontalItems[index],
                          style: const TextStyle(color: Colors.white, fontSize: 24),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 60,
                color: Colors.red,
                alignment: Alignment.center,
                child: const Text(
                  'Fixed Container',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}