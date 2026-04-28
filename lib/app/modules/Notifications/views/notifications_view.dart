import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/date_time_helper.dart';
import '../../../common/text_styles.dart';
import '../../../data/apis/api_models/notification_model_reponse.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: CommonWidgets.appBar(
        title: StringConstants.notifications.tr,
        surfaceTintColor: backgroundColor,
        backgroundColor: backgroundColor,
        wantBackButton: true,
        actions: [
          // ── Delete-All button (visible only when list is non-empty)
          Obx(() {
            if (controller.notifications.isEmpty ||
                controller.isLoading.value) {
              return const SizedBox.shrink();
            }
            return IconButton(
              onPressed: controller.deleteAllNotifications,
              tooltip: StringConstants.deleteAllNotifications.tr,
              icon: const Icon(Icons.delete_sweep_outlined, color: Colors.red),
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) return _buildLoadingShimmer();
        if (!controller.notificationsEnabled.value)
          return _buildDisabledState();
        if (controller.notifications.isEmpty) return _buildEmptyState();
        return _buildList();
      }),
    );
  }

  // ── List ──────────────────────────────────────────────────
  Widget _buildList() {
    return RefreshIndicator(
      onRefresh: controller.fetchNotifications,
      color: primaryColor,
      child: ListView.separated(
        padding: EdgeInsets.all(16.px),
        itemCount: controller.notifications.length,
        separatorBuilder: (_, __) => SizedBox(height: 12.px),
        itemBuilder: (_, index) {
          final item = controller.notifications[index];
          return _buildNotificationCard(item);
        },
      ),
    );
  }

  // ── Notification Card with swipe actions ─────────────────
  Widget _buildNotificationCard(NotificationItem item) {
    final bool isUnread = !(item.isRead ?? true);

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: _buildSwipeBackground(),
      confirmDismiss: (_) async {
        if (item.id != null) {
          await controller.deleteNotification(item.id!);
        }
        // Always return false — controller handles removal optimistically
        return false;
      },
      child: GestureDetector(
        onTap: () {
          if (isUnread && item.id != null) {
            controller.markAsRead(item.id!);
          }
        },
        child: Obx(() {
          final isActioning =
              item.id != null && controller.loadingIds.contains(item.id);

          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(16.px),
            decoration: BoxDecoration(
              color: isUnread ? primaryColor.withOpacity(0.03) : Colors.white,
              borderRadius: BorderRadius.circular(16.px),
              border: isUnread
                  ? Border.all(color: primaryColor.withOpacity(0.15))
                  : null,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon / loader
                Container(
                  padding: EdgeInsets.all(10.px),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: isActioning
                      ? SizedBox(
                          width: 20.px,
                          height: 20.px,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: primaryColor,
                          ),
                        )
                      : Icon(
                          Icons.notifications_active_outlined,
                          color: primaryColor,
                          size: 20.px,
                        ),
                ),
                SizedBox(width: 14.px),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title ?? 'Update',
                              style: MyTextStyle.titleStyle16bb.copyWith(
                                color: primaryColor2,
                              ),
                            ),
                          ),
                          if (isUnread)
                            Container(
                              width: 8.px,
                              height: 8.px,
                              decoration: const BoxDecoration(
                                color: primaryColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 4.px),
                      Text(
                        item.message ?? '',
                        style: MyTextStyle.titleStyle14b.copyWith(
                          color: textColorLite,
                        ),
                      ),
                      SizedBox(height: 8.px),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                      DateTimeHelper.formatRelative(item.createdAt),
                            style: MyTextStyle.titleStyle12b.copyWith(
                              color: Colors.grey.shade400,
                            ),
                          ),
                          // Mark-as-read button (only for unread)
                          if (isUnread && item.id != null)
                            GestureDetector(
                              onTap: () => controller.markAsRead(item.id!),
                              child: Text(
                                StringConstants.markAsRead.tr,
                                style: MyTextStyle.titleStyle12b.copyWith(
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Delete button
                if (item.id != null)
                  GestureDetector(
                    onTap: () => controller.deleteNotification(item.id!),
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.px),
                      child: Icon(
                        Icons.delete_outline_rounded,
                        color: Colors.red.shade300,
                        size: 20.px,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSwipeBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: 20.px),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16.px),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.delete_outline_rounded,
            color: Colors.red.shade400,
            size: 28.px,
          ),
          SizedBox(height: 4.px),
          Text(
            StringConstants.delete.tr,
            style: TextStyle(
              color: Colors.red.shade400,
              fontSize: 11.px,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ── Empty State ───────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(30.px),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              size: 60.px,
              color: Colors.grey.shade300,
            ),
          ),
          SizedBox(height: 24.px),
          Text(
            StringConstants.noNotificationsYet.tr,
            style: MyTextStyle.titleStyle18bb.copyWith(color: primaryColor2),
          ),
          SizedBox(height: 8.px),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.px),
            child: Text(
              StringConstants.noNotificationsSubtitle.tr,
              textAlign: TextAlign.center,
              style: MyTextStyle.titleStyle14b.copyWith(color: textColorLite),
            ),
          ),
        ],
      ),
    );
  }

  // ── Disabled State ────────────────────────────────────────
  Widget _buildDisabledState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(30.px),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(30.px),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_off_outlined,
                size: 60.px,
                color: Colors.red.shade300,
              ),
            ),
            SizedBox(height: 24.px),
            Text(
              StringConstants.notificationsDisabled.tr,
              style: MyTextStyle.titleStyle18bb.copyWith(color: primaryColor2),
            ),
            SizedBox(height: 12.px),
            Text(
              controller.message.value.isNotEmpty
                  ? controller.message.value
                  : StringConstants.notificationsDisabledSub.tr,
              textAlign: TextAlign.center,
              style: MyTextStyle.titleStyle14b.copyWith(color: textColorLite),
            ),
            SizedBox(height: 30.px),
            CommonWidgets.commonElevatedButton(
              onPressed: () => Get.back(),
              width: 160.px,
              height: 50.px,
              child: Text(
                StringConstants.goBack.tr,
                style: MyTextStyle.titleStyle16bw,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Shimmer ───────────────────────────────────────────────
  Widget _buildLoadingShimmer() {
    return ListView.builder(
      padding: EdgeInsets.all(16.px),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: EdgeInsets.only(bottom: 12.px),
          height: 100.px,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.px),
          ),
        ),
      ),
    );
  }
}
