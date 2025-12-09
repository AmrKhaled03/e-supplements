import 'package:e_supplements/controllers/products_controller.dart';
import 'package:e_supplements/controllers/users_controller.dart';
import 'package:e_supplements/views/widgets/appbar_widget.dart';
import 'package:e_supplements/views/widgets/loading_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppbarWidget(title: "Analytics"),
        body: Padding(
          padding: const EdgeInsets.all(30),
          child: GetBuilder<UsersController>(
            builder: (controller) {
              if (controller.isLoading) return LoadingWidget();

              final adminCount = controller.filteredUsers
                  .where((u) => u.role == "Admin")
                  .length;
              final userCount = controller.filteredUsers
                  .where((u) => u.role == "User")
                  .length;

              final counts = [adminCount, userCount];

              return SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            height: 400,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: LineChart(
                              LineChartData(
                                minX: 0,
                                maxX: 1,
                                minY: 0,
                                maxY:
                                    (counts.reduce(
                                      (a, b) => a > b ? a : b,
                                    )).toDouble() +
                                    1,

                                gridData: const FlGridData(show: true),
                                titlesData: FlTitlesData(
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      getTitlesWidget: (value, meta) {
                                        return Text(
                                          value == 0 ? "Admin" : "User",
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 30,
                                      getTitlesWidget: (value, meta) => Text(
                                        value.toInt().toString(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                borderData: FlBorderData(show: true),

                                lineBarsData: [
                                  LineChartBarData(
                                    spots: [
                                      FlSpot(0, adminCount.toDouble()),
                                      FlSpot(1, userCount.toDouble()),
                                    ],
                                    isCurved: true,
                                    barWidth: 4,
                                    color: Colors.blue,
                                    dotData: const FlDotData(show: true),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: GetBuilder<ProductsController>(
                            builder: (controller) {
                              if (controller.isLoading) return LoadingWidget();

                              final inStock = controller.products
                                  .where((p) => p.quantity > 0)
                                  .length;

                              final outOfStock = controller.products
                                  .where((p) => p.quantity == 0)
                                  .length;
                              return Container(
                                height: 400,
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: PieChart(
                                  PieChartData(
                                    sectionsSpace: 3,
                                    centerSpaceRadius: 40,
                                    sections: [
                                      PieChartSectionData(
                                        color: Colors.green,
                                        value: inStock.toDouble(),
                                        title: "In Stock\n$inStock",
                                        radius: 55,
                                        titleStyle: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                      PieChartSectionData(
                                        color: Colors.red,
                                        value: outOfStock.toDouble(),
                                        title: "Out of Stock\n$outOfStock",
                                        radius: 55,
                                        titleStyle: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
