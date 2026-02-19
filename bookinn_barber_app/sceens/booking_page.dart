import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:booking_barber_app/screens/confirm_booking_page.dart'; // confirmation step

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectadDay = DateTime.now();
  DateTime focusedDay = DateTime.now();
  CalendarFormat calendarFormat = CalendarFormat.month;
  String? selectedTime;
  String? selectedService;
  String? selectedDate;
  List<String> occupiedSlots = [];

  List<String> service = [
    'ตัดผมชาย',
    'ตัดผมหญิง',
    'สระได',
    'ทำสีผม',
    'โกนหนวด',
  ];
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
    setState(() {
      occupiedSlots = [];
      selectedTime = null;
      //occupiedSlots = ['09:00', '10:00']
      //selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('จองคิวทำผม')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. ปฏิทิน
            TableCalendar(
              focusedDay: focusedDay,
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(Duration(days: 30)),
              calendarFormat: calendarFormat,
              onFormatChanged: (format) {
                setState(() {
                  calendarFormat = format;
                });
              },
              selectedDayPredicate: (day) => isSameDay(selectadDay, day),
              onDaySelected: (stdDay, fcsay) {
                setState(() {
                  selectadDay = stdDay;
                  focusedDay = fcsay;
                });
                loadOccupiedSlot();
              },
            ),

            // 2. เลือกบริการ
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'เลือกรูปแบบบริการ:',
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

            // 3. เลือกเวลา
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Text(
                'เลือกเวลาที่ว่าง:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics:
                  NeverScrollableScrollPhysics(), // เพิ่มบรรทัดนี้ให้ scroll ไม่ชนกัน
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: allTimeSlot.length,
              itemBuilder: (context, index) {
                var time = allTimeSlot[index];
                var isFull = occupiedSlots.contains(time);
                var isSelected = selectedTime == time;

                return GestureDetector(
                  onTap: isFull
                      ? null
                      : () => setState(() => selectedTime = time),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isFull
                          ? Colors.grey
                          : (isSelected ? Colors.blue : Colors.white),
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(time),
                  ),
                );
              },
            ),

            // 4. ปุ่มยืนยันการจอง
            Padding(
              padding: EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (selectedTime == null || selectedService == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'กรุณาเลือกรูปแบบบริการและเวลาให้ครบถ้วน',
                          ),
                        ),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            // go to confirmation step before final save
                            ConfirmBookingPage(
                          selectedDate: selectadDay,
                          selectedTime: selectedTime!,
                          selectedService: selectedService!,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('ยืนยันการจอง'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
