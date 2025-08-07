import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/bottom_sheet_data.dart';

class BottomSheetTile extends StatelessWidget {
  final BottomSheetData bottomSheetData;
  final Function onPressed;
  const BottomSheetTile({
    required this.bottomSheetData,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (bottomSheetData.subtitle != null) {
      return Container(
        color: Colors.green,
        child: CupertinoActionSheetAction(
          onPressed: () async {
            Function.apply(onPressed, null);
          },
          child: Row(
            children: [
              Expanded(
                child: (bottomSheetData.leadingIcon == null)
                    ? Column(
                        children: [
                          Center(child: bottomSheetData.title),
                          Center(child: bottomSheetData.subtitle),
                        ],
                      )
                    : Row(
                        children: [
                          bottomSheetData.leadingIcon!,
                          const Padding(padding: EdgeInsets.only(left: 10)),
                          Column(
                            children: [
                              Center(child: bottomSheetData.title),
                              Center(child: bottomSheetData.subtitle),
                            ],
                          ),
                        ],
                      ),
              ),
              if (bottomSheetData.icon != null ||
                  bottomSheetData.iconReplacement != null)
                Container(
                  child: (bottomSheetData.icon != null)
                      ? bottomSheetData.icon
                      : bottomSheetData.iconReplacement!,
                )
              else
                Container(),
            ],
          ),
        ),
      );
    } else {
      return Container(
        color: Colors.white,
        child: CupertinoActionSheetAction(
          onPressed: () async {
            Function.apply(onPressed, null);
          },
          child: Row(
            children: [
              Expanded(
                child: (bottomSheetData.leadingIcon == null)
                    ? bottomSheetData.title
                    : Row(
                        children: [
                          bottomSheetData.leadingIcon!,
                          const Padding(padding: EdgeInsets.only(left: 10)),
                          bottomSheetData.title,
                        ],
                      ),
              ),
              Container(
                child: (bottomSheetData.icon != null)
                    ? bottomSheetData.icon
                    : bottomSheetData.iconReplacement!,
              ),
            ],
          ),
        ),
      );
    }
  }
}
