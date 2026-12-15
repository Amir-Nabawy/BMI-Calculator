// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_Widget/BmiColor.dart';
import 'package:flutter_application_1/Custom_Widget/CountPerson.dart';
import 'package:flutter_application_1/Custom_Widget/countAdd.dart';
import 'package:flutter_application_1/Screen/Result.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int count = 0;
  double height = 120;
  int weight = 0;
  int age = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1D1E33),

      appBar: AppBar(
        toolbarHeight: 50,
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            count = 0;
                          });
                        },
                        child: CountPerson(
                          icon: Icons.male,
                          text: "Male",
                          color: count == 0
                              ? const Color.fromARGB(255, 8, 70, 254)
                              : Color(0xff333244),
                        ),
                      ),
                      SizedBox(width: 15),
                      InkWell(
                        onTap: () {
                          setState(() {
                            count = 1;
                          });
                        },
                        child: CountPerson(
                          icon: Icons.female,
                          text: "Female",
                          color: count == 1
                              ? const Color.fromARGB(255, 255, 4, 251)
                              : Color(0xff333244),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 27),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xff333244),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Height",
                          style: TextStyle(
                            color: Color(0xff8B8C9E),
                            fontSize: 20,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              height.round().toString(),
                              style: TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontSize: 40,
                                fontWeight: .w700,
                              ),
                            ),
                            SizedBox(width: 3),
                            Text(
                              "cm",
                              style: TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontSize: 15,
                                fontWeight: .w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 400,

                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xffE83D67),
                              thumbColor: const Color(0xffE83D67),
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 6,
                              ),
                            ),
                            child: Slider(
                              value: height,
                              max: 240,
                              min: 120,
                              onChanged: (value) {
                                setState(() {
                                  height = value;
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      CountAdd(
                        text: "Weight",
                        counter: weight,
                        onAdd: () {
                          setState(() {
                            weight++;
                          });
                        },
                        onRemove: () {
                          setState(() {
                            if (weight > 0) {
                              weight--;
                            }
                          });
                        },
                      ),
                      SizedBox(width: 20),
                      CountAdd(
                        text: "Age",
                        counter: age,
                        onAdd: () {
                          setState(() {
                            age++;
                          });
                        },
                        onRemove: () {
                          setState(() {
                            if (age > 0) {
                              age--;
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: () {
                double heightmet = height / 100;
                double bmi = weight / (heightmet * heightmet);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(
                      bmi: bmi,
                      bmitext: bmitext(bmi),
                      bmicolor: bmicolor(bmi),
                      bminame: bminame(bmi),
                    ),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                height: 100,
                decoration: BoxDecoration(color: Color(0xffE83D67)),
                child: Center(
                  child: Text(
                    "Calculate",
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
      ),
    );
  }
}
