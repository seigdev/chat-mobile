import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CustomCaraouselComponent extends HookConsumerWidget {
  final List<String> items;
  const CustomCaraouselComponent({super.key, required this.items});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FlutterCarousel(
      options: FlutterCarouselOptions(
        height: 400.0,
        viewportFraction: 1,
        showIndicator: true,
        slideIndicator: CircularSlideIndicator(
          slideIndicatorOptions: const SlideIndicatorOptions(
            indicatorRadius: 4,
            itemSpacing: 10,
          ),
        ),
      ),
      items: items.map((item) {
        return Builder(
          builder: (BuildContext context) {
            return SizedBox(
              width: 400.0,
              child: Image.network(item),
            );
          },
        );
      }).toList(),
    );
  }
}
