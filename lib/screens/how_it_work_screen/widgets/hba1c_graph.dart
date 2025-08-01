import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:how_it_work_screen/helpers/appcolors.dart';
import 'package:how_it_work_screen/helpers/size_extensions.dart';
import 'package:how_it_work_screen/screens/how_it_work_screen/controller/how_it_work_controller.dart';
import 'package:provider/provider.dart';

class Hba1cGraph extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HowItWorkController>();

    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          maxY: 16,
          barGroups: List.generate(provider.values.length, (index) {
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: provider.values[index],
                  width: 18,
                  color: provider.colors[index],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  ),
                ),
              ],
            );
          }),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 2, // or set based on your max value
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: GoogleFonts.roboto(
                      color: AppColors.grey,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  );
                },
              ),
            ),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }
}
