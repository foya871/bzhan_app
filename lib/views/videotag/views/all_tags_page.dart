import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:bzhan_app/routes/routes.dart';

import '../../../assets/styles.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/no_more/no_data_warp.dart';
import '../../../model/tag/tags_model.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../controllers/all_tags_page_controller.dart';

class AllTagsPage extends GetView<AllTagsPageController> {
  const AllTagsPage({super.key});

  Widget _buildOne(TagsModel model) => Container(
        decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.all(16.w),
          border: Border.all(
            color: const Color(0xffd5dade),
            width: 1.w,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 6.w,
        ),
        // alignment: Alignment.center,
        child: Text(
          model.tagsTitle,
          style: TextStyle(fontSize: 13.sp, color: const Color(0xff676c73)),
        ),
      ).onOpaqueTap(
        () => Get.toTagVideos(model, classify: controller.classify),
      );

  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(
            () {
              final data = controller.data;
              final dataInited = controller.dataInited;
              return NoDataWarp(
                noData: dataInited,
                spacing: 12.w,
                runSpacing: 12.w,
                children: data
                    .map((e) => _buildOne(e))
                    // .map((e) => Text('111'))
                    .toList(),
              ).sliver;
            },
          )
        ],
      ).baseMarginHorizontal;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: Text(
          '全部标签',
          style: TextStyle(
              fontSize: 18.sp,
              color: const Color(0xff000000),
              fontWeight: FontWeight.bold),
        )),
        body: BaseRefreshSimpleWidget(
          controller,
          enableLoad: false, // 一次拉完
          child: _buildBody(),
        ),
      );
}
