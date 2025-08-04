/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2025-03-01 09:16:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/views/main/views/main_page.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:bzhan_app/assets/styles.dart';
import 'package:bzhan_app/components/easy_button.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/services/app_service.dart';
import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/utils/initAdvertisementInfo.dart';
import 'package:bzhan_app/views/community/community_page.dart';
import 'package:bzhan_app/views/live/live_page.dart';
import 'package:bzhan_app/views/main/controllers/main_controller.dart';
import 'package:bzhan_app/views/main/views/tabs/shi_pin_tab.dart';
import 'package:bzhan_app/views/mine/mine_page.dart';
import 'package:bzhan_app/views/home/home_page.dart';

import '../../../utils/color.dart';
import '../../forbidden/forbidden_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    return BottomNavigationBarItem(
      label: label,
      icon: Image.asset(icon, width: 26.w, height: 26.w),
      activeIcon: Image.asset(activeIcon, width: 26.w, height: 26.w),
    );
  }

  Widget _buildTabbar() {
    final homeContoller = Get.find<MainController>();
    return EasyBottomNavigationBar.common(
      currentIndex: homeContoller.currentIndex.value,
      onTap: homeContoller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '首页',
          icon: AppImagePath.tabbar_t1,
          activeIcon: AppImagePath.tabbar_t1_y,
        ),
        _buildBarItem(
          label: '视频',
          icon: AppImagePath.tabbar_t2,
          activeIcon: AppImagePath.tabbar_t2_y,
        ),
        _buildBarItem(
          label: '社区',
          icon: AppImagePath.tabbar_t3,
          activeIcon: AppImagePath.tabbar_t3_y,
        ),
        if (Get.find<AppService>().hasForbidden)
          _buildBarItem(
            label: '禁区',
            icon: AppImagePath.tabbar_t4,
            activeIcon: AppImagePath.tabbar_t4_y,
          ),
        if (Get.find<AppService>().isLiveEnable)
          _buildBarItem(
            label: '直播',
            icon: AppImagePath.tabbar_t5,
            activeIcon: AppImagePath.tabbar_t5_y,
          ),
        _buildBarItem(
          label: '我的',
          icon: AppImagePath.tabbar_t6,
          activeIcon: AppImagePath.tabbar_t6_y,
        ),
      ],
    );
  }

  Widget _buildFixedAd() {
    final rightAd =
        initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
    if (rightAd == null) return const SizedBox.shrink();
    ValueNotifier<bool> showRightAd = ValueNotifier(true);
    return ValueListenableBuilder(
        valueListenable: showRightAd,
        builder: (context, value, child) {
          if (!value) return const SizedBox.shrink();
          return SizedBox(
            width: 89.w,
            height: 89.w,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: ImageView(
                    src: rightAd.adImage ?? '',
                    width: 80.w,
                    height: 80.w,
                  ).onTap(() => kAdjump(rightAd.adJump, rightAd.adId)),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Image.asset(
                    AppImagePath.icons_ad_close,
                    width: 18.w,
                    height: 18.w,
                  ).onTap(() {
                    showRightAd.value = false;
                  }),
                )
              ],
            ),
          ).paddingBottom(80.w);
        });
  }

  Widget _buildBottomAd() {
    final bottomAd =
        initWeightAdvertisementInfo(AdPlaceNameEnum.BOTTOM_BANNER_APP);
    ValueNotifier<bool> showAd = ValueNotifier(true);
    return ValueListenableBuilder(
        valueListenable: showAd,
        builder: (context, value, child) {
          return Positioned(
            left: 12.w,
            right: 12.w,
            bottom: 3.w,
            height: 55.w,
            child: Visibility(
              visible: value && bottomAd != null,
              child: Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 5.w,
                    child: Container(
                      height: 40.w,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: COLOR.hexColor("#ffecf1"),
                          borderRadius: BorderRadius.circular(6.w)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          5.w.horizontalSpace,
                          ImageView(
                            src: bottomAd?.adImage ?? '',
                            borderRadius: BorderRadius.circular(5.w),
                            width: 36.w,
                            height: 36.w,
                          ),
                          8.w.horizontalSpace,
                          Expanded(
                            child: Text(
                              bottomAd?.adName ?? '',
                              style: kTextStyle(COLOR.themeSelectedColor,
                                  fontsize: 13.w, weight: FontWeight.w500),
                              maxLines: 1,
                            ),
                          ),
                          8.w.horizontalSpace,
                          EasyButton.child(
                              Text('领取',
                                  style:
                                      kTextStyle(Colors.white, fontsize: 12.w)),
                              width: 48.w,
                              height: 26.w,
                              backgroundColor: COLOR.themeSelectedColor,
                              borderRadius: BorderRadius.circular(10.w)),
                          8.w.horizontalSpace,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Image.asset(
                      AppImagePath.icons_ad_close,
                      width: 18.w,
                      height: 18.w,
                    ).onTap(() => showAd.value = false),
                  )
                ],
              ).onTap(() => kAdjump(bottomAd, bottomAd?.adId ?? 0)),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return SafeArea(
      top: false,
      bottom: kIsWeb,
      child: Scaffold(
        floatingActionButton: _buildFixedAd(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: Stack(
          children: [
            Positioned.fill(
              child: Obx(
                () => LazyLoadIndexedStack(
                  index: homeContoller.currentIndex.value,
                  preloadIndexes: const [0],
                  children: [
                    HomePage(),
                    const ShiPinTab(),
                    const CommunityPage(),
                    if (Get.find<AppService>().hasForbidden)
                      const ForbiddenPage(),
                    if (Get.find<AppService>().isLiveEnable) const LivePage(),
                    const MinePage(),
                  ],
                ),
              ),
            ),
            _buildBottomAd(),
          ],
        ),
        bottomNavigationBar: Obx(() {
          if (kIsWeb) {
            return Container(
              color: Colors.black,
              padding: const EdgeInsets.only(bottom: 20),
              child: _buildTabbar(),
            );
          }
          return _buildTabbar();
        }),
      ),
    );
  }
}
