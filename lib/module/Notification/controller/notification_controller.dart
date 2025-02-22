import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/notification_model.dart' as data;
import '../../../utils/strings_utils.dart';
import '../service/notification_service.dart';

class NotificationController extends GetxController {
  RxString notificationHeader = 'all'.obs;
  RxBool isNotificationLoading = false.obs;
  RxBool isNotificationOnceLoading = false.obs;
  Rx<data.NotificationModel> notificationModel = data.NotificationModel().obs;
  RxInt notificationCurrentPage = 1.obs;
  RxBool notificationHasMoreData = true.obs;
  RxInt totalNotification = 0.obs;
  Future<void> getNotificationController({
    required int page,
  }) async {
    try {
      isNotificationLoading.value = true;

      if (page == 1) {
        // Reset the comment list and pagination state
        notificationModel.value = data.NotificationModel(
          data: data.Data(data: <data.NotificationList>[]),
        );
        isNotificationOnceLoading.value = true;
        notificationHasMoreData.value = true;
      }

      // Check internet connection
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isNotificationLoading.value = false;
        return;
      }

      // Handle no more data case
      if (!notificationHasMoreData.value) {
        // AppSnackBar.showSnackBar(
        //   title: 'No more comments available',
        //   message: 'You have reached the last page.',
        // );
        isNotificationLoading.value = false;
        return;
      }

      // Fetch comments from API
      final response =
      await NotificationService.getNotificationService(notificationHeader.value, page: page);

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));

        if (json['status'] == 'success') {
          var newComments = data.NotificationModel.fromJson(json).data;
          isNotificationOnceLoading.value = false;
          updateUnreadNotificationCount(notificationModel.value);
          totalNotification.value = newComments?.total ?? 0;
          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            notificationModel.update((model) {
              model?.data?.data?.addAll(newComments.data!);
            });

            // Update pagination state
            if (newComments.nextPageUrl == null ||
                newComments.currentPage == newComments.lastPage) {
              notificationHasMoreData.value = false;
              if (((newComments.total ?? 0) < 10)) {
              } else {
                // AppSnackBar.showSnackBar(
                //   title: 'No more comments available',
                //   message: 'You have reached the last page.',
                // );
              }
            } else {
              notificationCurrentPage.value = newComments.currentPage! + 1;
            }
          } else {
            notificationHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No comments found',
            //   message: 'There are no comments for this post.',
            // );
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      }
      else if (response.statusCode == 429) {
        log('${response.statusCode}');
      }
      else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e,st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
    } finally {
      isNotificationLoading.value = false;
    }
  }

  void updateUnreadNotificationCount(data.NotificationModel? newComments) {
    if (newComments?.data?.data != null) {
      // Count notifications where is_read == 0
      int unreadCount = newComments!.data!.data!.where((notification) => notification.isRead == 0).length;

      totalNotification.value = unreadCount;
      log("🔔 Unread Notifications: $unreadCount");
    } else {
      totalNotification.value = 0;
      log("⚠️ No notifications found.");
    }
  }


  Future<void> updateNotificationController({
    required int id,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await NotificationService.readNotification(id: id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("deletePostController json:--> $json");
          if (json['status'] == 'success') {
            // AppSnackBar.showSnackBar(
            //   // isFromHomeOrSharePost: true,
            //   title: AppString().success,
            //   message: json["message"],
            // );
            getNotificationController(page: 1);
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("deletePostController e:- $e st:- $st");
    } finally {}
  }
}
