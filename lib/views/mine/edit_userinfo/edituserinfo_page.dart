import 'package:bzhan_app/components/app_bar/app_bar_view.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../utils/color.dart';
import 'edit_user_head_page.dart';
import 'edit_userinfo_controller.dart';

///编辑资料
class EditUserInfoPage extends GetView<EditUserInfoController> {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('editpage'),
      child: Scaffold(
        backgroundColor: COLOR.color_FAFAFA,
        appBar: AppBarView(
          titleText: "设置",
        ),
        body: _buildContent(),
      ),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 1.0) {
          Get.find<UserService>().updateAPIUserInfo();
        }
      },
    );
  }

  _buildContent() {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 30.w),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditUserHeadPage(),
                      SizedBox(height: 20.w),
                      Flex(
                        direction: Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Flex(
                              direction: Axis.horizontal,
                              children: [
                                SizedBox(width: 15.w),
                                SizedBox(
                                  width: 50.w,
                                  child: Text(
                                    "昵称",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: COLOR.color_18191c,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 50.w,
                                    alignment: Alignment.centerLeft,
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: Color.fromRGBO(
                                                    211, 211, 211, 0.2)))),
                                    child: TextField(
                                      controller: controller.nickNameController,
                                      // expands: true,
                                      decoration: InputDecoration(
                                        hintText: '用户名最多8个字',
                                        border: InputBorder.none,
                                        hintStyle: TextStyle(
                                            color: COLOR.hexColor("#676c73"),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      style: TextStyle(
                                          color: COLOR.hexColor("#676c73"),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                      onSubmitted: (value) {
                                        // 处理搜索逻辑
                                        // _handleSearch();
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15.w,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        highlightColor: COLOR.color_FAFAFA,
                        splashColor: COLOR.color_FAFAFA,
                        onTap: () => controller.onClick("账号"),
                        child: Row(
                          // direction: Axis.horizontal,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Flex(
                                direction: Axis.horizontal,
                                children: [
                                  SizedBox(width: 15.w),
                                  SizedBox(
                                    width: 50.w,
                                    child: Text(
                                      "账号",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: COLOR.color_18191c,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 50.w,
                                      alignment: Alignment.centerLeft,
                                      decoration: const BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: Color.fromRGBO(
                                                      211, 211, 211, 0.2)))),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: SizedBox(
                                              // width: 60.w,
                                              child: Text(
                                                controller.userInfo.account
                                                        .isEmpty
                                                    ? "请绑定账号密码"
                                                    : controller
                                                        .userInfo.account,
                                                style: TextStyle(
                                                    fontSize: 14.sp,
                                                    color: COLOR
                                                        .hexColor("#676c73"),
                                                    fontWeight:
                                                        FontWeight.w400),
                                              ),
                                            ),
                                          ),
                                          ImageView(
                                            src: AppImagePath
                                                .icons_ic_arrow_right,
                                            height: 12.w,
                                            fit: BoxFit.fitHeight,
                                          ),
                                          SizedBox(width: 5.w),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10.w),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 20.w,
                right: 20.w,
                bottom: 49.w,
                child: GestureDetector(
                  onTap: () {
                    controller.onClick("保存");
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 44.w,
                    decoration: BoxDecoration(
                      color: COLOR.themeSelectedColor,
                      borderRadius: BorderRadius.circular(22.w),
                    ),
                    child: Text(
                      "保存",
                      style: TextStyle(
                          color: COLOR.white,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
