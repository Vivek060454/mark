import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final bool readOnly;
  final bool? showCursor;
  final FontWeight? fontWeight;
  final TextEditingController? controller;
  final int maxLine;
  final Function(String)? onChanged;
  final TextInputType keyboardType;
  final Color? textColor;
  final double? fontSize;
  final int? maxLength;
  final double? radius;
  final bool enabled;
  final bool isPassword;
  final FocusNode? focusNode;
  final String? hintText;
  final String? labelText;
  final Color? hintTextColor;
  final Color? labelTextColor;
  final double? hintFontSize;
  final double? labelFontSize;
  final FontWeight? hintTextWeight;
  final FontWeight? labelTextWeight;
  final TextAlign? textAlign;
  final TextAlignVertical? textAlignVertical;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? suffixImage;
  final Color? fillColor;
  final VoidCallback? onTap;
  final Color? enableColor;
  final Color? disabledColor;
  final Color? focusedColor;
  final Color? cursorColor;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefixWidget;
  final TextCapitalization? textCapitalization;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? textInputFormatter;
  final TextInputAction? textInputAction;
  final bool? copy;
  final double? textFieldHeight;
  final List<BoxShadow>? boxShadow;
  final ScrollController? scrollController;
  final BorderSide? borderSide;

  CustomTextField({
    super.key,
    this.textInputFormatter,
    this.boxShadow,
    this.borderSide,
    this.suffixImage,
    this.onFieldSubmitted,
    this.fontWeight,
    this.showCursor,
    this.onChanged,
    this.maxLine = 1,
    this.maxLength,
    this.radius,
    this.fontSize,
    this.fillColor,
    this.textColor,
    this.disabledColor,
    this.isPassword = false,
    this.enabled = true,
    this.keyboardType = TextInputType.text,
    this.focusNode,
    this.hintText,
    this.hintTextColor,
    this.hintFontSize,
    this.hintTextWeight,
    this.textAlign,
    this.textAlignVertical,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.enableColor,
    this.focusedColor,
    this.cursorColor,
    this.controller,
    this.contentPadding,
    this.prefixWidget,
    this.copy = false,
    this.readOnly = false,
    this.textCapitalization,
    this.textInputAction,
    this.validator,
    this.textFieldHeight,
    this.scrollController,
    this.labelText,
    this.labelFontSize,
    this.labelTextColor,
    this.labelTextWeight,
  });

  final ValueNotifier<bool> _isObscure = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isObscure,
      builder: (context, bool isObscure, _) {
        if (!isPassword) {
          isObscure = false;
        }
        return Stack(
          children: [
            TextFormField(
              scrollController: scrollController,
              onFieldSubmitted: onFieldSubmitted,
              showCursor: showCursor ?? true,
              textCapitalization: textCapitalization ?? TextCapitalization.none,
              readOnly: readOnly,
              style: TextStyle(
                color: textColor ?? AppColors.black,
                fontSize: fontSize ?? 14.dp,
                fontWeight: fontWeight ?? FontWeight.w400,
              ),
              onTap: onTap,
              obscureText: isObscure,
              inputFormatters: textInputFormatter,
              textInputAction: textInputAction,
              obscuringCharacter: '*',
              onChanged: onChanged,
              controller: controller,
              maxLines: maxLine,
              maxLength: maxLength,
              keyboardType: keyboardType,
              focusNode: focusNode,
              textAlignVertical: textAlignVertical,
              cursorColor: cursorColor ?? AppColors.primaryColor,
              textAlign: textAlign ?? TextAlign.start,
              enabled: enabled,
              validator: validator,
              decoration: InputDecoration(
                contentPadding: contentPadding ?? const EdgeInsets.symmetric(vertical: 18.0, horizontal: 25),
                errorMaxLines: 1,
                prefix: prefixWidget,
                isDense: true,
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon == null && isPassword
                    ? IconButton(
                        icon: Icon(
                          isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          _isObscure.value = !isObscure;
                        },
                      )
                    : suffixIcon == null
                        ? const SizedBox()
                        : Image.asset(
                            suffixImage.toString(),
                            scale: 4,
                          ),
                counterText: "",
                hintText: hintText,
                // helperText: helperText,
                floatingLabelBehavior: FloatingLabelBehavior.always,

                hintStyle: TextStyle(
                  color: hintTextColor ?? AppColors.hintTextColor,
                  fontSize: hintFontSize ?? 14.dp,
                  fontWeight: hintTextWeight ?? FontWeight.w400,
                ),

                filled: true,
                fillColor: fillColor ?? AppColors.white,
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
                  // borderSide: BorderSide.none,
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
                  // borderSide: BorderSide.none,
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                ),
                // border: InputBorder.none,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
                  // borderSide: BorderSide.none,
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
                  // borderSide: BorderSide.none,
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(radius ?? 20)),
                  borderSide: borderSide ?? BorderSide(color: enableColor ?? AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
