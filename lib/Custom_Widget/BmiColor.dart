import 'package:flutter/material.dart';

String bmitext(double bmi) {
  if (bmi < 16) {
    return "Severe Thinness";
  }
  if (bmi >= 16 && bmi <= 17) {
    return "Moderate Thinness";
  }
  if (bmi >= 17 && bmi <= 18.5) {
    return "Mild Thinness";
  }
  if (bmi >= 18.5 && bmi <= 25) {
    return "Normal ";
  }
  if (bmi >= 25 && bmi <= 30) {
    return "Overweight";
  }
  if (bmi >= 30 && bmi <= 35) {
    return "Obesity Class 1";
  }
  if (bmi >= 35 && bmi <= 40) {
    return "Obesity Class 2";
  }

  if (bmi > 40) {
    return "Obesity Class 3";
  }
  return "";
}

Color bmicolor(double bmi) {
  if (bmi < 16) {
    return Color(0xff2196F3);
  }
  if (bmi >= 16 && bmi <= 17) {
    return Color(0xff2196F3);
  }
  if (bmi >= 17 && bmi <= 18.5) {
    return Color(0xff4DB6AC);
  }
  if (bmi >= 18.5 && bmi <= 25) {
    return Color(0xff2ECC71);
  }
  if (bmi >= 25 && bmi <= 30) {
    return Color(0xffF1C40F);
  }
  if (bmi >= 30 && bmi <= 35) {
    return Color(0xffE67E22);
  }
  if (bmi >= 35 && bmi <= 40) {
    return Color(0xffD35400);
  }

  if (bmi > 40) {
    return Color(0xffC0392B);
  }
  return Colors.white;
}

String bminame(double bmi) {
  if (bmi < 16) {
    return "Your weight is dangerously low. Please consult a healthcare professional.";
  }
  if (bmi >= 16 && bmi <= 17) {
    return "Your body weight is quite low. Consider a balanced, nutrient-rich diet";
  }
  if (bmi >= 17 && bmi <= 18.5) {
    return "You are slightly underweight. Adding healthy calories may help.";
  }
  if (bmi >= 18.5 && bmi <= 25) {
    return "You Have a Normal Body Weight, Good Job.";
  }
  if (bmi >= 25 && bmi <= 30) {
    return "You are slightly above normal weight. Regular exercise and mindful eating can help.";
  }
  if (bmi >= 30 && bmi <= 35) {
    return "You are in the first obesity range. Consider a structured fitness and nutrition plan.";
  }
  if (bmi >= 35 && bmi <= 40) {
    return "You are in the second obesity range. Guidance from a doctor or nutritionist is recommended.";
  }

  if (bmi > 40) {
    return "You are in the highest obesity range. Please seek medical support for a safe plan.";
  }
  return "Obesity Class 3";
}
