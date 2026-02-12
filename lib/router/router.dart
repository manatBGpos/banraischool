import 'package:banraischool/controller/home_ctl.dart';
import 'package:banraischool/view/home_src.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
final pages = [
  GetPage(
    name: '/',
    page: () => const HomeSrc(),
    binding: BindingsBuilder(() {
      Get.lazyPut<HomeCtl>(() => HomeCtl());
    }),
  ),
];
