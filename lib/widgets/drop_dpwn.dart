
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Container(
          // height: MediaQuery.of(context).size.height * 0.07,
          // width: widget.containerWidth ?? MediaQuery.of(context).size.width,
          // padding: widget.contentPadding ?? const EdgeInsets.symmetric(horizontal: 12.0),
          // decoration: BoxDecoration(
          //   border: widget.border ?? Border.all(
          //     color: widget.enabled
          //         ? Theme.of(context).dividerTheme.color ?? Theme.of(context).colorScheme.outline
          //         : AppColors.greyColor,
          //   ),
          //   borderRadius: widget.borderRadius ?? BorderRadius.circular(6.0),
          //   color: widget.fillColor ?? Colors.transparent,
          // ),
          // child:
          DropdownButtonFormField<T>(
            focusColor: Colors.transparent,
            // borderRadius: B,
            // isDense: true,

            validator: widget.validator,
            isExpanded: true,
            // icon: SvgPicture.asset(
            //   IconAssets.singleDownArrow,
            //   colorFilter: const ColorFilter.mode(
            //       AppColors.greyColor, BlendMode.srcIn),
            //   // height: 16,
            // ),
            dropdownColor: AppColors.white,
            items: widget.dropdownItems.map((T item) {
              return DropdownMenuItem<T>(
                value: item,
                child: AppText(
                  text: widget.itemLabel(item),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                ),
              );
            }).toList(),
            onChanged: widget.enabled
                ? (T? newValue) {
              setState(() {
                selectedItem = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            }
                : null,
            value: selectedItem,
            hint: widget.hint ??
                AppText(
                  text: widget.hintText ?? 'Select an item',

                ),
            // ),

            decoration: InputDecoration(
              errorMaxLines: 2,
              isDense: true,
              counterText: "",

              filled: true,
              fillColor: widget.fillColor ?? Colors.transparent,

              disabledBorder: OutlineInputBorder(
                borderRadius:widget.borderRadius ?? BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: widget.enableColor ??
                      Theme.of(context).dividerTheme.color ??
                      AppColors.textFieldBorderColor,
                  width: 1,
                ),
              ),
              contentPadding: widget.contentPadding,
              enabledBorder: OutlineInputBorder(
                borderRadius:widget.borderRadius ?? BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: widget.enableColor ??
                      Theme.of(context).dividerTheme.color ??
                      AppColors.textFieldBorderColor,
                  width: 1,
                ),
              ),
              // border: InputBorder.none,
              border: OutlineInputBorder(
                borderRadius:widget.borderRadius ?? BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: widget.enableColor ??
                      Theme.of(context).dividerTheme.color ??
                      AppColors.textFieldBorderColor,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:widget.borderRadius ?? BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: widget.enableColor ??
                      Theme.of(context).dividerTheme.color ??
                      AppColors.textFieldBorderColor,
                  width: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
