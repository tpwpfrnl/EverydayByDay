// Date: 2026-01-17
// Widget for the home page.
// Handles the user-facing screen.

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import 'counter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // // This widget is the root of your application.
  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     title: 'Flutter Demo',
  //     theme: ThemeData(
  //       // This is the theme of your application.
  //       //
  //       // TRY THIS: Try running your application with "flutter run". You'll see
  //       // the application has a purple toolbar. Then, without quitting the app,
  //       // try changing the seedColor in the colorScheme below to Colors.green
  //       // and then invoke "hot reload" (save your changes or press the "hot
  //       // reload" button in a Flutter-supported IDE, or press "r" if you used
  //       // the command line to start the app).
  //       //
  //       // Notice that the counter didn't reset back to zero; the application
  //       // state is not lost during the reload. To reset the state, use hot
  //       // restart instead.
  //       //
  //       // This works for code too, not just values: Most code changes can be
  //       // tested with just a hot reload.
  //       colorScheme: .fromSeed(seedColor: Colors.deepPurple),
  //     ),
  //     home: const MyHomePage(title: 'Flutter Demo Home Page'),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('에데데: Everyday by Day')),
        body: Center(child: CalendarPage()),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Text('메뉴')),
              ListTile(title: Text('Home')),
              ListTile(title: Text('Settings')),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

// class TextInputWidget1 extends StatefulWidget {
//   @override
//   _TextInputWidgetState createState() => _TextInputWidgetState();
// }

// class _TextInputWidgetState extends State<TextInputWidget1> {
//   String _text = '';

//   void _handleTextChanged(String newText) {
//     setState(() {
//       _text = newText;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: <Widget>[
//         TextField(
//           onChanged: _handleTextChanged,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(),
//             labelText: 'input text here',
//           ),
//         ),
//         SizedBox(height: 20),
//         Text('입력한 텍스트: $_text', style: Theme.of(context).textTheme.titleLarge),
//       ],
//     );
//   }
// }

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('일정 관리')),
      body: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) {
          return isSameDay(_selectedDay, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
          print("선택한 날짜: $selectedDay");
        },
        // onDaySelected: (selectedDay, focusedDay) {
        //   showDialog(
        //     context: context,
        //     builder: (_) => AlertDialog(
        //       title: Text('일정 추가'),
        //       content: TextField(
        //         decoration: InputDecoration(hintText: '일정을 입력하세요'),
        //       ),
        //     ),
        //   );
        // }
      ),
    );
  }
}
