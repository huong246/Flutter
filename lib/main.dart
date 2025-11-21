import 'package:flutter/material.dart';

// Hàm main là nơi chương trình bắt đầu chạy
void main() {
  runApp(MyApp());
}

// Đây là Widget gốc của ứng dụng
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int loveCnt =0;
  @override
  Widget build(BuildContext context) {
    //materialApp: cung cấp các cấu hình cơ bản điều hướng, themo,...dùng các thiết kế chuẩn của Gg
    return MaterialApp(
      //Scaffold thì sẽ chia sẵn thành appBar(header), body, floatingActionButton (nút tròn nổi ở góc)
      home: Scaffold(
        // Thanh tiêu đề phía trên
        appBar: AppBar(
          title: Text("Ứng dụng đầu tiên"),
          backgroundColor: Colors.blue,
        ),
        // Nội dung chính ở giữa màn hình
        body: Center(
          child: Column(
            //can giua theo chieu doc
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // icon dai dien
              Icon(Icons.account_circle, size: 100, color: Colors.blue),
              //khoang cach
              SizedBox(height: 20),
              Text("Huong", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
              SizedBox(height: 10),
              Text("$loveCnt Lượt yêu thích",
              style: TextStyle(fontSize: 20, color: Colors.grey),),
              SizedBox(height: 20),
              // 1 hang row chua thong tin phu
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cake, color: Colors.pinkAccent),
                  SizedBox(width: 10),
                  Text("24/06/2005"),
                ],
              )
            ],
          ),
        )
      ),
    );
  }
}