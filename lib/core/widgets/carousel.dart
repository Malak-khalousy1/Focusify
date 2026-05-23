import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';

import '../style/repo.dart';
import 'media/image.dart';

class MainCarouselSlider extends StatelessWidget {
  final double aspectRatio;
  final double viewportFraction;
  final List<String> images;
  final void Function(int index)? onTap;

  MainCarouselSlider({
    super.key,
    this.aspectRatio = 16 / 9,
    this.viewportFraction = 0.8,
    required this.images,
    this.onTap,
  });

  final ValueNotifier<int> currentAd = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            onPageChanged: (index, _) => currentAd.value = index,
            autoPlay: true,
            enlargeCenterPage: true,
            height:
                MediaQuery.widthOf(context) * (viewportFraction / aspectRatio),
            enlargeStrategy: CenterPageEnlargeStrategy.height,
            viewportFraction: viewportFraction,
          ),
          items: List.generate(
            images.length,
            (index) => InkWell(
              onTap: onTap == null ? null : () => onTap!(index),
              borderRadius: BorderRadius.circular(15),
              child: AspectRatio(
                aspectRatio: aspectRatio,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: AppImage(path: images[index], fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        ),
        const Gap(12),
        SizedBox(
          height: 12,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              images.length,
              (index) => ValueListenableBuilder(
                valueListenable: currentAd,
                builder: (context, value, _) {
                  return AnimatedContainer(
                    duration: 300.milliseconds,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 10,
                    width: value == index ? 30 : 10,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: value == index
                          ? Theme.of(context).primaryColor
                          : StyleRepo.grey,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
