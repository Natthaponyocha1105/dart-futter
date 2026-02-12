import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: WordLayout2(),
    debugShowCheckedModeBanner: false,
  ));
}

class WordLayout2 extends StatelessWidget {
  const WordLayout2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), 
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF020617), Color(0xFF0F172A)],
                    ),
                  ),
                  child: Opacity(
                    opacity: 0.3,
                    child: Image.asset('assets/dd.jpg', fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 70,
                  child: Column(
                    children: [
                      const Text(
                        'NATTAPOL YOCHANA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF38BDF8)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'SOFTWARE DEVELOPER INTERN',
                          style: TextStyle(
                            color: Color(0xFF38BDF8),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: -50,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Color(0xFF38BDF8),
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 58,
                      backgroundColor: Color(0xFF0F172A),
                      child: CircleAvatar(
                        radius: 55,
                        backgroundImage: AssetImage('assets/folk1.jpg'),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 70),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [

                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.terminal, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('ABOUT ME', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('นักศึกษาปี 3 สาย Dev หลงใหลในการเขียน Code และ Database มุ่งมั่นพัฒนา Full-stack Skill', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.code, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('HARD SKILLS', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('• Flutter & Dart\n• PHP & MySQL\n• Java & Git', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.contact_support, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('CONTACT', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('📱 080-836-0273\n📧 folkps55@gmail.com', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.school, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('EDUCATION', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('• มัธยม: รร.โยธินบูรณะ\n• ปริญญาตรี: มทร.รัตนโกสินทร์', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.psychology, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('SOFT SKILLS', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('• Problem Solving\n• Agile Mindset\n• Teamwork', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(15),
                            border: const Border(left: BorderSide(color: Color(0xFF38BDF8), width: 4)),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Icon(Icons.auto_awesome, color: Color(0xFF38BDF8), size: 18), SizedBox(width: 8), Text('EXPERIENCE', style: TextStyle(color: Color(0xFF38BDF8), fontWeight: FontWeight.bold))]),
                              SizedBox(height: 10),
                              Text('• UI Design CareUI\n• Back-end Order System', style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                ],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}