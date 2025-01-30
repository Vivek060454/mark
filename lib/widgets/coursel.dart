import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import '../utils/app_colors.dart';
import 'network_cache_image_widget.dart';

/// A customizable and reusable carousel widget.
class CustomCoursel<T> extends StatefulWidget {
  final List<T> items;
  final double aspectRatio;
  final bool autoPlay;

  /// if hideIndicator ==1 then indeicatoe will hide
  final int? hideIndicator;
  final Duration autoPlayInterval;
  final Duration autoPlayAnimationDuration;
  final Curve autoPlayCurve;
  final Widget Function(BuildContext context, T item, int index)? itemBuilder;

  /// Constructs a [CustomCoursel] widget.
  ///
  /// [items] are the elements to display in the carousel.
  /// [aspectRatio] defines the aspect ratio of each item.
  /// [autoPlay] controls whether the carousel auto-plays.
  /// [autoPlayInterval] specifies the duration between auto-plays.
  /// [autoPlayAnimationDuration] is the duration of the animation between items.
  /// [autoPlayCurve] is the curve used for the auto-play animation.
  /// [itemBuilder] is an optional builder function for custom item rendering.
  const CustomCoursel({
    super.key,
    required this.items,
    this.aspectRatio = 16 / 9,
    this.autoPlay = true,
    this.autoPlayInterval = const Duration(seconds: 5),
    this.autoPlayAnimationDuration = const Duration(milliseconds: 1000),
    this.autoPlayCurve = Curves.easeInOut,
    this.itemBuilder,
    this.hideIndicator,
  });

  @override
  _CustomCourselState<T> createState() => _CustomCourselState<T>();
}

class _CustomCourselState<T> extends State<CustomCoursel<T>> {
  int _currentSlider = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            aspectRatio: widget.aspectRatio,
            viewportFraction: 1.0,
            autoPlay: widget.autoPlay,
            scrollPhysics:
                widget.items.length == 1 ? const NeverScrollableScrollPhysics() : const AlwaysScrollableScrollPhysics(),
            autoPlayInterval: widget.autoPlayInterval,
            autoPlayAnimationDuration: widget.autoPlayAnimationDuration,
            autoPlayCurve: widget.autoPlayCurve,
            onPageChanged: (index, reason) {
              setState(() {
                _currentSlider = index;
              });
            },
          ),
          items: widget.items.map((item) {
            int index = widget.items.indexOf(item);
            return widget.itemBuilder != null
                ? widget.itemBuilder!(context, item, index)
                : Container(); // Fallback if no itemBuilder provided
          }).toList(),
        ),
        widget.hideIndicator == 1
            ? Container()
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.items.length, (index) {
                  return Container(
                    width: 7.0,
                    height: 7.0,
                    margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 4.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentSlider == index ? AppColors.red : AppColors.containerGreyColor,
                    ),
                  );
                }),
              ),
      ],
    );
  }
}

/// A card widget designed to be used within the [CustomCoursel].
class CustomCourselCard extends StatelessWidget {
  final String image;
  final Function onTab;
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;

  /// Constructs a [CustomCourselCard].
  ///
  /// [image] is the image URL to display.
  /// [onTab] is the callback function when the card is tapped.
  /// [height] and [width] define the card's dimensions.
  /// [borderRadius] specifies the card's border radius.
  /// [padding] applies padding around the card.
  const CustomCourselCard({
    super.key,
    required this.image,
    required this.onTab,
    this.height,
    this.width,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: MyRippleEffectWidget(
        onTap: () {
          onTab();
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onInverseSurface,
            borderRadius: borderRadius ?? BorderRadius.zero,
          ),
          height: height ?? size.height * 0.15,
          width: width ?? size.width,
          child: squareNetworkCacheImgWidget(
            imageUrl: image,
            height: 290.dp,
            width: MediaQuery.of(context).size.width,
          ),
        ),
      ),
    );
  }
}
