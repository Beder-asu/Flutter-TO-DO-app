// // ignore_for_file: non_constant_identifier_names
import 'package:finalproject/progress_indicator_card.dart';
import 'package:finalproject/todo_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late Map<String, Map<String, bool>> toDos;
  int doneToDos = 0;
  int totalToDos = 0;
  int doneTasks = 0;
  int totalTasks = 0;

  void updatePercentages() {
    int _totalToDos = toDos.length;
    int _doneToDos = 0;
    int _totalTasks = 0;
    int _doneTasks = 0;
    for (var tasks in toDos.values) {
      int taskCount = tasks.length;
      int doneCount = tasks.values.where((v) => v).length;
      if (taskCount > 0 && doneCount == taskCount) {
        _doneToDos++;
      }
      _totalTasks += taskCount;
      _doneTasks += doneCount;
    }
    setState(() {
      totalToDos = _totalToDos;
      doneToDos = _doneToDos;
      totalTasks = _totalTasks;
      doneTasks = _doneTasks;
    });
  }

  @override
  void initState() {
    toDos = {
      'Grocery Shopping': {
        'Buy milk': false,
        'Buy eggs': false,
        'Buy bread': false,
      },
      'Workout': {'Push-ups': false, 'Jogging': false, 'Stretching': false},
      'Study': {
        'Read Flutter docs': false,
        'Practice Dart': false,
        'Build sample app': false,
      },
      'Travel': {
        'Book flights': false,
        'Pack luggage': false,
        'Check passport': false,
      },
      'Meeting': {
        'Prepare slides': false,
        'Send invites': false,
        'Book room': false,
      },
      'Birthday Party': {
        'Order cake': true,
        'Send invitations': true,
        'Decorate venue': true,
      },
      'Car Maintenance': {
        'Change oil': false,
        'Check tire pressure': false,
        'Wash car': false,
      },
      'Reading': {
        'Finish novel': false,
        'Read news': false,
        'Review notes': false,
      },
    };
    super.initState();
    updatePercentages();
  }

  final todoNameController = TextEditingController();
  final taskControllers = <TextEditingController>[];
  @override
  Widget build(BuildContext context) {
    var mQ = MediaQuery.of(context);

    return LayoutBuilder(
      builder: (context, BoxConstraints cons) {
        const breakPoint = 1000;
        bool wide = cons.maxWidth >= breakPoint;

        final appTheme = ThemeData(
          fontFamily: GoogleFonts.roboto().fontFamily,
          primaryColor: const Color(0xFF4283B5),
          scaffoldBackgroundColor: wide
              ? const Color.fromRGBO(255, 255, 255, 0.698)
              : Colors.white,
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
            body: Padding(
              padding: EdgeInsets.only(
                top: mQ.padding.top + 16,
                bottom: mQ.padding.bottom + 16,
                left: 16,
                right: 16,
              ),
              child: wide ? _wideView(wide) : _mobileView(wide),
            ),
            floatingActionButton: wide
                ? null
                : Builder(
                    builder: (context) {
                      return FloatingActionButton(
                        isExtended: true,
                        onPressed: () {
                          _showAddTodoSheet(context);
                        },

                        child: const Icon(Icons.add),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  Row _wideView(bool wide) {
    return Row(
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
                  ..._showHeader(),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ProgressIndicatorCard(
                            current: doneToDos,
                            total: totalToDos,
                            label: "Done To-Dos",
                          ),
                          SizedBox(width: 24),
                          ProgressIndicatorCard(
                            current: doneTasks,
                            total: totalTasks,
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
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          return ElevatedButton.icon(
                            onPressed: () {
                              _showAddTodoSheet(context);
                            },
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
                  itemCount: toDos.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2 / 1,
                  ),
                  itemBuilder: (context, index) {
                    final todoKey = toDos.keys.toList()[index];
                    final tasks = toDos[todoKey]!;
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TodoCard(
                          wide: wide,
                          toDo: todoKey,
                          taskMap: tasks,
                          onTaskChanged: (task, isChecked) {
                            setState(() {
                              tasks[task] = isChecked;
                            });
                            updatePercentages();
                          },
                          callback: () {
                            setState(() {
                              toDos.remove(todoKey);
                            });
                            updatePercentages();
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
    );
  }

  CustomScrollView _mobileView(bool wide) {
    return CustomScrollView(
      slivers: [
        ..._showHeader(),
        SliverToBoxAdapter(
          child: Text(
            "My To-Dos",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final todoKey = toDos.keys.toList()[index];
            final tasks = toDos[todoKey]!;
            return TodoCard(
              wide: wide,
              toDo: todoKey,
              taskMap: tasks,
              onTaskChanged: (task, isChecked) {
                setState(() {
                  tasks[task] = isChecked;
                });
                updatePercentages();
              },
              callback: () {
                setState(() {
                  toDos.remove(todoKey);
                });
                updatePercentages();
              },
            );
          }, childCount: toDos.length),
        ),
      ],
    );
  }

  SliverToBoxAdapter _buildPending() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromRGBO(181, 135, 66, 1),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: const Color.fromRGBO(146, 99, 28, 1),
                    radius: 20,
                    child: const Icon(
                      Icons.sync,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Pending",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "${totalTasks - doneTasks} Tasks",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildDone() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromRGBO(66, 181, 112, 1),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 12, 171, 76),
                    radius: 20,
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Done",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "$doneTasks Tasks",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _showHeader() {
    return [
      SliverAppBar(
        leading: CircleAvatar(
          radius: 15,
          foregroundImage: AssetImage("assets/business.png"),
          backgroundColor: Colors.transparent,
        ),
        titleSpacing: 2,
        title: Text(
          "To-Do",
          style: TextStyle(
            fontSize: 24,
            color: Color.fromRGBO(66, 131, 181, 1),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              CircleAvatar(
                foregroundColor: Colors.cyan,
                foregroundImage: NetworkImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9Tzb0eP11mw0D1_NWZI65H2acFX5kFiAW9w&s",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Good Morning, Ahmed",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "Have a nice day",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color.fromRGBO(66, 131, 181, 0.1),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  color: Color.fromRGBO(66, 131, 181, 1),
                  size: 30,
                ),
              ),
            ],
          ),
        ),
      ),
      _buildPending(),
      _buildDone(),
    ];
  }

  void _showAddTodoSheet(BuildContext context) {
    final todoNameController = TextEditingController();
    final taskControllers = <TextEditingController>[];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: todoNameController,
                    decoration: const InputDecoration(
                      labelText: "Todo Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...taskControllers.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextField(
                        controller: entry.value,
                        decoration: InputDecoration(
                          labelText: "Task ${entry.key + 1}",
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setModalState(() {
                        taskControllers.add(TextEditingController());
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add Task"),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      final todoName = todoNameController.text.trim();
                      if (todoName.isEmpty) return;
                      final tasks = <String, bool>{};
                      for (var c in taskControllers) {
                        if (c.text.trim().isNotEmpty) {
                          tasks[c.text.trim()] = false;
                        }
                      }
                      if (tasks.isEmpty) return;

                      setState(() {
                        toDos[todoName] = tasks;
                      });
                      updatePercentages();
                      Navigator.of(ctx).pop();
                    },
                    child: const Text("Add Todo"),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
