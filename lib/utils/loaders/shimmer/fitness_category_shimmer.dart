import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FitnessCategoryShimmer extends StatelessWidget {
  const FitnessCategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.18),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.6, // Adjust width for heading shimmer
            height: height * 0.05, // Adjust height for heading shimmer
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(height: height * 0.01),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.8, // Adjust width for sub-heading shimmer
            height: height * 0.03, // Adjust height for sub-heading shimmer
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(height: height * 0.05),
        _buildSectionShimmer(width, height),
        SizedBox(height: height * 0.022),
        _buildSectionShimmer(width, height),
      ],
    );
  }

  Widget _buildSectionShimmer(double width, double height) {
    return Row(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.1, // Adjust width for icon shimmer
            height: width * 0.1, // Use square for the icon
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(width: width * 0.04),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width:
                      width * 0.5, // Adjust width for section heading shimmer
                  height: height * 0.02, // Adjust height for section heading
                  color: Colors.grey.withOpacity(0.5),
                ),
              ),
              SizedBox(height: height * 0.008),
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width: width * 0.7, // Adjust width for section sub-heading
                  height: height * 0.015, // Adjust height for sub-heading
                  color: Colors.grey.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
