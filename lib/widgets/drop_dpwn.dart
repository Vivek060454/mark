import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import '../utils/app_colors.dart';
import 'app_text.dart';

class CustomDropdownWidgetV2<T> extends StatefulWidget {
  final List<T> dropdownItems;
  final String Function(T) itemLabel;
  final void Function(T?)? onChanged;
  final T? selectedItem;
  final String? hintText;
  final BoxBorder? border;
  final BorderRadius? borderRadius;
  final double? containerWidth;
  final Widget? hint;
  final TextStyle? style;
  final String? Function(T?)? validator;
  final bool enabled;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final Color? hintTextColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? enableColor;

  const CustomDropdownWidgetV2({
    super.key,
    required this.dropdownItems,
    required this.itemLabel,
    this.onChanged,
    this.selectedItem,
    this.hintText,
    this.border,
    this.borderRadius,
    this.containerWidth,
    this.hint,
    this.style,
    this.validator,
    this.enabled = true,
    this.contentPadding,
    this.fillColor,
    this.hintTextColor,
    this.fontSize,
    this.fontWeight,
    this.enableColor,
  });

  @override
  State<CustomDropdownWidgetV2<T>> createState() =>
      _CustomDropdownWidgetV2State<T>();
}

class _CustomDropdownWidgetV2State<T> extends State<CustomDropdownWidgetV2<T>> {
  T? selectedItem;

  @override
  void initState() {
    super.initState();
    selectedItem = widget.selectedItem;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<T>(

      items: widget.dropdownItems,
      selectedItem: selectedItem,
      itemAsString: widget.itemLabel,
      enabled: widget.enabled,
      onChanged: (T? newValue) {
        setState(() {
          selectedItem = newValue;
        });
        if (widget.onChanged != null) {
          widget.onChanged!(newValue);
        }
      },
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          hintText: widget.hintText ?? 'Select an item',
          hintStyle: TextStyle(
            fontWeight: FontWeight.w400,fontSize: 14.dp,color: AppColors.grey1TextColor,fontFamily: "OpenSans"
          ),
          labelStyle:  TextStyle(
              fontWeight: FontWeight.w400,fontSize: 14.dp,color: AppColors.grey1TextColor,fontFamily: "OpenSans"
          ),
          filled: true,
          fillColor: widget.fillColor ?? Colors.transparent,
          contentPadding: widget.contentPadding,

          border: InputBorder.none
        ),
      ),
      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: TextFieldProps(

          decoration: InputDecoration(
            hintText: "Search...",
            hintStyle: TextStyle(
                fontWeight: FontWeight.w400,fontSize: 14.dp,color: AppColors.grey1TextColor,fontFamily: "OpenSans"
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            isDense: true, // Makes the search box more compact
            contentPadding: EdgeInsets.symmetric(vertical: 11, horizontal: 11), // Adjusts the padding for height reduction


          ),

        ),
      ),

      dropdownButtonProps: DropdownButtonProps(
        icon: IconWidget(image: IconsAsset.search,imageColor: AppColors.grey1TextColor,)
      ),
    );
  }
}
