/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-20 21:04:01
 * @FilePath: /bzhan_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:bzhan_app/components/announcement/notice_box.dart';
import 'package:bzhan_app/components/announcement/open_screen_ads.dart';
import 'package:bzhan_app/components/announcement/version_update_box.dart';
import 'package:bzhan_app/components/announcement/vertical_group_ads.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/generate/app_image_path.dart';
import 'package:bzhan_app/http/service/api_service.dart';
import 'package:bzhan_app/model/activity/activity_model.dart';
import 'package:bzhan_app/model/advertisements/ad_resp_model.dart';
import 'package:bzhan_app/model/advertisements/app_update.dart';
import 'package:bzhan_app/model/announcement/announcement.dart';
import 'package:bzhan_app/model/announcement/home_activity.dart';

import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/utils/initAdvertisementInfo.dart';
import '../../http/api/api.dart';
import '../../model/advertisements/home_list_ad.dart';
import '../../utils/logger.dart';

Future<AppUpdateModel?> checkVersion() async {
  if (!kIsWeb) {
    try {
      final updates = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (updates is AppUpdateModel && updates.hasNewVersion == true) {
        return updates;
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  return null;
}

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    final url = result?.url ?? '';
    return url;
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: AppImagePath.icon_placeholder_v,
                ).onTap(() => kAdjump(activity.actUrl, activity.actId));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityUI(AdvertisementInfos model) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: model.adImage ?? '',
                  defaultPlace: AppImagePath.icon_placeholder_v,
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                ).onTap(() => kAdjump(model.adJump, model.adId ?? 0));
              }),
          10.verticalSpaceFromWidth,
          Icon(
            size: 40.w,
            Icons.cancel,
            color: Colors.white,
          ).onTap(_dismissOrNextAction)
        ],
      ),
    );
  }

  AppUpdateModel? versionModel;

  String? androidApkURL;
  if (!kIsWeb && justBullet == false) {
    androidApkURL = await fetchLandMarkURL();
  }

  ///系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == true) {
      toastList.add(VersionUpdateBox(
        model: versionModel,
        androidApkURL: androidApkURL,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///公告
  if (justBullet == false) {
    final model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    // final model = AnnouncementModel.test();
    if (model != null) {
      toastList.add(NoticeBox(
        model: model,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    HomeAdsModel? model = await httpInstance.get<HomeAdsModel>(
        url: "sys/partner/partnerAdList", complete: HomeAdsModel.fromJson);
    if (model != null && model.adList?.isNotEmpty == true) {
      final models = model.adList!;
      toastList.add(OpenScreenAds(
        models: models,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  /// 弹窗广告
  final bulletAds =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.BULLET_WIDGET);
  if (bulletAds.isNotEmpty) {
    final items = bulletAds.slices(3).toList();
    if (items.isNotEmpty) {
      if (justBullet == true) {
        toastList.add(VerticalGroupAds(
          models: items[0],
          dismiss: _dismissOrNextAction,
        ));
      } else {
        for (List<AdvertisementInfos> arr in items) {
          toastList.add(VerticalGroupAds(
            models: arr,
            dismiss: _dismissOrNextAction,
          ));
        }
      }
    }
  } else {
    dismissAction?.call();
  }
  if (justBullet == false) {
    //活动 +弹窗广告
    final activityRspModel = await httpInstance.get<HomeActivityModel>(
        url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
    if (activityRspModel != null && activityRspModel is HomeActivityModel) {
      final List<ActivityModel> actList = activityRspModel.actList ?? [];
      final activity = activityRspModel.act;
      if (activity != null) {
        toastList.add(_buildActivityAd(activity));
      }
      if (actList.isNotEmpty) {
        toastList.addAll(actList.map((v) => _buildActivityAd(v)).toList());
      }
    }
  }
  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
              filter: filter,
              child: ValueListenableBuilder(
                  valueListenable: acitveIdx,
                  builder: (context, value, child) {
                    return toastList[value];
                  }));
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((GetPlatform.isAndroid &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true)) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (toastList.isEmpty) return;
  await showAllAds();
}
