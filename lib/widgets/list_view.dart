import 'package:flutter/material.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';

/// A generic, reusable `StatelessWidget` that creates a list view for any type of data.
class CustomListView<T> extends StatelessWidget {
  /// A list of data items of type `T` that will be displayed in the list view.
  final List<T> listOfData;

  /// Padding around the list view.
  final EdgeInsetsGeometry? padding;

  /// A function that builds the widget for each item in the list.
  /// It takes the `BuildContext`, an item of type `T`, and the index as parameters.
  final Widget Function(BuildContext, T, int index) itemBuilder;

  /// The scroll direction of the list (vertical or horizontal).
  final Axis scrollDirection;

  /// A controller for the scroll view.
  final ScrollController? controller;

  final bool scrollController;

  /// Whether the list is reversed.
  final bool reverse;

  /// Whether to show a loading indicator when fetching more data.
  final bool fetchMore;

  /// Total item count, including data and optional loader.
  final int? itemCount;

  /// Loader widget displayed when `fetchMore` is true.
  final Widget? loader;

  const CustomListView({
    super.key,
    required this.listOfData,
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.controller,
    this.reverse = false,
    this.padding,
    this.scrollController= false,
    this.fetchMore = false,
    this.itemCount,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    final totalItemCount = itemCount ?? listOfData.length + (fetchMore ? 1 : 0);

    return ListView.builder(
      controller: controller,
      scrollDirection: scrollDirection,
      reverse: reverse,
      shrinkWrap: true,
      physics: scrollController?NeverScrollableScrollPhysics(): ScrollPhysics(),
      itemCount: totalItemCount,
      itemBuilder: (context, index) {
        if (fetchMore && index == listOfData.length) {
          // Display the loader if it's the last item and `fetchMore` is true
          return loader ?? CircularLoader();
        }
        if (index < listOfData.length) {
          return itemBuilder(context, listOfData[index], index);
        }
        return const SizedBox.shrink();
      },
      padding: padding ?? const EdgeInsets.all(10.0),
    );
  }
}





/// A generic, reusable `StatelessWidget` that creates a list view for any type of data.
/// The list will display data in pairs (two items per row).
class CustomListViewV2<T> extends StatelessWidget {
  /// A list of data items of type `T` that will be displayed in the list view.
  final List<T> listOfData;

  /// Padding around the list view.
  final EdgeInsetsGeometry? padding;

  /// A function that builds the widget for each item in the list.
  /// It takes the `BuildContext`, an item of type `T`, and the index as parameters.
  final Widget Function(BuildContext, T, int index) itemBuilder;

  /// The scroll direction of the list (vertical or horizontal).
  final Axis scrollDirection;

  /// A controller for the scroll view.
  final ScrollController? controller;

  final bool scrollController;

  /// Whether the list is reversed.
  final bool reverse;

  /// Whether to show a loading indicator when fetching more data.
  final bool fetchMore;

  /// Total item count, including data and optional loader.
  final int? itemCount;

  /// Loader widget displayed when `fetchMore` is true.
  final Widget? loader;

  const CustomListViewV2({
    super.key,
    required this.listOfData,
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.controller,
    this.reverse = false,
    this.padding,
    this.scrollController = false,
    this.fetchMore = false,
    this.itemCount,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    final totalItemCount = itemCount ?? listOfData.length + (fetchMore ? 1 : 0);

    return ListView.builder(
      controller: controller,
      scrollDirection: scrollDirection,
      reverse: reverse,
      shrinkWrap: true,
      physics: scrollController ? NeverScrollableScrollPhysics() : ScrollPhysics(),
      itemCount: totalItemCount,
      itemBuilder: (context, rowIndex) {
        // Each row will hold 2 items
        int firstItemIndex = rowIndex * 2;
        int secondItemIndex = firstItemIndex + 1;

        bool isEvenRow = rowIndex % 2 == 0;

        if (fetchMore && rowIndex == listOfData.length) {
          return loader ?? CircularLoader(); // Show the loader if `fetchMore` is true and we're at the last item
        }

        // Handle the case where there is an odd number of items
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Display first item in the row using the dynamic itemBuilder
            if (firstItemIndex < listOfData.length)
              itemBuilder(context, listOfData[firstItemIndex], firstItemIndex),

            // Display second item in the row, if it exists, using the dynamic itemBuilder
            if (secondItemIndex < listOfData.length)
              itemBuilder(context, listOfData[secondItemIndex], secondItemIndex),
          ],
        );
      },
      padding: padding ?? const EdgeInsets.all(10.0),
    );
  }
}

class CustomListViewV3<T> extends StatelessWidget {
  final List<dynamic> listOfData; // Allow dynamic list types
  final EdgeInsetsGeometry? padding;
  final Widget Function(BuildContext, dynamic, int index) itemBuilder;
  final Axis scrollDirection;
  final ScrollController? controller;
  final bool scrollController;
  final bool reverse;
  final bool fetchMore;
  final int? itemCount;
  final Widget? loader;

  const CustomListViewV3({super.key, required this.listOfData,
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.controller,
    this.reverse = false,
    this.padding,
    this.scrollController = false,
    this.fetchMore = false,
    this.itemCount,
    this.loader,});


  @override
  Widget build(BuildContext context) {
    final totalItemCount = itemCount ?? listOfData.length + (fetchMore ? 1 : 0);

    return ListView.builder(
      controller: controller,
      scrollDirection: scrollDirection,
      reverse: reverse,
      shrinkWrap: true,
      physics: scrollController ? NeverScrollableScrollPhysics() : ScrollPhysics(),
      itemCount: totalItemCount,
      itemBuilder: (context, index) {
        if (fetchMore && index == listOfData.length) {
          return loader ?? CircularLoader();
        }
        if (index < listOfData.length) {
          return itemBuilder(context, listOfData[index], index);
        }
        return const SizedBox.shrink();
      },
      padding: padding ?? const EdgeInsets.all(10.0),
    );
  }
}
