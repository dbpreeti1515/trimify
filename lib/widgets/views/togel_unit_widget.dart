import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ToggleWidget extends StatefulWidget {
  final String unit1;
  final String unit2;
  final Function(String)
      onChanged; // Callback to notify parent about the change
  final double padding;
  final double borderRadius;

  const ToggleWidget({
    super.key,
    required this.unit1,
    required this.unit2,
    required this.onChanged, // Pass the onChanged callback
    this.padding = 20.0,
    this.borderRadius = 8.0,
  });

  @override
  _ToggleWidgetState createState() => _ToggleWidgetState();
}

class _ToggleWidgetState extends State<ToggleWidget> {
  late String selectedUnit;

  @override
  void initState() {
    super.initState();
    selectedUnit = widget.unit1;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ToggleButtons(
      borderColor: AppColor.cardBackGroundBlueColor,
      selectedBorderColor: AppColor.cardBackGroundBlueColor,
      borderRadius: BorderRadius.circular(widget.borderRadius),
      isSelected: [selectedUnit == widget.unit1, selectedUnit == widget.unit2],
      onPressed: (index) {
        setState(() {
          selectedUnit = (index == 0) ? widget.unit1 : widget.unit2;
        });

        // Notify parent widget about the selected unit change
        widget.onChanged(selectedUnit);
      },
      children: [
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: widget.padding, vertical: height * 0.022),
          decoration: BoxDecoration(
            color: selectedUnit == widget.unit1
                ? AppColor.primaryColor2
                : Colors.white,
            // borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          child: MyManropeText(
            text: widget.unit1,
            color: selectedUnit == widget.unit1 ? Colors.white : Colors.black,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: widget.padding, vertical: height * 0.022),
          decoration: BoxDecoration(
            color: selectedUnit == widget.unit2
                ? AppColor.primaryColor2
                : Colors.white,
          ),
          child: MyManropeText(
              text: widget.unit2,
              color:
                  selectedUnit == widget.unit2 ? Colors.white : Colors.black),
        ),
      ],
    );
  }
}
