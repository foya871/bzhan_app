/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-03-07 10:47:24
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/main.dart
 */

import 'package:bzhan_app/app.dart';
import 'package:bzhan_app/app_prepare.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (FlutterErrorDetails details) {};
  // UmengCommonSdk.initCommon(
  //     '67c1b23e8f232a05f122b189', '67c1b23e8f232a05f122b189', 'Umeng');
  // UmengCommonSdk.setPageCollectionModeManual();
  MediaKit.ensureInitialized();
  await AppPrepare.init();
  runApp(const MainApp());
}
