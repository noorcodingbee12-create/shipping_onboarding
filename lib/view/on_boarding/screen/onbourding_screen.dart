import 'package:flutter/material.dart';
import '../../../controller/onbourding_controller.dart';
import '../../../core/res/const_value_manager.dart';
import '../../../core/res/font_size_managers.dart';
import '../../../core/res/height_manager.dart';
import '../../../core/res/padding_managers.dart';

class OnbourdingScreen extends StatefulWidget {
  const OnbourdingScreen({super.key});

  @override
  State<OnbourdingScreen> createState() => _OnbourdingScreenState();
}

class _OnbourdingScreenState extends State<OnbourdingScreen> {
  late OnbourdingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnbourdingController(context: context);
    _controller.initStream();
  }

  @override
  void dispose() {
    _controller.disposeStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // تثبيت لون الخلفية الأول لكل الصفحات
      backgroundColor: const Color(0xff141924),
      body: Stack( // استخدمنا Stack عشان نحط زرار الـ Next فوق الـ PageView
        children: [
          PageView.builder(
            controller: _controller.pageController,
            itemCount: ConstValueManager.listHomePageModel.length,
            onPageChanged: (index) {
              _controller.index = index;
              _controller.sinkNextPage.add(index);
            },
            itemBuilder: (context, index) {
              final page = ConstValueManager.listHomePageModel[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: HorizontalPaddingManager.p20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(page.image, height: HeightManager.h300),
                    SizedBox(height: HeightManager.h40),
                    Text(
                      page.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: FontSizeManager.f28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: HeightManager.h20),
                    Text(
                      page.description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: FontSizeManager.f16,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // زرار الـ Next (كلمة قابلة للضغط في الجنب تحت)
          Positioned(
            bottom: 40,
            right: 20,
            child: TextButton(
              onPressed: () {
                _controller.nextPage(context);
              },
              child: const Text(
                "Next", // الكلمة اللي طلبتيها
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}