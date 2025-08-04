import 'package:bzhan_app/components/app_bg_view.dart';
import 'package:bzhan_app/components/community_cell/community_cell.dart';
import 'package:bzhan_app/components/no_more/no_more.dart';
import 'package:bzhan_app/components/text_view.dart';
import 'package:bzhan_app/model/comment/comment_model.dart';
import 'package:bzhan_app/routes/routes.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/views/player/views/comment_cell.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../assets/styles.dart';
import '../../../components/no_more/no_data.dart';
import 'post_details_page_controller.dart';

///帖子详情
class PostDetailsPage extends GetView<PostDetailsPageController> {
  const PostDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("帖子详情")),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        Expanded(
          child: EasyRefresh(
            controller: EasyRefreshController(),
            refreshOnStart: true,
            onRefresh: controller.getDynamicHttpData(isRefresh: true),
            onLoad: controller.getDynamicHttpData(isRefresh: false),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => CommunityCell(
                        model: controller.dynamicModel.value,
                        isDetail: true,
                        imageOnTap: (images, index) =>
                            Get.toImageViewer(images, currentIndex: index),
                      )),
                  Obx(() => TextView(
                        text:
                            "全部评论(${controller.dynamicModel.value.commentNum ?? 0})",
                        fontSize: 16.w,
                        color: COLOR.color_333333,
                      )).paddingSymmetric(horizontal: 14.w),
                  _buildCommentView(),
                ],
              ),
            ),
          ),
        ),
        _buildShortReplyTxt(),
      ],
    );
  }

  _buildCommentView() {
    return PagedListView.separated(
      pagingController: controller.pagingControllers,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      builderDelegate: PagedChildBuilderDelegate<CommentModel>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, item, index) => _buildCommentItemView(item),
      ),
      separatorBuilder: (context, index) =>
          Container(height: 5.w, color: COLOR.white.withOpacity(0.3)),
    );
  }

  _buildCommentItemView(CommentModel item) {
    return CommentCell(
      type: 4,
      dynamicId: controller.dynamicId.value,
      model: item,
      tap: (v) {
        /// 回复
        controller.selectedItem.value = v;
        controller.topModel.value = v;
        controller.node.requestFocus();
      },
      tapList: (m, m1) {
        //m是顶层 m1是parent
        controller.selectedItem.value = m1;
        controller.topModel.value = m;
      },
      likeLelvel1: (m) {
        controller.dynamicCommentLike(m);
      },
      likeLevel2: (m, m1) {
        controller.dynamicCommentLike(m1);
      },
    );
  }

  _buildShortReplyTxt() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
          top: 14.w, bottom: kIsWeb ? 37.w : 14.w, left: 14.w, right: 14.w),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: COLOR.hexColor('#fff')))),
      child: Row(
        children: [
          Expanded(
            child: Container(
                height: 40.w,
                width: 372.w,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                    color: COLOR.color_E6E6E6,
                    borderRadius: BorderRadius.circular(20.w)),
                child: SizedBox(
                  height: 44.w,
                  width: double.infinity,
                  child: Obx(() => TextField(
                        cursorHeight: 20.w,
                        focusNode: controller.node,
                        controller: controller.commentController,
                        textAlignVertical: TextAlignVertical.center,
                        textInputAction: TextInputAction.done,
                        onEditingComplete: () {
                          controller.node.unfocus();
                          controller.sendComment();
                        },
                        style: kTextStyle(Colors.black),
                        cursorColor: COLOR.color_999999,
                        decoration: InputDecoration(
                          hintText: controller.selectedItem.value == null
                              ? "写下你的评论..."
                              : '回复@${controller.selectedItem.value?.nickName}',
                          hintStyle:
                              kTextStyle(COLOR.color_999999, fontsize: 14.w),
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.only(bottom: 10.w),
                          border: InputBorder.none,
                          labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
                        ),
                      )),
                ).marginHorizontal(4.w)),
          ),
          10.horizontalSpace,
          AppBgView(
            width: 80.w,
            height: 38.w,
            radius: 19.w,
            backgroundColor: COLOR.themeSelectedColor,
            text: "发布",
            textColor: COLOR.white,
            textSize: 14.w,
            onTap: () {
              controller.node.unfocus();
              controller.sendComment();
            },
          )
        ],
      ),
    );
  }
}
