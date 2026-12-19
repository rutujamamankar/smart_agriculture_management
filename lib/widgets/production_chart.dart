import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProductionChart
    extends StatelessWidget {
  const ProductionChart({super.key});

  final values = const [
    0.48,
    0.62,
    0.55,
    0.78,
    0.70,
    0.92,
    0.84,
  ];

  final months = const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        14,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            'Crop Production',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 3),

          const Text(
            'Monthly production trend (tons)',
            style: TextStyle(
              fontSize: 12,
              color:
              AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            height: 210,
            child: LayoutBuilder(
              builder:
                  (context, constraints) {
                return Row(
                  crossAxisAlignment:
                  CrossAxisAlignment.end,
                  children:
                  List.generate(
                    values.length,
                        (index) {
                      final height =
                          155 *
                              values[index];

                      return Expanded(
                        child: Padding(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 5,
                          ),
                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .end,
                            children: [
                              Text(
                                '${(values[index] * 5).toStringAsFixed(1)}',
                                style:
                                const TextStyle(
                                  fontSize: 10,
                                  color:
                                  AppColors
                                      .textSecondary,
                                ),
                              ),

                              const SizedBox(
                                height: 5,
                              ),

                              Container(
                                height: height,
                                decoration:
                                const BoxDecoration(
                                  gradient:
                                  LinearGradient(
                                    begin: Alignment
                                        .topCenter,
                                    end: Alignment
                                        .bottomCenter,
                                    colors: [
                                      AppColors
                                          .primaryLight,
                                      AppColors
                                          .primary,
                                    ],
                                  ),
                                  borderRadius:
                                  BorderRadius
                                      .vertical(
                                    top:
                                    Radius.circular(
                                      9,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(
                                height: 7,
                              ),

                              Text(
                                months[index],
                                style:
                                const TextStyle(
                                  fontSize: 10,
                                  color:
                                  AppColors
                                      .textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}