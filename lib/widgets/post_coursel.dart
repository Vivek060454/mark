import 'package:flutter/material.dart';
import 'package:mark_app/widgets/coursel.dart';
import '../utils/app_colors.dart';
import 'icon_widget.dart';

class ProductDetailCoursel<T> extends StatefulWidget {
  final List<T> items;
  final Widget Function(BuildContext, T, int) itemBuilder;
  final double containerHeight;
  final double containerWidth;
  final Color borderColor;
  final double borderRadius;


  // Constructor with required and optional parameters
  const ProductDetailCoursel({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.containerHeight,
    required this.containerWidth,

    this.borderColor = Colors.grey,
    this.borderRadius = 16.0,

  });

  @override
  State<ProductDetailCoursel<T>> createState() =>
      _ProductDetailCourselState<T>();
}

class _ProductDetailCourselState<T> extends State<ProductDetailCoursel<T>> {
  int currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return CustomCoursel<T>(
      items: widget.items,
      itemBuilder: widget.itemBuilder,
      autoPlay: false,
      // autoPlay: widget.items.length==1?false:true,
    );
  }
}
