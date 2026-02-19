import 'package:booking_barber_app/database/booking_repository.dart';
import 'package:booking_barber_app/screens/handle_booking_page.dart';
import 'package:flutter/material.dart';

class ConfirmBookingPage extends StatefulWidget {
  final DateTime selectedDate;
  final String selectedTime;
  final String selectedService;

  const ConfirmBookingPage({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedService,
  });

  @override
  State<ConfirmBookingPage> createState() => _ConfirmBookingPageState();
}

class _ConfirmBookingPageState extends State<ConfirmBookingPage> {
  final BookingRepository repository = BookingRepository();
  bool _loading = false;

  Future<void> _confirm() async {
    setState(() => _loading = true);
    final result = await repository.createbooking(
      widget.selectedDate.toIso8601String().split('T')[0],
      widget.selectedTime,
      widget.selectedService,
    );
    setState(() => _loading = false);

    if (result.contains('Success')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HandleBookingPage(
            selectedDate: widget.selectedDate,
            selectedTime: widget.selectedTime,
            selectedService: widget.selectedService,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('รายละเอียดการจอง')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 8),
            Text('ยืนยันการเลือกการบริการ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(widget.selectedTime, style: TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('เวลา', style: TextStyle(color: Colors.blue)),
            SizedBox(height: 24),
            Text('กรุณาตรวจสอบข้อมูลก่อนทำการบันทึก', style: TextStyle(color: Colors.green)),
            SizedBox(height: 24),

            // buttons
            if (_loading) CircularProgressIndicator(),
            if (!_loading) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _confirm,
                  style: ElevatedButton.styleFrom(shape: StadiumBorder(), padding: EdgeInsets.symmetric(vertical: 14)),
                  child: Text('ยืนยันการจอง'),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(shape: StadiumBorder(), padding: EdgeInsets.symmetric(vertical: 14)),
                  child: Text('กลับแก้ไข'),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
