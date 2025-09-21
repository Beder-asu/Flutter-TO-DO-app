import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:finalproject/todo_card.dart';
import 'package:finalproject/progress_indicator_card.dart';
import 'package:finalproject/widgets/header_app_bar.dart';
import 'package:finalproject/widgets/header.dart';

class WideApp extends StatefulWidget {
  final Map<String, Map<String, bool>> toDos;
  final int doneToDos;
  final int totalToDos;
  final int doneTasks;
  final int totalTasks;
  final Function(String, Map<String, bool>) onTaskChanged;
  final Function(String) onDelete;
  final VoidCallback onAddTodo;

  const WideApp({
    Key? key,
    required this.toDos,
    required this.doneToDos,
    required this.totalToDos,
    required this.doneTasks,
    required this.totalTasks,
    required this.onTaskChanged,
    required this.onDelete,
    required this.onAddTodo,
  }) : super(key: key);

  @override
  State<WideApp> createState() => _WideAppState();
}

class _WideAppState extends State<WideApp> {
  @override
  Widget build(BuildContext context) {
    final appTheme = ThemeData(
      fontFamily: GoogleFonts.roboto().fontFamily,
      primaryColor: const Color(0xFF4283B5),
      scaffoldBackgroundColor: const Color.fromRGBO(255, 255, 255, 0.698),
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: const Color(0xFF4283B5),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(const Color(0xFF4283B5)),
          foregroundColor: WidgetStateProperty.all(Colors.white),
          textStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF4283B5),
        foregroundColor: Colors.white,
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF4283B5),
          fontFamily: GoogleFonts.roboto().fontFamily,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontFamily: GoogleFonts.roboto().fontFamily,
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        backgroundColor: appTheme.scaffoldBackgroundColor,
        body: Row(
          children: [
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(32),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      foregroundColor: Colors.cyan,
                                      foregroundImage: NetworkImage(
                                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9Tzb0eP11mw0D1_NWZI65H2acFX5kFiAW9w&s",
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Good Morning, Ahmed',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 18,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          'Have a nice day',
                                          style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              // No need for extra constraints anymore
                              Header(
                                icon1: Icons.sync,
                                label1: 'Pending',
                                counter1:
                                    '${widget.totalTasks - widget.doneTasks} Tasks',
                                color1: Color.fromRGBO(181, 135, 66, 1),
                                iconBgColor1: Color.fromRGBO(146, 99, 28, 1),
                                icon2: Icons.check,
                                label2: 'Done',
                                counter2: '${widget.doneTasks} Tasks',
                                color2: Color.fromRGBO(66, 181, 112, 1),
                                iconBgColor2: Color.fromARGB(255, 12, 171, 76),
                              ),
                            ],
                          ),
                        ),
                      ),
                      //TODO: Headers
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ProgressIndicatorCard(
                                current: widget.doneToDos,
                                total: widget.totalToDos,
                                label: "Done To-Dos",
                              ),
                              SizedBox(width: 24),
                              ProgressIndicatorCard(
                                current: widget.doneTasks,
                                total: widget.totalTasks,
                                label: "Done Tasks",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "My To-Dos",
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          Builder(
                            builder: (context) {
                              return ElevatedButton.icon(
                                onPressed: widget.onAddTodo,
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    Color.fromRGBO(66, 131, 181, 1),
                                  ),
                                ),
                                icon: Icon(Icons.add, color: Colors.white),
                                label: Text(
                                  "Add To-Do",
                                  style: TextStyle(color: Colors.white),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    SliverGrid.builder(
                      itemCount: widget.toDos.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2 / 1,
                      ),
                      itemBuilder: (context, index) {
                        final todoKey = widget.toDos.keys.toList()[index];
                        final tasks = widget.toDos[todoKey]!;
                        return SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TodoCard(
                              wide: true,
                              toDo: todoKey,
                              taskMap: tasks,
                              onTaskChanged: (task, isChecked) {
                                widget.onTaskChanged(todoKey, {
                                  ...tasks,
                                  task: isChecked,
                                });
                              },
                              callback: () {
                                widget.onDelete(todoKey);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
