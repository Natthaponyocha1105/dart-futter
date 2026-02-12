import 'package:bookinn_barber_app/sceens/handle_booking_page.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectadDay = DateTime.now(); //วันที่ภูกเลือกไปแล้ว
  DateTime focusedDay = DateTime.now(); //วันที่เลือก
  String? selectedTime; //เวลาที่ถูฏเลือก
  String? selectedService; //รูปแบบการทำผมที่เลือก
  String? selectedDate;
  List<String> occupiedSlots = [];

  //รายการบริการของร้านทำผม
  List<String> service = [
    'ตัดผมชาย',
    'ตัดผมหญิง',
    'สระได',
    'ทำสีผม',
    'โกนหนวด',
  ];

  //รายการเวลาที่รับจอง
  List<String> allTimeSlot = [
    '09:00',
    '10:00',
    '11:00',
    '13:00',
    '15:00',
    '16:00',
    '17:00',
  ];

  Future<void> loadOccupiedSlot() async {
    selectedDate = selectadDay.toIso8601String().split('T')[0];
    //var occupied = occupiedSlots;

    setState(() {
      occupiedSlots = [];
      selectedTime = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('จองคิวทำผม')),
      body: SingleChildScrollView(
        //ป้องกันหน้าจอล้น
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, //จัดเรียงwidget จากข้างบน
          children: [
            //1. ส่งนของวันที่ calender
            TableCalendar(
              focusedDay: focusedDay,
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(Duration(days: 30)),
              selectedDayPredicate: (day) {
                //ตรวจสอบวันที่ วันในปฏิทิน
                return isSameDay(selectadDay, day);
              },
              onDaySelected: (stdDay, fcsay) {
                setState(() {
                  selectadDay = stdDay;
                  focusedDay = fcsay;
                });
                loadOccupiedSlot();
              },
            ),
            //2. ส่วนของเลือกรูปแบบการบริการ
            //Text('วันที่เลือก $selectedDate'),
            //Text(DateTime.now().toIso8601String()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'เลือกรูปแบบบริการ:  ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Wrap(
                spacing: 8.0,
                children: service.map((serve) {
                  return ChoiceChip(
                    label: Text(serve),
                    selected: selectedService == serve,
                    onSelected: (selected) {
                      setState(() {
                        selectedService = selected ? serve : null;
                      });
                    },
                    selectedColor: Colors.blue,
                    labelStyle: TextStyle(
                      color: selectedService == serve
                          ? Colors.white
                          : Colors.black,
                    ),
                  );
                }).toList(),
              ),
            ),
            //3. ส่วนเลือกเวลา
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Text(
                'เลือกเวลาที่ว่าง: ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              shrinkWrap: true, //เพื่อให้ Gridview อยู่ใน SinglechildSgilds
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, //จำนวน 4 คอลัม ต่อ 1 แถว
                childAspectRatio: 2, //ความกว้าง 2 เท่าของความสูง
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: allTimeSlot.length,
              itemBuilder: (context, index) {
                var time = allTimeSlot[index];
                var isFull = occupiedSlots.contains(time); //ตรวจสอบเวลา time อยู่ในรายการที่จองหรือไม่
                var isSelected = selectedTime == time;

                return GestureDetector(
                  onTap: isFull
                      ? null
                      : () => setState(() {
                          selectedTime = time;
                        }),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isFull
                          ? Colors.grey
                          : (isSelected  ? Colors.blue : Colors.white),
                          border: Border.all(
                            color: isSelected ? Colors.blue : Colors.white
                          ),
                          borderRadius: BorderRadius.circular(8)
                    ),
                    alignment: Alignment.center,
                    child: Text(time),
                  ),
                );
              },
            ),
            //4. ปุ่มยืนยันการจอง
            Padding(
              padding: EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HandleBookingPage()
                      ),
                    );
                    HandleBookingPage();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    )
                  ),
                  child: Text('ยืนยันการจอง')),
              ),)
          ],
        ),
      ),
    );
  }
}