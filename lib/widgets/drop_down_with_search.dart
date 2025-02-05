import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/id_name_model.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

Widget searchDropDown({
  required RxList<IdNamePair> dropDownList,
  required ValueChanged<IdNamePair?> onChanged,
  required RxString selectedValue,
  String? hintText,
}) {
  return Obx(() {
    return DropdownSearch<IdNamePair>(
      items: dropDownList,
      selectedItem: dropDownList.firstWhereOrNull((item) => item.name == selectedValue.value),
      onChanged: (IdNamePair? selectedItem) {
        selectedValue.value = selectedItem?.name ?? '';
        onChanged(selectedItem);
      },
      dropdownBuilder: (context, selectedItem) {
        return selectedItem == null
            ? AppText(
                text: hintText ?? '',
                fontSize: 14.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.blackTabHeading,
              )
            : AppText(
                text: selectedItem.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontSize: 14.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.blackTabHeading,
              );
      },
      filterFn: (item, filter) {
        return item.name.toLowerCase().contains(filter.toLowerCase());
      },
      dropdownButtonProps: DropdownButtonProps(
        icon: Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Icon(
            Icons.keyboard_arrow_down_sharp,
            color: AppColors.grey.withOpacity(0.6),
          ),
        ),
      ),
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 0.4),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 0.4),
          ),
        ),
      ),
      popupProps: PopupProps.menu(
        searchFieldProps: TextFieldProps(
          cursorColor: AppColors.black,
          decoration: InputDecoration(
            hintText: AppString().search,
            hintStyle: TextStyle(
              color: AppColors.hintTextColor,
              fontSize: 13.dp,
            ),
            disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 1),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 1),
            ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 1),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldBorderColor, width: 1),
            ),
          ),
        ),
        showSearchBox: true,
        fit: FlexFit.loose,
        constraints: const BoxConstraints(maxHeight: 300),
        itemBuilder: (context, item, isSelected) {
          return ListTile(
            selected: isSelected,
            title: AppText(
              text: item.name,
              fontSize: 13.dp,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
          );
        },
      ),
    );
  });
}
