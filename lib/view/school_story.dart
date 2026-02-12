import 'package:banraischool/widget/future_card.dart';
import 'package:banraischool/widget/text/t.dart';
import 'package:flutter/material.dart';

class SchoolStorySrc extends StatelessWidget {
  const SchoolStorySrc({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue, Colors.purple],
            ),
          ),
          child: Column(
            children: const [
              TextWideget(
                text: "ยินดีต้อนรับสู่โรงเรียนบ้านไร่วิทยา",
                textSize: 36,
              ),
              TextWideget(
                text:
                    "สังกัดสำนักงานเชตพื้นที่การศึกษาประถมศึกษาแม่ฮ่องสอน เขต2",
              ),
              SizedBox(height: 10),

              TextWideget(
                text: "เรียนดี  มีมารยาท  ปราศจากโรคภัย",
                textSize: 28,
              ),
            ],
          ),
        ),

        const SizedBox(height: 50),
        Stack(
          children: [
            
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 960;
            
                return Container(
                  // width: double.infinity,
                  margin: EdgeInsets.symmetric(
                   
                     horizontal: 16
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 60,
                  ),
                  decoration: BoxDecoration(
                     color: Colors.grey.shade100,
                     borderRadius: BorderRadius.circular( 8), 
                     boxShadow: [
                       BoxShadow(
                          color :  Colors.grey.shade400, 
                          offset: Offset(0, 0) , 
                           blurRadius: 10
                       )
                     ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: TextWideget(
                          text: 'ประวัติโรงเรียนบ้านไร่วิทยา',
                          textColor: Colors.pink,
                          textSize: 30,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Container(
                          child: isMobile
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    _buildImage(),
                                    const SizedBox(height: 30),
                                    _buildTextSection(),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(flex: 5, child: _buildImage()),
                                    const SizedBox(width: 50),
                                    Expanded(flex: 5, child: _buildTextSection()),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 50),
        // FEATURES SECTION
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: const [
              FeatureCard(
                title: "เศษฐกิจพอเพียง",
                description: "ส่งเสริมทักษะชีวิตและอาชิพ",
                icon: Icons.grade_rounded,
              ),
              FeatureCard(
                title: "กิจกรรมกีฬา",
                description: "ส่งเสริมสุขภาพและความกล้าแสดงออก",
                icon: Icons.emoji_events,
              ),
              FeatureCard(
                title: "กิจกรรมหลากหลาย",
                description: "ส่งเสริมทักษะชีวิตและควา",
                icon: Icons.emoji_events,
              ),
             
            ],
          ),
        ),

        const SizedBox(height: 60),
      ],
    );
  }

  Widget _buildImage() {
    return Container(
      height: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            blurRadius: 15,
            color: Colors.black12,
            offset: Offset(0, 8),
          ),
        ],
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1580587771525-78b9dba3b914",
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTextSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'โรงเรียนบ้านไร่วิทยาก่อตั้งเมื่อวันที่ 23 มิถุนายน พ.ศ 2518 ปัจจุบันเปิดให้บริการในการจัดการเรียนการสอนตั้งแต่ระดับชั้นปฐมวัย ระดับประถมศึกษา และระดับมัธยมศึกษาตอนต้น  นักเรียนร้อยละ 90 เป็นชาวเขาเผ่ากะเหรี่ยงนับถือศาสนาคริสต์  จำนวนอาคารเรียนมี 4 หลัง สำหรับการจัดการเรียนการสอนของโรงเรียนบ้านไร่วิทยาในอดีตได้งบประมาณจาก สำนักงานการประถม ศึกษาแห่งชาติโดยจัดการเรียนการสอนตั้งแต่ระดับชั้น อนุบาล 2 ถึงชั้นประถมศึกษาปีที่ 6 ต่อมา เมื่อปี พ.ศ.  2542 โรงเรียนบ้านไร่วิทยาได้เปิดทำการสอนในระดับชั้นมัธยมศึกษาปีที่ 1 โดยเป็นห้องเรียนขยายโอกาสของโรงเรียนไทยรัฐวิทยา 33 (บ้านทุ่งพร้าว) มาตั้งแต่ ปีการศึกษา 2542 - 2547 และในปีการศึกษา 2548 ทางโรงเรียนบ้านไร่วิทยาได้รับอนุมัติจากสำนักงานการศึกษาขั้นพื้นฐานให้จัดการเรียนการสอนในระดับช่วงชั้นที่ 3 (ชั้นมัธยมศึกษา ปีที่ 1 - 3) โดยเอกเทศและเปิดทำการสอนในระดับขยายโอกาสมาเป็นเวลา 12 ปีการศึกษา และมีนักเรียนประจำพักนอนอยู่ในหอพักของทางโรงเรียน ตั้งแต่ปี การศึกษา 2547 จนถึงปัจจุบัน ',
          style: TextStyle(fontSize: 18, height: 1.6),
        ),
      ],
    );
  }
}
