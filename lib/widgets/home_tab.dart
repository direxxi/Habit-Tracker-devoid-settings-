import 'package:flutter/material.dart';
import 'package:rtg_project2/widgets/day_month.dart';
import 'package:rtg_project2/widgets/grid_habits.dart';

class HomeTab extends StatefulWidget {
  final List<Map<String, dynamic>> habits;
  final Function(int) onComplete;
  final Function(int) onDelete;

  const HomeTab({
    super.key,
    required this.habits,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Good Morning,',
                        style: TextStyle(
                          fontFamily: 'obviously',
                          fontSize: 26.0,
                        ),
                      ),
                      Spacer(),
                      Icon(size: 38.0, Icons.notifications_active_outlined),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Temi",
                        style: TextStyle(
                          fontFamily: 'Obviously',
                          fontSize: 38.0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25.0),
                  DayMonth(),
                  SizedBox(height: 25.0),
                  GridHabits(
                    habitLists: widget.habits,
                    onComplete: widget.onComplete,
                    onDelete: widget.onDelete,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
