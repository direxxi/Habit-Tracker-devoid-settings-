import 'package:flutter/material.dart';

class DayMonth extends StatelessWidget {
  const DayMonth({super.key});

  @override
  Widget build(BuildContext context) {
    int dayInMonth =
        DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day;
    return SizedBox(
      height: 90.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dayInMonth,
        itemBuilder: (context, index) {
          int dayNumber = index + 1;

          DateTime date = DateTime(
            DateTime.now().year,
            DateTime.now().month,
            dayNumber,
          );

          List<String> dayWeeks = [
            'Mon',
            'Tue',
            'Wed',
            'Thu',
            'Fri',
            'Sat',
            'Sun',
          ];

          bool isToday = dayNumber == DateTime.now().day;

          String dayWeek = dayWeeks[date.weekday - 1];

          Color getContainerColor(int, dayNumber) {
            if (dayNumber == DateTime.now().day) {
              return Color(0xff1c1c1c);
            } else if (dayNumber < DateTime.now().day) {
              return Color(0xffb8eb6c);
            } else {
              return Color(0xfff7f8fa);
            }
          }

          return Container(
            margin: EdgeInsets.symmetric(horizontal: 6.0),
            padding: EdgeInsets.all(16.0),
            height: 90.0,
            decoration: BoxDecoration(
              border: Border.all(width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(30.0)),
              color: getContainerColor(int, dayNumber),
            ),
            child: Column(
              children: [
                Text(
                  dayWeek,
                  style: TextStyle(
                    color: isToday ? Colors.white : Colors.black,
                    fontFamily: 'Obviously',
                  ),
                ),
                Text(
                  '$dayNumber',
                  style: TextStyle(
                    color: isToday ? Colors.white : Colors.black,
                    fontFamily: 'Obviously',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
