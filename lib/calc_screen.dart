import 'package:bmi/home_screen.dart';
import 'package:flutter/material.dart';

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  @override
  Widget build(BuildContext context) {
    double heightM = height / 100;
    double bmi = weight / (heightM * heightM);
    String qoute = "qoute";
    int color = 0xfff;

    String result = 'Normal';
    if (bmi < 18.5) {
      color = 0xFFf8c115;
      result = 'Too Light';
      qoute = 'You are under the normal body weight. You can eat a bit more.';
    } else if (bmi >= 18.5 && bmi <= 25) {
      color = 0xFF21BF73;
      result = 'Normal';
      qoute = 'You have a normal body weight. Good job!';
    } else if (bmi > 25) {
      color = 0xFFe06666;
      result = 'Too Heavy';
      qoute = 'You are above the normal body weight. Try to exercise more.';
    }

    return Scaffold(
      backgroundColor: Color(0xFF24263B),
      appBar: AppBar(
        title: Material(
          color: Colors.transparent,
          child: Text(
            'BMI Calculator',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Color(0xFF333244),
        centerTitle: true,
        toolbarHeight: 80,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              'Your Result',
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Container(
            height: 550,
            width: double.infinity,
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  result,
                  style: TextStyle(
                    color: Color(color),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  bmi.toStringAsFixed(1),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  qoute,
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),

          SizedBox(height: 50),

          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MaterialButton(
                  height: 70,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  color: Colors.pinkAccent,
                  child: Center(
                    child: Text(
                      "Recalculate",
                      style: TextStyle(fontSize: 25, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
