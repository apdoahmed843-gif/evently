import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class SelectedWidget extends StatelessWidget {
  String? text;
  String? icons;
  bool isSelected;
  SelectedWidget({super.key, this.text, this.isSelected = true, this.icons});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16,right: 16,top: 5.5,bottom: 5.5),
      decoration: BoxDecoration(
        color: isSelected ? Appcolors.lightBrimary : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child:text== null ?Padding(
        padding: EdgeInsetsGeometry.only(left: 10,right: 10,top: 3.5,bottom: 3.5),
        child: Image.asset(icons!,color:isSelected ? Colors.white : Appcolors.lightBrimary,width: 24,height: 24,),
      ):Text(
        text!,
        style: TextStyle(
          color: isSelected ? Colors.white : Appcolors.lightBrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
