import 'package:flutter/material.dart';

/// A generic `StatelessWidget` that provides a grid view layout
/// for displaying items of any type `T`.
class CustomGridView<T> extends StatelessWidget {
  /// A list of data items of type `T` to be displayed in the grid view.
  final List<T>? listOfData;

  /// A function that builds the widget for each item in the grid view.
  /// It takes the `BuildContext` and an item of type `T` as parameters.
  final Widget Function(BuildContext, T, int index) itemBuilder;

  /// Number of items per row in the grid.
  final int? crossAxisCount;

  /// Horizontal spacing between grid items.
  final double? crossAxisSpacing;

  /// Vertical spacing between grid items.
  final double? mainAxisSpacing;

  /// The extent of each grid item along the main axis.
  final double? mainAxisExtent;

  /// Total item count, including data and optional loader.
  final int? itemCount;

  /// A controller for the scroll view.
  final ScrollController? controller;

  /// Whether to show a loading indicator when fetching more data.
  final bool fetchMore;

  /// Loader widget displayed when `fetchMore` is true.
  final Widget? loader;

  const CustomGridView({
    super.key,
     this.listOfData,
    required this.itemBuilder,
    this.crossAxisCount,
    this.controller,
    this.crossAxisSpacing,
    this.mainAxisSpacing,
    this.mainAxisExtent,
    this.itemCount,
    this.fetchMore = false,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    final totalItemCount = itemCount ?? listOfData!.length + (fetchMore ? 1 : 0);

    return GridView.builder(
      controller: controller,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount ?? 2,
        crossAxisSpacing: crossAxisSpacing ?? 2.0,
        mainAxisSpacing: mainAxisSpacing ?? 10.0,
        mainAxisExtent: mainAxisExtent ?? 280,
      ),
      itemCount: totalItemCount,
      itemBuilder: (context, index) {
        if (fetchMore && index == listOfData!.length) {
          // Display the loader if it's the last item and `fetchMore` is true
          return loader ?? const Center(child: CircularProgressIndicator());
        }
        if (index < listOfData!.length) {
          return itemBuilder(context, listOfData![index], index);
        }
        return const SizedBox.shrink();
      },
      padding: const EdgeInsets.all(10.0),
    );
  }
}
