import 'package:banraischool/widget/text/t.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewsletterSrc extends StatelessWidget {
  const NewsletterSrc({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 12),
          Padding(
             padding: EdgeInsetsGeometry.only( left: 16),
            child: TextWideget(text: 'จดหมายข่าว', textColor: Colors.pink, textSize: 30)),
          SizedBox(
            height: Get.height,
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 10,
              gridDelegate:  SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 320, // การ์ดกว้างไม่เกิน 350px
                mainAxisSpacing: 0,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8, // ปรับความสูง/กว้าง
              ),
              itemBuilder: (context, index) {
                return Card();
              },
            ),
          ),
        ],
      ),
    );
  }
}
