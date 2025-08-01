import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:how_it_work_screen/helpers/appcolors.dart';
import 'package:how_it_work_screen/helpers/screen_config.dart';
import 'package:how_it_work_screen/helpers/size_extensions.dart';

import 'package:how_it_work_screen/helpers/sizedbox.dart';
import 'package:how_it_work_screen/screens/how_it_work_screen/controller/how_it_work_controller.dart';
import 'package:how_it_work_screen/screens/how_it_work_screen/widgets/hba1c_graph.dart';
import 'package:provider/provider.dart';

class HowItWorkScreen extends StatefulWidget {
  const HowItWorkScreen({super.key});

  @override
  State<HowItWorkScreen> createState() => _HowItWorkScreenState();
}

class _HowItWorkScreenState extends State<HowItWorkScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HowItWorkController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Image.asset(
                    "assets/images/family_image.png",
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Text(
                          "How Habbiton Works",
                          style: GoogleFonts.roboto(
                            color: AppColors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        sizedBoxWithHeight(5),
                        Text(
                          "Your Health, Made Personal.",
                          style: GoogleFonts.roboto(
                            color: AppColors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Your Recovery, Made Possible.",
                          style: GoogleFonts.roboto(
                            color: AppColors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                      bottom: 5,
                      right: 0,
                      left: 0,
                      child: Divider(color: AppColors.green)),
                ],
              ),
              sizedBoxWithHeight(10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text:
                        "Habbiton isn’t just an app — it’s your personal health companion designed to help you prevent, reverse, or manage lifestyle diseases using science, data, and habits.",
                    style: GoogleFonts.roboto(
                      color: AppColors.green,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              sizedBoxWithHeight(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "We combine medical insights, daily actions, and tech-powered tracking to create a fully",
                        style: GoogleFonts.roboto(
                          color: AppColors.black,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: " personalized journey to better health.",
                        style: GoogleFonts.roboto(
                          color: AppColors.black,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "1. Your Personalized Wellness Plan",
                      style: GoogleFonts.roboto(
                        color: AppColors.headingcolor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    sizedBoxWithHeight(5),
                    Text(
                      "Get a daily health plan designed just for you, based on your condition, preferences, and goals.",
                      maxLines: 2,
                      style: GoogleFonts.roboto(
                        color: AppColors.grey,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    sizedBoxWithHeight(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/images/diet_image.png",
                          height: 17,
                          width: 17,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          "Diet",
                          style: GoogleFonts.roboto(
                            color: AppColors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        sizedBoxWithWidth(10),
                        Image.asset(
                          "assets/images/workout_image.png",
                          height: 17,
                          width: 17,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          "Workout",
                          style: GoogleFonts.roboto(
                            color: AppColors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        sizedBoxWithWidth(10),
                        Image.asset(
                          "assets/images/medicine_logo.png",
                          height: 17,
                          width: 17,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          "Medicine",
                          style: GoogleFonts.roboto(
                            color: AppColors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        sizedBoxWithWidth(10),
                        Image.asset(
                          "assets/images/habits_image.png",
                          height: 17,
                          width: 17,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          "Habits",
                          style: GoogleFonts.roboto(
                            color: AppColors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "2. Log What Matters – Easily",
                      style: GoogleFonts.roboto(
                        color: AppColors.headingcolor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    sizedBoxWithHeight(5),
                    Text(
                      "Track everything in one place to make sense of your progress:",
                      maxLines: 2,
                      style: GoogleFonts.roboto(
                        color: AppColors.grey,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    sizedBoxWithHeight(20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        top: 15,
                        left: 13,
                        right: 13,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.maincontainer,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Food Logging",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text: " – What you eat shapes your health.",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWithHeight(20),
                          Center(
                            child: Image.asset(
                              "assets/images/feed_logging.png",
                              height: 400,
                              width: 250,
                              fit: BoxFit.contain,
                            ),
                          )
                        ],
                      ),
                    ),
                    sizedBoxWithHeight(20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 13),
                      decoration: BoxDecoration(
                        color: AppColors.maincontainer,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Clinical Values",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " – Blood sugar, cholesterol, HbA1c & more.",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                provider.isExpanded = !provider.isExpanded;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        height: 24,
                                        width: 24,
                                        "assets/images/glucosemeter.png",
                                        fit: BoxFit.cover,
                                      ),
                                      sizedBoxWithWidth(5),
                                      Text(
                                        "Diabetes Overview",
                                        style: GoogleFonts.roboto(
                                          color: AppColors.green,
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Image.asset(
                                        height: 14,
                                        width: 14,
                                        "assets/images/crown.png",
                                        fit: BoxFit.cover,
                                      ),
                                    ],
                                  ),
                                  sizedBoxWithHeight(10),
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          spreadRadius: 2,
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "HbA1c",
                                          style: GoogleFonts.roboto(
                                            color: AppColors.grey,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        sizedBoxWithHeight(10),
                                        Row(
                                          children: [
                                            Text(
                                              "6.4%",
                                              style: GoogleFonts.roboto(
                                                color: AppColors.black,
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Spacer(),
                                            const Icon(
                                              Icons.check_circle_outline,
                                              size: 15,
                                              color: AppColors.green,
                                            ),
                                            sizedBoxWithWidth(5),
                                            Text(
                                              "In Reversal Zone",
                                              style: GoogleFonts.roboto(
                                                color: AppColors.green,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxWithHeight(40),
                                        Hba1cGraph(),
                                      ],
                                    ),
                                  ),
                                  if (provider.isExpanded) ...[
                                    sizedBoxWithHeight(10),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            spreadRadius: 2,
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Key Metrics",
                                            style: GoogleFonts.roboto(
                                              color: AppColors.headingcolor,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      "HbA1c Trend: HbA1c dropping from ",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "8.2% → 6.4%",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.black,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "Fasting Glucose: ",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "110 mg/dL",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.black,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "(Latest)",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      "Postprandial Glucose: ",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "160 mg/dL",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.black,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "(Latest)",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      "Medication Adherence: ",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "90%",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.black,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "Last Doctor Visit: ",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.grey,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "May 1, 2025",
                                                  style: GoogleFonts.roboto(
                                                    color: AppColors.black,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWithHeight(10),
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            spreadRadius: 2,
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Lifestyle",
                                            style: GoogleFonts.roboto(
                                              color: AppColors.headingcolor,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Container(
                                            height: 44,
                                            width: double.infinity,
                                            padding: const EdgeInsets.only(
                                                left: 20, right: 20),
                                            decoration: BoxDecoration(
                                              color: AppColors.maincontainer,
                                              borderRadius:
                                                  BorderRadius.circular(37),
                                            ),
                                            child: Center(
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.check_circle_outline,
                                                    size: 20,
                                                    color: AppColors.green,
                                                  ),
                                                  sizedBoxWithWidth(10),
                                                  Text(
                                                    "Low-carb diet followed 70%",
                                                    style: GoogleFonts.roboto(
                                                      color: AppColors.green,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Container(
                                            height: 44,
                                            width: double.infinity,
                                            padding: const EdgeInsets.only(
                                                left: 20, right: 20),
                                            decoration: BoxDecoration(
                                              color: AppColors.maincontainer,
                                              borderRadius:
                                                  BorderRadius.circular(37),
                                            ),
                                            child: Center(
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.check_circle_outline,
                                                    size: 20,
                                                    color: AppColors.green,
                                                  ),
                                                  sizedBoxWithWidth(10),
                                                  Text(
                                                    "Walking 4x/week",
                                                    style: GoogleFonts.roboto(
                                                      color: AppColors.green,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWithHeight(10),
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.redcontainercolor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Notes",
                                                style: GoogleFonts.roboto(
                                                  color: AppColors.black,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              const Spacer(),
                                              Image.asset(
                                                height: 20,
                                                width: 20,
                                                "assets/images/warning_symbol.png",
                                                fit: BoxFit.cover,
                                              ),
                                            ],
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text(
                                            "Time for new HbA1c test",
                                            style: GoogleFonts.roboto(
                                              color: AppColors.red,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          sizedBoxWithHeight(10),
                                          Text(
                                            "Ask doctor about tapering medicine if trend continues",
                                            maxLines: 2,
                                            style: GoogleFonts.roboto(
                                              color: AppColors.red,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ]
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWithHeight(20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 13),
                      decoration: BoxDecoration(
                        color: AppColors.maincontainer,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Non-clinical Logs",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " – Moods, cravings, sleep, smoking, alcohol.",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.15),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Title
                                Text(
                                  "How are you feeling today?",
                                  style: GoogleFonts.roboto(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 12.h),

                                // Mood Row
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: List.generate(
                                      provider.selectedmoods.length, (index) {
                                    final isSelected =
                                        provider.selectedMoodIndex == index;
                                    final moodAsset = isSelected
                                        ? provider.selectedmoods[index]
                                        : provider.unselectedmoods[index];

                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          provider.selectedMoodIndex = index;
                                          provider.sliderValue =
                                              provider.moodToStress[index]!;
                                        });
                                      },
                                      child: Image.asset(
                                        moodAsset,
                                        height: 36.h,
                                        width: 36.h,
                                      ),
                                    );
                                  }),
                                ),

                                SizedBox(height: 12.h),

                                // Journal Toggle
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      provider.showJournalBox =
                                          !provider.showJournalBox;
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        "Want to journal?",
                                        style: GoogleFonts.roboto(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const Spacer(),
                                      Icon(
                                        provider.showJournalBox
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(height: 10.h),

                                // Journal Field
                                if (provider.showJournalBox)
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: TextField(
                                      maxLines: 5,
                                      decoration: InputDecoration(
                                        hintText: "Type here",
                                        hintStyle: GoogleFonts.roboto(
                                          color: Colors.grey,
                                          fontSize: 12.sp,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),

                                SizedBox(height: 16.h),

                                // Stress Label
                                Text(
                                  "How stressed were you today?",
                                  style: GoogleFonts.roboto(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 10.h),

                                // Slider
                                Slider(
                                  value: provider.sliderValue,
                                  min: 0,
                                  max: 4,
                                  divisions: 4,
                                  activeColor: Colors.green,
                                  inactiveColor: Colors.grey[300],
                                  onChanged: (value) {
                                    setState(() {
                                      provider.sliderValue = value;
                                      // Find first mood index matching this stress level
                                      final matchingIndex = provider
                                          .moodToStress.entries
                                          .firstWhere(
                                              (entry) => entry.value == value)
                                          .key;
                                      provider.selectedMoodIndex =
                                          matchingIndex;
                                    });
                                  },
                                ),

                                // Labels
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    'None',
                                    'Low',
                                    'Medium',
                                    'High',
                                    'Extreme'
                                  ]
                                      .map((label) => Text(
                                            label,
                                            style: GoogleFonts.roboto(
                                              color: Colors.grey,
                                              fontSize: 12.sp,
                                            ),
                                          ))
                                      .toList(),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "3. Connect Your Devices",
                        style: GoogleFonts.roboto(
                          color: AppColors.headingcolor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      Text(
                        "Sync with your smartwatch or fitness band. We automatically track your steps, sleep, heart rate and more. Stay on top of your progress—effortlessly.",
                        maxLines: 4,
                        style: GoogleFonts.roboto(
                          color: AppColors.grey,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      sizedBoxWithHeight(20),
                      Center(
                        child: Image.asset(
                          "assets/images/connect_yourdevice_image.png",
                          height: 293,
                          width: 287,
                          fit: BoxFit.contain,
                        ),
                      )
                    ]),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "4. Upload Lab Tests & Prescriptions",
                        style: GoogleFonts.roboto(
                          color: AppColors.headingcolor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      Text(
                        "Can’t find your reports on Habbiton? Just snap and upload your prescriptions or lab reports. We’ll digitize them and use them to enhance your care.",
                        maxLines: 3,
                        style: GoogleFonts.roboto(
                          color: AppColors.grey,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      sizedBoxWithHeight(10),
                      Container(
                        height: 400,
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.maincontainer,
                          borderRadius: BorderRadius.circular(13.02),
                        ),
                        // change image to giff
                        child: Image.asset(
                          "assets/images/upload_labtest_image.png",
                          height: 375,
                          width: 194,
                          fit: BoxFit.contain,
                        ),
                      )
                    ]),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "5. Keep Your Medication Updated",
                        style: GoogleFonts.roboto(
                          color: AppColors.headingcolor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      Text(
                        "Update your medicines anytime. Get reminders, guidance, and progress insights – based on your latest medications.",
                        maxLines: 3,
                        style: GoogleFonts.roboto(
                          color: AppColors.grey,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      sizedBoxWithHeight(10),
                      Container(
                        height: 75,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              topLeft: Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Container(
                                height: 62,
                                width: 53,
                                decoration: BoxDecoration(
                                  color: AppColors.lightblue,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Center(
                                  child: Image.asset(
                                    "assets/images/medicines.png",
                                    height: 26,
                                    width: 28,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Carsil, 35mg",
                                    style: GoogleFonts.roboto(
                                      color: AppColors.green,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "2 tablets/ day",
                                    style: GoogleFonts.roboto(
                                      color: AppColors.grey,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Container(
                              height: 75,
                              width: 50,
                              color: AppColors.green,
                              child: const Center(
                                child: Icon(
                                  Icons.check,
                                  size: 30,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            Container(
                              height: 75,
                              width: 50,
                              color: AppColors.lightblue,
                              child: const Center(
                                child: Icon(
                                  Icons.notifications_active,
                                  size: 30,
                                  color: AppColors.grey,
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ]),
              ),
              sizedBoxWithHeight(20),
              Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "6. Your Health Journey, Reimagined",
                        style: GoogleFonts.roboto(
                          color: AppColors.headingcolor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      Text(
                        "From prevention to reversal, Habbiton guides you with:",
                        style: GoogleFonts.roboto(
                          color: AppColors.grey,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      sizedBoxWithHeight(10),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 15,
                            color: AppColors.green,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "AI-based insights",
                            style: GoogleFonts.roboto(
                              color: AppColors.grey,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWithHeight(5),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 15,
                            color: AppColors.green,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Daily health scores",
                            style: GoogleFonts.roboto(
                              color: AppColors.grey,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWithHeight(5),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 15,
                            color: AppColors.green,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Motivation to stay consistent",
                            style: GoogleFonts.roboto(
                              color: AppColors.grey,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWithHeight(5),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 15,
                            color: AppColors.green,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Real-time support from doctors (when needed)",
                            style: GoogleFonts.roboto(
                              color: AppColors.grey,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWithHeight(10),
                      Container(
                        height: 170,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            image: const DecorationImage(
                                image: AssetImage(
                                    "assets/images/health_journey_image.png"),
                                fit: BoxFit.cover)),
                      )
                    ]),
              ),
              sizedBoxWithHeight(20),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "You're Not Just Logging.",
                  style: GoogleFonts.roboto(
                    color: AppColors.green,
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "You're Healing.",
                  style: GoogleFonts.roboto(
                    color: AppColors.green,
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              sizedBoxWithHeight(10),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text:
                      "Habbiton is your daily assistant for a healthier, stronger you. Every log, every step, every choice matters.",
                  style: GoogleFonts.roboto(
                    color: AppColors.grey,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              sizedBoxWithHeight(20),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "Start transforming your health—one habit at a time.",
                  style: GoogleFonts.roboto(
                    color: AppColors.black,
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
