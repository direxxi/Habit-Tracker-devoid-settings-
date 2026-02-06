import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rtg_project2/widgets/grid_icons.dart';
import 'package:rtg_project2/widgets/home_tab.dart';
import 'package:rtg_project2/widgets/settings_tab.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<IconData> icons = [
    Icons.fitness_center,
    Icons.book,
    Icons.bedtime,
    Icons.water_drop,
    Icons.restaurant,
    Icons.directions_run,
    Icons.music_note,
    Icons.self_improvement,
    Icons.coffee,
    Icons.psychology,
    Icons.favorite,
    Icons.lightbulb,
    Icons.brush,
    Icons.local_cafe,
    Icons.pets,
    Icons.emoji_events,
  ];

  Map<String, dynamic> habitToSaveable(Map<String, dynamic> habit) {
    return {
      'name': habit['name'],
      'description': habit['description'],
      'frequency': habit['frequency'],
      'duration': habit['duration'],
      'icon': habit['icon'].codePoint, // IconData → int
      'color': habit['color'].value, // Color → int
      'completedDates': habit['completedDates'],
    };
  }

  Map<String, dynamic> saveableToHabit(Map<String, dynamic> saved) {
    return {
      'name': saved['name'],
      'description': saved['description'],
      'frequency': saved['frequency'],
      'duration': saved['duration'],
      'icon': IconData(
        saved['icon'],
        fontFamily: 'MaterialIcons',
      ), // int → IconData
      'color': Color(saved['color']), // int → Color
      'completedDates': saved['completedDates'] ?? [],
    };
  }

  List<Map<String, dynamic>> habitList = [];
  @override
  void initState() {
    super.initState();

    var box = Hive.box('habitsBox');
    var savedHabits = box.get('savedHabits');

    if (savedHabits != null) {
      setState(() {
        habitList =
            (savedHabits as List).map((saved) {
              return saveableToHabit(Map<String, dynamic>.from(saved));
            }).toList();
      });
    }
  }

  void saveHabits() {
    var box = Hive.box('habitsBox');

    List<Map<String, dynamic>> saveableHabits =
        habitList.map((habit) {
          return habitToSaveable(habit);
        }).toList();

    box.put('savedHabits', saveableHabits);
  }

  int _selectedIndex = 0;

  Widget _getTab() {
    if (_selectedIndex == 0) {
      return HomeTab(
        habits: habitList,
        onComplete: markHabitComplete,
        onDelete: deleteHabit,
      );
    } else if (_selectedIndex == 1) {
      return SettingsTab();
    } else {
      return HomeTab(
        habits: habitList,
        onComplete: markHabitComplete,
        onDelete: deleteHabit,
      );
    }
  }

  void addHabit(Map<String, dynamic> newHabit) {
    setState(() {
      habitList.add(newHabit);
    });
    saveHabits();
  }

  void deleteHabit(int habitIndex) {
    setState(() {
      habitList.removeAt(habitIndex);
    });
    saveHabits();
  }

  int? selectedIconIndex;
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  String? selectedFrequency;
  String? selectedDuration;

  void selectIcon(int iconSelecter) {
    setState(() {
      selectedIconIndex = iconSelecter;
    });
  }

  List<Color> cardColor = [
    Color(0xFF4e55e0),
    Color(0xFFb8ebc6),
    Color(0xFFf7c6d3),
    Color(0xFFfc8fc6),
    Color(0xffdd2dda),
  ];

  void markHabitComplete(int habitIndex) {
    setState(() {
      String today = DateTime.now().toString().split(' ')[0];

      List completedDates = habitList[habitIndex]['completedDates'] ?? [];

      if (!completedDates.contains(today)) {
        completedDates.add(today);
        habitList[habitIndex]['completedDates'] = completedDates;
      }
    });
    saveHabits();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getTab(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff4e55e0),
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, setState) {
                  return SizedBox(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.98,
                    child: Column(
                      children: [
                        SizedBox(height: 15.0),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(Icons.cancel_rounded),
                            ),
                            SizedBox(width: 35.0),
                            Text(
                              "Let's start a new habit",
                              style: TextStyle(
                                fontFamily: 'obviously',
                                fontSize: 20.0,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: nameController,
                            maxLength: 25,
                            decoration: InputDecoration(
                              label: Text('Habit Name'),
                              hintText:
                                  'Type the habit name(max 25 characters)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10.0),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: descriptionController,
                            decoration: InputDecoration(
                              label: Text('Description'),
                              hintText: 'Describe the habit',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10.0),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DropdownButtonFormField<String>(
                            value: selectedFrequency,
                            decoration: InputDecoration(
                              label: Text("Intervals"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),

                            items: [
                              DropdownMenuItem(
                                value: 'Daily',
                                child: Text("Daily"),
                              ),

                              DropdownMenuItem(
                                value: 'Weekly',
                                child: Text('Weekly'),
                              ),
                              DropdownMenuItem(
                                value: 'Monthly',
                                child: Text('Monthly'),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                selectedFrequency = value;
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: DropdownButtonFormField<String>(
                            value: selectedDuration,
                            decoration: InputDecoration(
                              label: Text("Duration"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                            ),

                            items: [
                              DropdownMenuItem(
                                value: '15minutes',
                                child: Text("15minutes"),
                              ),

                              DropdownMenuItem(
                                value: '30minutes',
                                child: Text('30minutes'),
                              ),
                              DropdownMenuItem(
                                value: '45minutes',
                                child: Text('45minutes'),
                              ),
                              DropdownMenuItem(
                                value: '1hour',
                                child: Text('1hour'),
                              ),
                              DropdownMenuItem(
                                value: '1hr 15min',
                                child: Text('1hr 15min'),
                              ),
                              DropdownMenuItem(
                                value: '1hr 30min',
                                child: Text('1hr 30min'),
                              ),
                              DropdownMenuItem(
                                value: '2hours',
                                child: Text('2hours'),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                selectedDuration = value;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: 5.0),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GridIcons(
                            selectedIconIndex: selectedIconIndex,
                            onIconSelected: (index) {
                              setState(() {
                                selectedIconIndex = index;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              padding: WidgetStatePropertyAll(
                                EdgeInsets.all(15.0),
                              ),
                              backgroundColor: WidgetStatePropertyAll(
                                Color(0xff4e55e0),
                              ),
                            ),
                            onPressed: () {
                              String name = nameController.text;
                              String description = descriptionController.text;

                              int habitPos = habitList.length;
                              Color habitColor = cardColor[habitPos % 5];
                              Map<String, dynamic> newHabit = {
                                'name': name,
                                'description': description,
                                'frequency': selectedFrequency,
                                'duration': selectedDuration,
                                'icon': icons[selectedIconIndex!],
                                'color': habitColor,
                                'completedDates': [],
                              };
                              addHabit(newHabit);
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Submit',
                              style: TextStyle(color: Colors.white),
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
        child: Icon(color: Colors.white, Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xff4e55e0),
        unselectedItemColor: Color(0xfffc8fc6),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
          BottomNavigationBarItem(
            label: "Settings",
            icon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
