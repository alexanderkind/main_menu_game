import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';

enum CustomListTileSizeType { m, l }

class CustomListTile extends HookWidget {
  const CustomListTile.m({
    super.key,
    required this.title,
    required this.value,
    this.unit,
    this.unitStyle,
  }) : sizeType = CustomListTileSizeType.m;

  const CustomListTile.l({
    super.key,
    required this.title,
    required this.value,
    this.unit,
    this.unitStyle,
  }) : sizeType = CustomListTileSizeType.l;

  final CustomListTileSizeType sizeType;
  final String title;
  final String? value;
  final String? unit;
  final TextStyle? unitStyle;

  @override
  Widget build(BuildContext context) {
    final valueStyle = TextStyle(
      color: Colors.white,
      fontSize: switch (sizeType) {
        CustomListTileSizeType.m => 14.sMin,
        CustomListTileSizeType.l => 18.sMin,
      },
      fontWeight: FontWeight.w500,
      height: .94.sMin,
      letterSpacing: 0,
    );
    final unitStyle = valueStyle.merge(this.unitStyle);

    return Container(
      height: switch (sizeType) {
        CustomListTileSizeType.m => 32.sMin,
        CustomListTileSizeType.l => 47.sMin,
      },
      width: switch (sizeType) {
        CustomListTileSizeType.m => 250.sMin,
        CustomListTileSizeType.l => 310.sMin,
      },
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: Colors.white.withOpacity(.5), width: .4.sMin),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: switch (sizeType) {
          CustomListTileSizeType.m => 16.sMin,
          CustomListTileSizeType.l => 26.sMin,
        },
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: switch (sizeType) {
                  CustomListTileSizeType.m => 14.sMin,
                  CustomListTileSizeType.l => 18.sMin,
                },
                color: Colors.white.withOpacity(.5),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text.rich(
            TextSpan(
              text: value ?? '-',
              children: [if (unit != null) TextSpan(text: ' $unit', style: unitStyle)],
              style: valueStyle,
            ),
          ),
        ],
      ),
    );
  }
}
