import 'package:flutter/material.dart';
import 'package:rtg_project2/widgets/card_habits.dart';

class GridHabits extends StatelessWidget {
  final List<Map<String, dynamic>> habitLists;
  final Function(int) onComplete;
  final Function(int) onDelete;
  const GridHabits({
    super.key,
    required this.habitLists,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 900,
          child: ListView.separated(
            scrollDirection: Axis.vertical,
            itemCount: habitLists.length,
            itemBuilder: (context, index) {
              return SizedBox(
                child: CardHabits(
                  habit: habitLists[index],
                  icon: habitLists[index]['icon'],
                  title: habitLists[index]['name'],
                  description: habitLists[index]['description'],
                  cardColor: habitLists[index]['color'],
                  duration: habitLists[index]['duration'],
                  index: index,
                  onComplete: onComplete,
                  onDelete: onDelete,
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 20.0);
            },
          ),
        ),
      ],
    );
  }
}
