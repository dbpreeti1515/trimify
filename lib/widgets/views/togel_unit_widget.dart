import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ToggleWidget extends StatefulWidget {
  final String unit1;
  final String unit2;
  final String? selectedUnit1;
  final Function(String)
      onChanged; // Callback to notify parent about the change

  const ToggleWidget({
    super.key,
    required this.unit1,
    required this.unit2,
    required this.onChanged, // Pass the onChanged callback
    this.selectedUnit1,
  });

  @override
  _ToggleWidgetState createState() => _ToggleWidgetState();
}

class _ToggleWidgetState extends State<ToggleWidget> {
  late String selectedUnit;

  @override
  void initState() {
    super.initState();
    selectedUnit = widget.selectedUnit1 ?? widget.unit1;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ToggleButtons(
      borderColor: AppColor.primaryColor2,
      fillColor: selectedUnit == widget.unit1 || selectedUnit == widget.unit2
          ? AppColor.primaryColor2
          : Colors.red,
      selectedBorderColor: AppColor.primaryColor2,
      borderRadius: BorderRadius.circular(width * 0.03),
      isSelected: [selectedUnit == widget.unit1, selectedUnit == widget.unit2],
      onPressed: (index) {
        setState(() {
          selectedUnit = (index == 0) ? widget.unit1 : widget.unit2;
        });

        // Notify parent widget about the selected unit change
        widget.onChanged(selectedUnit);
      },
      children: [
        MyManropeText(
          text: widget.unit1,
          color: selectedUnit == widget.unit1 ? Colors.white : Colors.black,
        ),
        MyManropeText(
            text: widget.unit2,
            color: selectedUnit == widget.unit2 ? Colors.white : Colors.black),
      ],
    );
  }
}
