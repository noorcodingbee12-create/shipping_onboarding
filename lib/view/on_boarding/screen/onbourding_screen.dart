import 'package:flutter/material.dart';
import 'package:review1/core/res/font_size_managers.dart';
import 'package:review1/core/res/utils.dart';
import 'package:review1/core/res/height_manager.dart';
import 'package:review1/core/res/color_managers.dart';
import 'package:review1/core/res/const_value_manager.dart';
import '../../../controller/onbourding_controller.dart';

class OnbourdingScreen extends StatefulWidget {
  const OnbourdingScreen({super.key});

  @override
  State<OnbourdingScreen> createState() => _OnbourdingScreenState();
}

class _OnbourdingScreenState extends State<OnbourdingScreen> {
  late OnbourdingPagesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnbourdingPagesController(context: context)..initStream();
  }

  @override
  void dispose() {
    _controller.disposeStream();
    super.dispose();
  }

  void _onPageChanged(int index) {
    _controller.index = index;
    _controller.sinkNextPage.add(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Align(
          alignment: Alignment.centerRight,
          child: Text(
            Utils.skip,
            style: TextStyle(
              color: ColorsManager.grey,
              fontSize: FontSizeManager.f16,
            ),
          ),
        ),
      ),
      body: StreamBuilder(
        stream: _controller.streamNextPage,
        initialData: _controller.index,
        builder: (context, snapshot) {
          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller.pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: ConstValueManager.listPageModel.length,
                  itemBuilder: (context, index) {
                    final model = ConstValueManager.listPageModel[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: HeightManager.h20),
                        Image.asset(model.image, height: HeightManager.h300),
                        SizedBox(height: HeightManager.h40),
                        Text(
                          model.title,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: FontSizeManager.f28,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: HeightManager.h20),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            model.description,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: FontSizeManager.f16),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  width: double.infinity,
                  height: HeightManager.h56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: ColorsManager.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      _controller.nextPage();
                    },
                    child:  Text(
                      Utils.continueText,
                      style: TextStyle(
                        fontSize: FontSizeManager.f18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height:HeightManager.h60 ),
            ],
          );
        },
      ),
    );
  }
}