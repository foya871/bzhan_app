import 'package:bzhan_app/components/diolog/dialog.dart';
import 'package:bzhan_app/components/diolog/loading/loading_view.dart';
import 'package:bzhan_app/http/api/api.dart';
import 'package:bzhan_app/model/community/community_model.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/initAdvertisementInfo.dart';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../model/comment/comment_model.dart';

class PostDetailsPageController extends GetxController {
  final getArguments = Get.arguments;
  var dynamicId = 0.obs;
  var dynamicModel = CommunityModel().obs;
  int pageIndex = 1;
  Rxn<CommentModel> selectedItem = Rxn<CommentModel>();
  Rxn<CommentModel> topModel = Rxn<CommentModel>();
  TextEditingController commentController = TextEditingController();
  final node = FocusNode();

  final PagingController<int, CommentModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    dynamicId.value = getArguments["dynamicId"];
    dynamicModel.value = getArguments["dynamicModel"];
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getDynamicHttpData({required bool isRefresh}) {
    if (isRefresh) {
      getDynamicDetails();
    }
    getCommentList(isRefresh: isRefresh);
  }

  getDynamicDetails() {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.getCommunityDynamicDetails(dynamicId: dynamicId.value)
              .then((response) {
            if (response != null) {
              dynamicModel.value = response;
            }
          });
        });
  }

  ///获取评论列表
  getCommentList({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    Api.getCommunityCommentList(dynamicId: dynamicId.value, page: pageIndex)
        .then((response) {
      List<CommentModel> tem = [];
      if (isRefresh) {
        // TITLE_CLASS
        final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.TITLE_CLASS);
        if (ads.isNotEmpty) {
          for (var e in ads) {
            tem.add(CommentModel.fromAd(model: e));
          }
        }
      }
      tem.addAll(response);
      if (tem.isNotEmpty) {
        pagingControllers.appendPage(tem, pageIndex);
      } else {
        pagingControllers.appendLastPage([]);
      }
    });
  }

  ///发送评论
  sendComment() {
    if (commentController.text.isEmpty) {
      node.unfocus();
      showToast("请输入评论内容");
      resetComment();
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.sendCommunityComment(
            dynamicId: dynamicId.value,
            content: commentController.text,
            topId: topModel.value?.commentId ?? 0,
            parentId: selectedItem.value?.commentId ?? 0,
          );
          if (response) {
            showToast("评论成功,请等待审核!");
            resetComment();
          }
        });
  }

  resetComment() {
    selectedItem.value = null;
    topModel.value = null;
    commentController.text = "";
    node.unfocus();
  }

  ///评论点赞
  dynamicCommentLike(CommentModel model) {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.toogleDynamicCommentLike(
            model.commentId,
            like: model.isLike.value,
          );
          if (response) {
            model.isLike.value = !model.isLike.value;
            if (model.isLike.value) {
              model.fakeLikes.value = model.fakeLikes.value + 1;
            } else {
              model.fakeLikes.value = model.fakeLikes.value - 1;
            }
          }
        });
  }
}
