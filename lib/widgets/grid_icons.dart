import 'package:flutter/material.dart';

class GridIcons extends StatefulWidget {
  final int? selectedIconIndex;
  final Function(int) onIconSelected;
  const GridIcons({
    super.key,
    required this.selectedIconIndex,
    required this.onIconSelected,
  });

  @override
  State<GridIcons> createState() => _GridIconsState();
}

class _GridIconsState extends State<GridIcons> {
  @override
  Widget build(BuildContext context) {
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

    List<Color> containerColors = [
      Color(0xFF4e55e0),
      Color(0xFFb8ebc6),
      Color(0xFFf7c6d3),
      Color(0xFFfc8fc6),
    ];

    return SizedBox(
      height: 450,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: 16,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              widget.onIconSelected(index);
            },
            child: Container(
              decoration: BoxDecoration(
                color: containerColors[index % 4],
                border:
                    widget.selectedIconIndex == index
                        ? Border.all(color: Colors.blue, width: 3)
                        : null,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icons[index],
                color: Colors.black, // Cycles through the 4 colors
                size: 32,
              ),
            ),
          );
        },
      ),
    );
  }
}
