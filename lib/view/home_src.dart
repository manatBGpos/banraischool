import 'package:banraischool/controller/home_ctl.dart';
import 'package:banraischool/view/Newsletter_src.dart';
import 'package:banraischool/view/school_story.dart';
import 'package:banraischool/widget/future_card.dart';
import 'package:banraischool/widget/text/t.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeSrc extends GetView<HomeCtl> {
  const HomeSrc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 50,
              child: Image.asset('asset/logo.png', width: 60),
            ),
            Expanded(child: TextWideget(text: 'โรงเรียนบ้านไร่วิทยา')),
          ],
        ),
        centerTitle: false,
        elevation: 4,
        backgroundColor: Colors.transparent, // ต้องโปร่งใส
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blueAccent, // ชมพูอ่อน
                Color(0xFFE91E63), // ชมพูเข้ม
                Colors.blueAccent, // ชมพูอ่อน
              ],
            ),
          ),
        ),

        actions: [
          Obx(
            () => TextButton(
              style: controller.isShows.value == 0
                  ? ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    )
                  : null,
              onPressed: () {
                controller.onDataChange(item: 0);
              },
              child: TextWideget(text: ' หน้าแรก'),
            ),
          ),
          Obx(
            () => TextButton(
              style: controller.isShows.value == 1
                  ? ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    )
                  : null,
              onPressed: () {
                controller.onDataChange(item: 1);
              },
              child: TextWideget(text: 'ข่าวประชาสัมพันธ์'),
            ),
          ),
          Obx(
            () => TextButton(
              style: controller.isShows.value == 2
                  ? ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    )
                  : null,
              onPressed: () {
                controller.onDataChange(item: 2);
              },
              child: TextWideget(text: 'บุคลากร'),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // HERO SECTION
            Obx(() {
              return controller.isShows == 0
                  ? SchoolStorySrc()
                  : controller.isShows == 1
                  ? NewsletterSrc()
                  : Container(
                      color: Colors.red,
                      child: Center(child: TextWideget(text: 'บุคลากร')),
                    );
            }),

            // FOOTER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey.shade900,
              child: const Column(
                children: [
                  Text(
                    "ติดต่อโรงเรียนบ้านไร่วิทยา",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "โทร: 0xx-xxx-xxxx | Email: school@email.com",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
