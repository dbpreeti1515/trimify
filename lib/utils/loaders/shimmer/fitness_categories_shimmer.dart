import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FitnessCategoriesShimmerCard extends StatelessWidget {
  const FitnessCategoriesShimmerCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: height * 0.25,
        padding: const EdgeInsets.all(15.0),
        margin: EdgeInsets.only(bottom: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.withOpacity(0.5),
        ),
      ),
    );
  }
}
