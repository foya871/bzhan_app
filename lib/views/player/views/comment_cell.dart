import 'package:bzhan_app/components/text_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bzhan_app/assets/styles.dart';
import 'package:bzhan_app/components/circle_image.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/model/comment/comment_model.dart';
import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/utils/utils.dart';
import 'package:bzhan_app/views/player/views/comment_sub_cell.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../http/service/api_service.dart';
import 'comment_list.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final CommentsType type;
  final int? videoId;
  final int? esplodId;
  final int? dynamicId;
  final int? infoId;
  final int? playlistId;

  const CommentCell(
      {super.key,
      required this.model,
      this.videoId,
      this.dynamicId,
      this.infoId,
      this.esplodId,
      this.playlistId,
      required this.type,
      required this.tap,
      required this.tapList,
      required this.likeLelvel1,
      required this.likeLevel2});

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  CommentModel get model => widget.model;
  String get logo => model.isAd ? model.ad?.adImage ?? '' : model.logo;
  String get name => model.isAd ? model.ad?.adName ?? '' : model.nickName;
  String get content => model.isAd ? model.ad?.desc ?? '' : model.content;
  String get time => model.isAd
      ? Utils.dateAgo(model.ad?.createdAt ?? '')
      : Utils.dateAgo(model.createdAt);

  bool get isOfficial => model.officialComment;

  Widget _buildLogo() => CircleImage.network(logo, size: 35.w);

  addURL(CommentsType type) {
    if (type == CommentTypeEnumValue.circle) {
      return "community/dynamic/commentList";
    }

    return "video/commentList";
  }

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final params = widget.type == CommentTypeEnumValue.circle
          ? {"dynamicId": widget.dynamicId}
          : {"videoId": widget.videoId};
      final s = await httpInstance.get(
        url: addURL(widget.type),
        queryMap: {
          ...params,
          "page": 1,
          "pageSize": 100,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return;
      }
      widget.model.replyItems = s;
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

  Widget _buildNameAndTime() =>
      TextView(text: name, color: txtColor, fontSize: 13.w);

  Widget _buildTime() {
    final time = model.isAd ? model.ad?.createdAt ?? '' : model.createdAt ?? '';
    final t = Utils.dateAgo(time);
    return Row(
      children: [
        TextView(text: t, color: COLOR.color_B9B9B9, fontSize: 11.w),
        12.horizontalSpace,
        if (!model.isAd && !isOfficial)
          TextView(text: '回复', color: COLOR.color_B9B9B9, fontSize: 11.w),
      ],
    );
  }

  Color get txtColor =>
      model.isAd || isOfficial ? COLOR.themeSelectedColor : COLOR.color_53575E;

  ///内容
  Widget _buildContent() =>
      TextView(text: content, color: txtColor, fontSize: 12.w);

  ///点赞和回复
  Widget _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(() => Image.asset(
              widget.model.isLike.value
                  ? AppImagePath.community_like_s
                  : AppImagePath.community_like,
              width: 18.w,
              height: 18.w,
            ).onOpaqueTap(() {
              widget.likeLelvel1(widget.model);
            })),
        SizedBox(width: 8.w),
        Obx(() => Text(Utils.numFmt(widget.model.fakeLikes.value),
            style: kTextStyle(COLOR.hexColor("#BEBEBE"), fontsize: 12.w))),
        Text('回复', style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w))
            .marginOnly(left: 20.w)
            .onOpaqueTap(() {
          widget.tap(widget.model);
        }),
      ],
    );
  }

  _buildExpand() {
    return widget.model.replyNum == 0
        ? const SizedBox()
        : (widget.model.replyItems?.isEmpty ?? true)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  20.horizontalSpace,
                  Text("展开全部回复",
                          style: kTextStyle(COLOR.themeSelectedColor,
                              fontsize: 12.w))
                      .marginLeft(8.w),
                  Icon(
                    Icons.expand_more,
                    size: 20.w,
                    color: COLOR.themeSelectedColor,
                  ),
                ],
              ).marginOnly(top: 14.w).onOpaqueTap(() {
                getSecondCommentList();
              })
            : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.model.replyItems!
                    .map((e) => CommentSubCell(
                          model: e,
                          tap: (subItem) {
                            widget.tapList(widget.model, subItem);
                          },
                          likeTap: (e) {
                            widget.likeLevel2(widget.model, e);
                          },
                        ))
                    .toList(),
              ).marginTop(14.w);
  }

  _buildRight() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildNameAndTime(),
          6.verticalSpace,
          _buildContent(),
          6.verticalSpace,
          _buildTime(),
          if (!isOfficial && !model.isAd) _buildExpand(),
        ],
      ).paddingOnly(left: 8.w),
    );
  }

  _buildLike() {
    if (widget.model.officialComment) return const SizedBox.shrink();
    return Row(
      children: [
        Obx(() => Text(
              '${widget.model.fakeLikes.value}',
              style:
                  TextStyle(color: COLOR.hexColor('#9C9AA9'), fontSize: 12.w),
            )),
        6.horizontalSpace,
        Obx(() => Image.asset(
              widget.model.isLike.value
                  ? AppImagePath.community_like_s
                  : AppImagePath.community_like,
              width: 16.w,
            ).onTap(() {
              widget.likeLelvel1(widget.model);
            })),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        _buildRight(),
        8.horizontalSpace,
        if (!model.isAd && !isOfficial) _buildLike()
      ],
    ).onOpaqueTap(() {
      if (isOfficial) {
        jumpExternalAddress(model.jumpUrl ?? '', null);
        return;
      }
      if (model.isAd) {
        if (model.ad != null) {
          kAdjump(model.ad!, model.ad!.adId ?? 0);
        }
        return;
      }
      widget.tap(widget.model);
    }).paddingBottom(12.w);
  }
}
