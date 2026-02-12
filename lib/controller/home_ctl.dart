import 'dart:developer';

import 'package:get/get.dart';

class HomeCtl extends GetxController {
  var isShows = Rx<int>(0);

  @override
  void onInit() {
    // TODO: implement onInit
    inspect('test');
    super.onInit();
  }

  void onDataChange({required int item}) {
    print(item);
    isShows.value = item;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}
