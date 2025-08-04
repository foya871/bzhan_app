/*
 * @Author: wangdazhuang
 * @Date: 2025-02-19 13:36:35
 * @LastEditTime: 2025-03-14 09:29:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/views/mine/share/share_page.dart
 */
import 'package:bzhan_app/assets/styles.dart';
import 'package:bzhan_app/components/app_bar/app_bar_view.dart';
import 'package:bzhan_app/components/save_screen/save_screen.dart';
import 'package:bzhan_app/components/text_view.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/routes/routes.dart';
import 'package:bzhan_app/utils/app_utils.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/views/mine/share/agent/agent_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../../components/image_view.dart';
import 'agent/agent_page_controller.dart';
import 'share_page_controller.dart';

class SharePage extends GetView<AgentPageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            width: 360.w,
            height: 962.w,
            color: COLOR.color_FAFAFA,
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Image.asset(
            AppImagePath.mine_share_bg_top,
            width: 360.w,
            height: 233.w,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: _buildAppBar(),
          // body: _buildBodyView(),
          body: _buildBodyView(),
        )
      ],
    );
  }

  _buildAppBar() {
    return AppBarView(
      backgroundColor: Colors.transparent,
      title: Text(
        "分享推广",
        overflow: TextOverflow.ellipsis,
        style: kTextStyle(
          COLOR.white,
          fontsize: 17.w,
          weight: FontWeight.w600,
        ),
      ),
      actions: [
        TextView(
          text: "我的推广",
          style: kTextStyle(COLOR.white, fontsize: 14.w),
        ).marginRight(14.w).onOpaqueTap(() {
          Get.toNamed(Routes.minepromotion);
        })
      ],
    );
  }

  _buildBodyView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ///二维码推广
            20.verticalSpace,
            _buildAgentShareView(),

            ///保存和分享
            20.verticalSpace,
            _buildSaveAndShareView(),

            ///常见问题图片
            20.verticalSpace,
            _buildAgentFaq()
          ],
        ),
      ),
    );
  }

  ///二维码推广
  _buildAgentShareView() {
    return Screenshot(
        controller: controller.screenController,
        child: Container(
            width: 330.w,
            height: 469.w,
            alignment: Alignment.bottomCenter,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppImagePath.mine_share_bg),
                    repeat: ImageRepeat.noRepeat)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 110.w,
                  width: 110.w,
                  decoration: BoxDecoration(
                    color: COLOR.white,
                    borderRadius: BorderRadius.circular(5.w),
                  ),
                  child: Center(
                    child: Obx(() => QrImageView(
                          padding: EdgeInsets.all(5.w),
                          data: controller.url.value,
                          size: 100.w,
                          backgroundColor: Colors.white,
                        )),
                  ),
                ),
                7.horizontalSpace,
                Container(
                  width: 193.w,
                  height: 110.w,
                  padding: EdgeInsets.all(14.w),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AppImagePath.mine_share_code_bg))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        text: "我的推广码：",
                        color: COLOR.hexColor("#d8d8d8"),
                        fontSize: 18.w,
                      ),
                      Obx(
                        () => TextView(
                          text: controller.inviteCode.value,
                          color: COLOR.white,
                          fontSize: 20.w,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                      ),
                      Obx(
                        () => TextView(
                          text: controller.url.value,
                          maxLines: 1,
                          color: COLOR.white.withOpacity(0.8),
                          fontSize: 14.w,
                          fontWeight: FontWeight.w400,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      10.horizontalSpace,
                    ],
                  ),
                )
              ],
            )).paddingBottom(16.w));
  }

  ///保存和分享
  _buildSaveAndShareView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          AppImagePath.mine_share_save,
          height: 40.w,
          width: 150.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          SaveScreen.onCaptureClick(Get.context!, controller.screenController,
              isBack: false);
        }),
        Image.asset(
          AppImagePath.mine_share_copy,
          height: 40.w,
          width: 150.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          AppUtils.copyToClipboard(controller.url.value);
        }),
      ],
    );
  }

  _buildAgentFaq() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 77.w,
              height: 1,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                const Color.fromRGBO(255, 144, 0, 0),
                COLOR.themeSelectedColor
              ])),
            ),
            TextView(
              text: "分享奖励",
              style: kTextStyle(COLOR.themeSelectedColor, fontsize: 18.w),
            ).marginHorizontal(12.w),
            Container(
              width: 77.w,
              height: 1,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                    const Color.fromRGBO(255, 144, 0, 0),
                    COLOR.themeSelectedColor,
                  ])),
            ),
          ],
        ),
        ImageView(
          src: AppImagePath.mine_share_rule1,
          width: 332.w,
          height: 106.w,
        ).marginOnly(top: 13.w, bottom: 10.w),
        ImageView(
          src: AppImagePath.mine_share_rule2,
          width: 332.w,
          height: 145.w,
        )
      ],
    );
  }
}
