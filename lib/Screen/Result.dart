import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screen/HomeScreen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.bmi,
    required this.bmitext,
    required this.bmicolor,
    required this.bminame,
  });
  final double bmi;
  final String bmitext;
  final Color bmicolor;
  final String bminame;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1D1E33),
      appBar: AppBar(
        backgroundColor: Color(0xff24263B),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            fontSize: 25,
            fontWeight: .w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 15),
            child: Column(
              children: [
                Text(
                  "Your Result",
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: .w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 25),
                Container(
                  height: 520,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xff333244),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 55.0),
                    child: Column(
                      children: [
                        Text(
                          bmitext,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: .w700,
                            color: bmicolor,
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          bmi.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 70,
                            fontWeight: .w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 60),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25.0),
                          child: Center(
                            child: Text(
                              bminame,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: .w500,
                                color: Color(0xff8B8C9E),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
          InkWell(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Homescreen()),
                (e) => false,
              );
            },
            child: Container(
              width: double.infinity,
              height: 116,
              decoration: BoxDecoration(color: Color(0xffE83D67)),
              child: Center(
                child: Text(
                  "Re - Calculate",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: .w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
