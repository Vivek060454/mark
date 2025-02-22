import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

void showExitTeamBottomSheet(BuildContext context, VoidCallback onConfirm) {
  showModalBottomSheet(
    backgroundColor: AppColors.white,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                    onTap: () => Navigator.pop(context), child: Image.asset('assets/icons/cancel.png'))),
            const SizedBox(height: 20),
            AppText(
              text: AppString().areYouSureYouWantToExitTeam,
              fontSize: 18.dp,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the bottom sheet
                    onConfirm();
                  },
                  child: AppText(
                    text:'      ${AppString().confirm}',
                    fontSize: 16.dp,
                    color: AppColors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.056,
                  width: MediaQuery.sizeOf(context).width / 2.7,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: AppText(
                      text: AppString().cancel,
                      fontSize: 16.dp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
