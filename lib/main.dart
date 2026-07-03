import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const myBackgroundColor = Color(0xFFF6F8FA);
    const myAppBarColor = Color(0xFFEAEFF5);

    return Scaffold(
      backgroundColor: myBackgroundColor,

      appBar: AppBar(
        backgroundColor: myAppBarColor,
        elevation: 0,
        title: const Text(
          'Kanrawee',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ==========================================
            // [ส่วนที่ 2] รูปโปรไฟล์ และ ตัวเลขสถิติ (Row)
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
              child: Row(
                children: [
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      image: const DecorationImage(
                        // 📸 แก้ไขตรงนี้: ดึงรูปภาพ aaa24.jpg จาก Assets มาใส่ในวงกลมโปรไฟล์แล้วครับ
                        image: AssetImage('assets/aaa24.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem('3', 'โพสต์'),
                        _buildStatItem('1.5M', 'ผู้ติดตาม'),
                        _buildStatItem('500', 'กำลังติดตาม'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ==========================================
            // [ส่วนที่ 3] รายละเอียดโปรไฟล์ (Bio / Description)
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kanrawee Tanchiang',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'นักศึกษาแผนกเทคโนโลยีสารสนเทศ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: const [
                      Text(
                        'หลงใหลในการเขียน Flutter ',
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                      Icon(Icons.favorite, color: Colors.pink, size: 16),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ==========================================
            // [ส่วนที่ 4] ปุ่มแอคชัน (ติดตาม / ข้อความ)
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1877F2),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'ติดตาม',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 36,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: Colors.white,
                          side: BorderSide(color: Colors.grey.shade300, width: 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'ข้อความ',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ==========================================
            // [ส่วนที่ 5] แถบไอคอนเลือกโหมดแสดงผล (Tabs)
            // ==========================================
            Container(
              color: myAppBarColor,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.black, width: 2),
                        ),
                      ),
                      child: const Icon(Icons.grid_on, color: Colors.black),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: const Icon(Icons.account_box_outlined, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),

            // ==========================================
            // [ส่วนที่ 6] ตารางรูปภาพ (Grid View)
            // ==========================================
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 3,
                mainAxisSpacing: 3,
              ),
              itemBuilder: (context, index) {
                final List<String> localImages = [
                  'assets/c78.jpg',
                  'assets/ddd1.jpg',
                  'assets/h56.jpg',
                ];

                return Image.asset(
                  localImages[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}