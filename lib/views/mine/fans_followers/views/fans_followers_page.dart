import 'package:bzhan_app/assets/assets.dart';
import 'package:bzhan_app/components/app_bar/app_bar_view.dart';
import 'package:bzhan_app/components/app_bg_view.dart';
import 'package:bzhan_app/components/base_refresh/base_refresh_widget.dart';
import 'package:bzhan_app/components/easy_button.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/components/no_more/no_data_scroll_view.dart';
import 'package:bzhan_app/components/text_view.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/model/mine/fans_follower_model.dart';
import 'package:bzhan_app/model/mine/official_community_model.dart';
import 'package:bzhan_app/routes/routes.dart';
import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../controllers/fans_followers_page_controller.dart';

class FansFollowersPage extends StatefulWidget {
  const FansFollowersPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _FansFollowersPageState createState() => _FansFollowersPageState();
}

class _FansFollowersPageState extends State<FansFollowersPage> {
  final controller = Get.find<FansFollowersPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_FAFAFA,
      appBar: AppBarView(
        title: Obx(() => TextView(
              text: controller.title.value,
              color: Colors.black,
            )),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: true,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () {
            bool isHaveData = false;
            if (controller.title.value == "官方粉丝群") {
              isHaveData = controller.ocLists.isNotEmpty;
            } else {
              isHaveData = controller.list.isNotEmpty;
            }
            return isHaveData
                ? ListView.builder(
                    itemCount: controller.title.value == "官方粉丝群"
                        ? controller.ocLists.value.length
                        : controller.list.value.length,
                    itemBuilder: (context, index) {
                      return controller.title.value == "官方粉丝群"
                          ? _itemOCView(controller.ocLists.value[index])
                          : _itemFansFollowerView(
                              controller.list.value[index], index);
                    },
                  )
                : const NoDataScrollView();
          },
        ),
      ),
    );
  }

  Widget _itemFansFollowerView(FansFollowerModel model, int index) {
    return Container(
      height: 54.w,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: model.logo ?? "",
            width: 54.w,
            height: 54.w,
            fit: BoxFit.cover,
            defaultPlace: AppImagePath.icon_avatar,
            borderRadius: BorderRadius.circular(27.w),
          ).onTap(() {
            Get.toUserHome(userId: model.userId ?? 0);
          }),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: TextView(
                text: "${model.nickName}",
                fontSize: 14.sp,
                color: COLOR.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _followButton(model, index),
        ],
      ),
    );
  }

  Widget _itemOCView(OfficialCommunityModel model) {
    return Container(
      height: 78.w,
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.w), color: COLOR.white),
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            src: model.groupType == 2
                ? AppImagePath.mine_potato
                : AppImagePath.mine_telegram,
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: TextView(
                text: "${model.name}",
                fontSize: 15.w,
                color: COLOR.themeSelectedColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              SmartDialog.showLoading(msg: '操作中...');
              jumpExternalAddress(model.link ?? "", null);
              SmartDialog.dismiss();
            },
            child: Container(
              width: 70.w,
              height: 32.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: COLOR.themeSelectedColor,
                borderRadius: BorderRadius.circular(16.w),
              ),
              child: TextView(
                text: "加群",
                fontSize: 13.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _followButton(FansFollowerModel model, int index) {
    return ImageView(
      src: AppImagePath.mine_focus_y_btn,
      width: 64.w,
      height: 32.w,
    ).onOpaqueTap(() {
      controller.follwersCancel(toUserId: model.userId ?? 0);
    });
  }
}
