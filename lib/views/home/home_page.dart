import 'package:bzhan_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:bzhan_app/components/ad_banner/ad_banner.dart';
import 'package:bzhan_app/modules/sys_partner_app_list_by_station/view.dart';
import 'package:bzhan_app/sys_station_model/sys_station_model.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/extension.dart';

import 'home_controller.dart';

class HomePage extends GetView<HomePageController> {
  Widget _buildTabBar() {
    return Obx(
      () => controller.stationList.isEmpty
          ? const SizedBox.shrink()
          : TabBar(
              isScrollable: true,
              controller: controller.tabController,
              dividerColor: Colors.transparent,
              tabAlignment: TabAlignment.start,
              indicatorPadding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
              ),
              indicator: UnderlineTabIndicator(
                borderRadius: BorderRadius.circular(2.w),
                borderSide: BorderSide(
                  color: const Color(0xffff6699),
                  width: 4.w,
                ),
              ),
              labelStyle: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xffff6699),
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xff676c73),
              ),
              tabs: controller.stationList
                  .map((e) => Tab(
                        text: e.name ?? '',
                      ))
                  .toList(),
            ),
    );
  }

  Widget _buildSiteDomain() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "本站永久域名:",
          style: TextStyle(
              color: COLOR.color_53575E,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500),
        ),
        Obx(() => Text(
              controller.siteDomain.value,
              style: TextStyle(
                  color: const Color(0xffff6699),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500),
            )),
      ],
    );
  }

  Widget _buildSingleChildScrollView(SysStationModel station) {
    return SingleChildScrollView(
      child: Column(
        children: [
          if (controller.siteDomain.isNotEmpty) _buildSiteDomain(),
          SysPartnerAppListByStationView(
            styleType: 1,
            stationId: station.stationId ?? 0,
          ),
        ],
      ),
    );
  }

  Widget _buildTabBarView() {
    return Obx(() => TabBarView(
        controller: controller.tabController,
        children: controller.stationList
            .map((e) => _buildSingleChildScrollView(e).keepAlive)
            .toList()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        centerTitle: false,
        title: _buildTabBar(),
      ),
      body: _buildTabBarView(),
    );
  }
}
