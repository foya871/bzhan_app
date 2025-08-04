/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 17:59:58
 * @LastEditTime: 2025-07-02 11:01:19
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /bzhan_app/lib/model/comment/comment_model.dart
 */
import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../advertisements/ad_resp_model.dart';

class CommentModel {
  int beUserId;
  String beUserName;
  int commentId;
  String content;
  String createdAt;
  RxInt fakeLikes;
  String id;
  String img;
  RxBool isLike;
  bool jump;
  int jumpType;
  String jumpUrl;
  String logo;
  String nickName;
  bool officialComment;
  int parentId;
  int replyNum;
  int type;
  int userId;
  int videoId;
  int vipType;
  List<CommentModel>? replyItems;
  AdvertisementInfos? ad;

  CommentModel.empty() : this.fromJson({});

  bool get isAd => ad != null;

  static CommentModel fromAd({required AdvertisementInfos model}) {
    final item = CommentModel.fromJson({});
    item.ad = model;
    return item;
  }

  CommentModel.fromJson(Map<String, dynamic> json)
      : beUserId = json.asInt('beUserId'),
        beUserName = json.asString('beUserName'),
        commentId = json.asInt('commentId'),
        content = json.asString('content'),
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes').obs,
        id = json.asString('id'),
        img = json.asString('img'),
        isLike = json.asBool('isLike').obs,
        jump = json.asBool('jump'),
        jumpType = json.asInt('jumpType'),
        jumpUrl = json.asString('jumpUrl'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        officialComment = json.asBool('officialComment'),
        parentId = json.asInt('parentId'),
        replyNum = json.asInt('replyNum'),
        type = json.asInt('type'),
        userId = json.asInt('userId'),
        videoId = json.asInt('videoId'),
        vipType = json.asInt('vipType'),
        replyItems = json.asList<CommentModel>(
          'replyItems',
          (v) => CommentModel.fromJson(Map<String, dynamic>.from(v)),
        );
  static toBean(Map<String, dynamic> json) => CommentModel.fromJson(json);
}
