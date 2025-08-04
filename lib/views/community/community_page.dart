import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:bzhan_app/components/base_page/base_error_widget.dart';
import 'package:bzhan_app/components/base_page/base_loading_widget.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/routes/routes.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/views/community/classify_tabs/community_tui_jian_tab.dart';
import 'package:bzhan_app/views/community/community_page_controller.dart';

import 'post_publish/post_publish_page.dart';
import 'publish_video/post_publish_page.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  Widget _buildTabBar() => Row(
        children: [
          Expanded(
            child: TabBar(
              tabs: controller.classifyList
                  .map((e) => Tab(text: e.name ?? ''))
                  .toList(),
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelStyle: TextStyle(
                fontSize: 17.w,
                fontWeight: FontWeight.w600,
                color: COLOR.color_FF6699,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 17.w,
                fontWeight: FontWeight.w600,
                color: COLOR.color_676C73,
              ),
              indicator: EasyFixedIndicator(
                color: COLOR.themeSelectedColor,
                width: 20.w,
                height: 3.w,
              ),
              dividerHeight: 0,
            ),
          ),
          12.horizontalSpace,
          ImageView(
            src: AppImagePath.community_ai_icon,
            width: 24.w,
            height: 24.w,
          ).onOpaqueTap(() {
            Get.toAiHome();
          }),
          14.horizontalSpace,
        ],
      );

  Widget _buildTabBarView() => TabBarView(
          children: controller.classifyList.asMap().entries.map((entry) {
        return CommunityTuiJianTab(entry.value).keepAlive;
      }).toList());

  Widget _buildBody() => DefaultTabController(
        length: controller.classifyList.length,
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(child: _buildTabBarView()),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: controller.obx(
            (_) => _buildBody(),
            onLoading: const BaseLoadingWidget(),
            onError: (_) => BaseErrorWidget(onTap: controller.getCategoryData),
          ),
        ),
        floatingActionButton: _buildFloatingView(),
      );

  _buildFloatingView() {
    return ImageView(
      src: AppImagePath.community_publish_post,
      width: 50.w,
      height: 50.w,
    ).onOpaqueTap(() async {
      //controller.getCategoryData();
      final result = await showPublishTypeBottomSheet(Get.context!);
      // if (result != null) {
      // 处理选择结果
      // print('Selected type: $result');
      // }
    }).onTap(() async {
      final result = await showPublishTypeBottomSheet(Get.context!);
    });
  }

// 显示底部弹窗的方法
  Future<void> showPublishTypeBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white, // 深色背景
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 标题栏
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 21),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(),
                      // 发布类型
                      const Text("发布类型",
                          style: TextStyle(
                            color: COLOR.black,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            fontSize: 18.0,
                          )),

                      const Spacer(),

                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 24,
                        ),
                      ),

                      // Spacer(),
                    ],
                  ),
                ),
                // 选项区域
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildOptionItem(
                        context: context,
                        icon: Icons.videocam,
                        label: '视频',
                        onTap: () {
                          Get.to(() => const PostPublishVideoPage(),
                              opaque: false);
                        },
                      ),
                      _buildOptionItem(
                        context: context,
                        icon: Icons.image,
                        label: '图文',
                        onTap: () {
                          Get.to(() => const PostPublishPage(), opaque: false);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20), // 底部间距
              ],
            ),
          ),
        );
      },
    );
  }

// 构建选项项目的辅助方法
  Widget _buildOptionItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: COLOR.hexColor("#ffecf1"),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              icon,
              color: COLOR.themeSelectedColor,
              size: 28,
            ),
          ),
          8.verticalSpace,
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
