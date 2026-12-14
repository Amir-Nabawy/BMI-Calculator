// ignore_for_file: file_names


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_Widget/CountPerson.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1D1E33),

      appBar: AppBar(
        toolbarHeight: 60,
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
          child: Column(
            children: [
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
                          : Color(0xff24263B),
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
                          : Color(0xff24263B),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 27),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xff24263B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(color: Color(0xff8B8C9E), fontSize: 20),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "150",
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
                    SizedBox(height: 20),
                    CupertinoSlider(
                      value: 10,
                      onChanged: (value) {
                        setState(() {
                          value = 0;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
