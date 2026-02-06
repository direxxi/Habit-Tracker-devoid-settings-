import 'dart:async';

import 'package:flutter/material.dart';

class CardHabits extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int index;
  final Color cardColor;
  final String duration;
  final Function(int) onComplete;
  final Map<String, dynamic> habit;
  final Function(int) onDelete;

  Color getPreviousColor() {
    if (cardColor == Color(0xFF4e55e0)) {
      return Color(0xffffffff);
    } else {
      return Color(0xff000000);
    }
  }

  const CardHabits({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.index,
    required this.cardColor,
    required this.duration,
    required this.onComplete,
    required this.habit,
    required this.onDelete,
  });

  @override
  State<CardHabits> createState() => _CardHabitsState();
}

class _CardHabitsState extends State<CardHabits> {
  Duration getDurationFromString(String durationStr) {
    if (durationStr == '15minutes') {
      return Duration(minutes: 15);
    } else if (durationStr == '30minutes') {
      return Duration(minutes: 30);
    } else if (durationStr == '45minutes') {
      return Duration(minutes: 45);
    } else if (durationStr == '1hour') {
      return Duration(hours: 1);
    } else if (durationStr == '1hr 15min') {
      return Duration(hours: 1, minutes: 15);
    } else if (durationStr == '1hr 30min') {
      return Duration(hours: 1, minutes: 30);
    } else if (durationStr == '2hours') {
      return Duration(hours: 2);
    } else {
      return Duration(minutes: 30); // Default fallback
    }
  }

  bool isCompleted = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          builder: (context) {
            bool isRoutineStarted = false;
            bool isPaused = false;
            Timer? timer;
            Duration timeRemaining = getDurationFromString(widget.duration);

            void startTimer(StateSetter setState) {
              timer = Timer.periodic(Duration(seconds: 1), (timer) {
                setState(() {
                  if (timeRemaining.inSeconds > 0) {
                    timeRemaining = Duration(
                      seconds: timeRemaining.inSeconds - 1,
                    );
                  } else {
                    timer.cancel();
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text('Time\'s Up!'),
                          content: Text(
                            'Great job completing your ${widget.title} routine!',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: Text('Done'),
                            ),
                          ],
                        );
                      },
                    );
                  }
                });
              });
            }

            void pauseTimer() {
              timer?.cancel();
            }

            void resumeTimer(StateSetter setState) {
              setState(() {
                startTimer(setState);
              });
            }

            return StatefulBuilder(
              builder: (context, setState) {
                Duration habitDuration = getDurationFromString(widget.duration);
                return Container(
                  color: widget.cardColor,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.95,
                  child: Column(
                    children: [
                      SizedBox(height: 10.0),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.cancel_outlined),
                          ),
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontSize: 22.0,
                              fontFamily: 'obviously',
                            ),
                          ),
                          Icon(color: widget.cardColor, Icons.abc_outlined),
                        ],
                      ),
                      SizedBox(height: 100.0),
                      Container(
                        height: 170.0,
                        width: 170.0,
                        decoration: BoxDecoration(
                          border: Border.all(width: 4.0, color: Colors.black),
                          borderRadius: BorderRadius.circular(100.0),
                        ),
                        child: Icon(
                          color: widget.getPreviousColor(),
                          size: 100.0,
                          widget.icon,
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Text(
                        '${timeRemaining.inMinutes}:${(timeRemaining.inSeconds % 60).toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 48.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 30.0),
                      SizedBox(
                        child: Column(
                          children: [
                            Container(
                              width: 350.0,
                              height: 45.0,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.3),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Center(child: Text('Tip one')),
                            ),
                            SizedBox(height: 20.0),
                            Container(
                              width: 350.0,
                              height: 45.0,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.3),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Center(child: Text('Tip one')),
                            ),
                            SizedBox(height: 20.0),
                            Container(
                              width: 350.0,
                              height: 45.0,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.3),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Center(child: Text('Tip one')),
                            ),
                            SizedBox(height: 50.0),
                          ],
                        ),
                      ),
                      if (isRoutineStarted)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                  isPaused ? Colors.green : Colors.red,
                                ),
                                foregroundColor: WidgetStatePropertyAll(
                                  Colors.white,
                                ),
                              ),
                              onPressed: () {
                                if (isPaused) {
                                  setState(() {
                                    isPaused = false;
                                  });
                                  resumeTimer(setState);
                                } else {
                                  setState(() {
                                    isPaused = true;
                                  });
                                  pauseTimer();
                                }
                              },
                              child: Text(
                                isPaused ? 'Resume' : 'Pause',
                                style: TextStyle(fontFamily: 'obviously'),
                              ),
                            ),
                            SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: () {
                                widget.onComplete(widget.index);
                                isCompleted = true;
                                pauseTimer();
                                Navigator.pop(context);
                              },
                              child: Text(
                                'Complete',
                                style: TextStyle(fontFamily: 'obviously'),
                              ),
                            ),
                          ],
                        )
                      else
                        SizedBox(
                          width: 280.0,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                isRoutineStarted = true;
                                startTimer(setState);
                              });
                            },
                            child: Text(
                              "Start routine",
                              style: TextStyle(
                                fontFamily: 'obviously',
                                fontSize: 15.0,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.0),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(20.0),
          color: widget.cardColor,
        ),
        width: 250.0,
        height: 160.0,
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(widget.icon),
                  Spacer(),
                  Checkbox(
                    value: () {
                      String today = DateTime.now().toString().split(' ')[0];
                      List completedDates =
                          widget.habit['completedDates'] ?? [];
                      return completedDates.contains(today);
                    }(),
                    onChanged: (value) {
                      if (value == true) {
                        widget.onComplete(widget.index);
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
              SizedBox(height: 20.0),
              Text(
                widget.title,
                style: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  Text(widget.description, style: TextStyle(fontSize: 20.0)),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('Delete Habits'),
                            content: Text(
                              'Are you sure you want to delete this habit',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  widget.onDelete(widget.index);
                                  Navigator.pop(context);
                                },
                                child: Text('Delete'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.delete),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
