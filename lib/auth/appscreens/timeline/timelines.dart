import 'package:flutter/material.dart';
import 'package:project1/auth/appscreens/timeline/eventcard.dart';
import 'package:timeline_tile/timeline_tile.dart';
class ModernTimeline extends StatelessWidget {
  final bool isfirst;
  final bool islast;
  final bool ispast;
  final String text;
  const ModernTimeline({super.key,required this.isfirst,required this.islast, required this.ispast,required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: TimelineTile(
        isFirst: isfirst,
        isLast:  islast,
        beforeLineStyle: LineStyle(
          color:  ispast? Colors.blue:Colors.grey
        ),
        indicatorStyle: IndicatorStyle(
          width: 40,
          color: ispast?Colors.green:Colors.grey,
          iconStyle:   ispast ?IconStyle(iconData: Icons.done,color: Colors.white):IconStyle(iconData: Icons.done,color: Colors.grey),
        ),
      endChild: Eventcard(ispast: ispast, text: text),
      ),
    );
  }
}
