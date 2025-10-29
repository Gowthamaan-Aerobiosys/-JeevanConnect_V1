import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../device/device.dart';
import '../../messages/presentation/messages.dart';
import 'home.dart';

class JCHome extends StatefulWidget {
  const JCHome({super.key});

  @override
  State<JCHome> createState() => _JCHomeState();
}

class _JCHomeState extends State<JCHome> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    DeviceHome(),
    Text(
      'Index 2: School',
      style: optionStyle,
    ),
    Text(
      'Index 2: School',
      style: optionStyle,
    ),
    ChatListScreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        landscapeLayout: BottomNavigationBarLandscapeLayout.linear,
        unselectedItemColor: AppPalette.grey,
        selectedItemColor: AppPalette.primary,
        iconSize: 18,
        selectedLabelStyle: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(fontWeight: FontWeight.w600, color: AppPalette.primary),
        unselectedLabelStyle: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(color: AppPalette.grey, fontWeight: FontWeight.w600),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: _selectedIndex == 0
                ? const Icon(Icons.home)
                : const Icon(Icons.arrow_circle_left_outlined),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital_outlined),
            label: 'Devices',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.medical_information_outlined),
            label: 'Patients',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.folder_special_rounded),
            label: 'Resources',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            label: 'Messages',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
