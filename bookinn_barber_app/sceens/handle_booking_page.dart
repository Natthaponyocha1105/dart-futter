import 'package:booking_barber_app/database/booking_repository.dart';
import 'package:flutter/material.dart';

class HandleBookingPage extends StatelessWidget {
  final BookingRepository repository = BookingRepository();
  // 1. ประกาศตัวแปรเพื่อรอรับข้อมูลจากหน้าแรก
  final DateTime selectedDate;
  final String selectedTime;
  final String selectedService;

  HandleBookingPage({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey[100], // สีพื้นหลังให้อ่อนลงนิดนึงตามสไตล์โมเดิร์น
      appBar: AppBar(
        title: Text('รายละเอียดการจอง'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black, // สีตัวหนังสือ AppBar เป็นสีดำ
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              // ส่วนที่ 1: ไอคอนเครื่องหมายถูก
              Icon(Icons.check_circle_outline, color: Colors.green, size: 100),
              SizedBox(height: 16),
              // ส่วนที่ 2: ข้อความ จองสำเร็จ
              Text(
                'จองสำเร็จ!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                'กรุณาแสดงหน้าจอนี้ต่อพนักงานเมื่อถึงร้าน',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 30),

              // ส่วนที่ 3: การ์ดแสดงรายละเอียด (กล่องขาวๆ ตรงกลาง)
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // ฟังก์ชันสร้างแถวข้อมูล (ดูด้านล่างสุด)
                    _buildDetailRow(
                      'ชื่อลูกค้า',
                      'คุณลูกค้าสมชาย',
                    ), // สมมติชื่อไปก่อน
                    _buildDetailRow(
                      'ช่างตัดผม',
                      'ช่างประจำร้าน #1',
                    ), // สมมติช่างไปก่อน
                    _buildDetailRow(
                      'บริการ',
                      selectedService,
                    ), // ข้อมูลจริงที่ส่งมา
                    _buildDetailRow(
                      'วันที่',
                      "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    ), // ข้อมูลจริง แปลงเป็น วัน/เดือน/ปี
                    _buildDetailRow('เวลา', selectedTime), // ข้อมูลจริง

                    Divider(height: 30, thickness: 1), // เส้นขีดคั่น

                    Text(
                      'Booking ID',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '#BK-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}', // สุ่มเลข ID เล่นๆ จากเวลา
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // ส่วนที่ 4: ปุ่มกลับหน้าหลัก
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // กลับไปหน้าแรกสุด
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[50], // สีพื้นปุ่มม่วงอ่อนๆ
                    foregroundColor: Colors.purple, // สีตัวหนังสือม่วง
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('กลับสู่หน้าหลัก'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void handleBooking(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final result = await repository.createbooking(
      selectedDate.toIso8601String().split('T')[0],
      selectedTime,
      selectedService,
    );

    if (result.contains('Success')) {
      messenger.showSnackBar(SnackBar(content: Text('Booking successful')));
      navigator.popUntil((route) => route.isFirst);
    } else {
      messenger.showSnackBar(SnackBar(content: Text(result)));
    }
  }
}

// ฟังก์ชันย่อยสำหรับสร้างแถวข้อความ (จะได้ไม่ต้องพิมพ์ซ้ำๆ)
Widget _buildDetailRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.grey[600])),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    ),
  );
}
