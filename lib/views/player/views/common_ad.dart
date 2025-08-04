/*
 * @Author: wangdazhuang
 * @Date: 2025-02-20 19:13:43
 * @LastEditTime: 2025-02-28 21:29:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/views/player/views/common_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/model/advertisements/ad_resp_model.dart';
import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/utils/initAdvertisementInfo.dart';

class CommonAd extends StatefulWidget {
  const CommonAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<CommonAd> {
  AdvertisementInfos? ad;

  @override
  void initState() {
    ad = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_DETAIL);
    if (mounted && ad != null) {
      setState(() {});
    }
    super.initState();
  }

  void tapAd() {
    if (ad == null) return;
    jumpExternalAddress(ad!.adJump ?? '', null);
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
      clipBehavior: Clip.hardEdge,
      height: 100.w,
      child: ImageView(
        src: ad!.adImage ?? '',
        height: 100.w,
      ),
    ).onTap(tapAd);
  }
}
