import 'package:flutter/material.dart';
import 'package:jeevanconnect/src/config/presentation/whitespace.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../shared/presentation/widgets/status_card.dart';

class DeviceHome extends StatefulWidget {
  const DeviceHome({super.key});

  @override
  DeviceHomeState createState() => DeviceHomeState();
}

class DeviceHomeState extends State<DeviceHome> {
  bool isGridView = false; // To toggle between grid and list view

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        toolbarHeight: 60,
        title: Text(
          'Jeevan Devices',
          style: Theme.of(context)
              .textTheme
              .headlineLarge!
              .copyWith(fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: WhiteSpace.px30,
            child: IconButton(
              icon: const Icon(
                Icons.qr_code_rounded,
                size: 32,
                color: AppPalette.primary,
              ),
              onPressed: () {
                // Define action for this icon
              },
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.grey[100], // Adjust color as needed
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Device Statictics',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                StatusCard(
                  title: 'Total Devices',
                  value: '20',
                  bgColor: Colors.blue[100]!,
                  textColor: Colors.blue,
                ),
                StatusCard(
                  title: 'Active Devices',
                  value: '10',
                  bgColor: Colors.green[100]!,
                  textColor: Colors.green,
                ),
                StatusCard(
                  title: 'Idle Devices',
                  value: '8',
                  bgColor: Colors.orange[100]!,
                  textColor: Colors.orange,
                ),
                StatusCard(
                  title: 'In Service',
                  value: '2',
                  bgColor: Colors.red[100]!,
                  textColor: Colors.red,
                ),
              ],
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 20),
            Expanded(
              child: DeviceLayoutView(),
            ),
          ],
        ),
      ),
    );
  }

  // Method to build the list view of devices
  Widget buildListView() {
    return ListView(
      children: [
        const DeviceCard(),
        const SizedBox(height: 10),
        const DeviceCard(),
      ],
    );
  }

  // Method to build the grid view of devices
  Widget buildGridView() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: [
        const DeviceCard(),
        const DeviceCard(),
      ],
    );
  }
}

class ToggleButtonsRow extends StatelessWidget {
  const ToggleButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ToggleButton(label: 'Active', isSelected: true),
        ToggleButton(label: 'Idle', isSelected: false),
        ToggleButton(label: 'In Service', isSelected: false),
      ],
    );
  }
}

class ToggleButton extends StatelessWidget {
  final String label;
  final bool isSelected;

  const ToggleButton({
    super.key,
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontSize: 16,
        ),
      ),
    );
  }
}

class DeviceCard extends StatelessWidget {
  const DeviceCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Device Image and ID
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Device Image
              Container(
                width: 120,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  'assets/images/jeevanlite.png', // Add your device image here
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 16),
              // Device ID and Runtime
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JV Pro-064',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Runtime Section
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 20, color: Colors.blue[600]),
                        const SizedBox(width: 4),
                        Text(
                          'Runtime 1h',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blue[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '10:30am - 11:00am',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const SizedBox(height: 16),
          // View Device Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Handle view device
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppPalette.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'View device',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DeviceLayoutView extends StatefulWidget {
  const DeviceLayoutView({Key? key}) : super(key: key);

  @override
  State<DeviceLayoutView> createState() => _DeviceLayoutViewState();
}

class _DeviceLayoutViewState extends State<DeviceLayoutView> {
  bool isGridView = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Layout Toggle
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Devices',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              IconButton(
                icon: Icon(
                  Icons.grid_view,
                  color: isGridView ? Colors.blue : Colors.grey,
                ),
                onPressed: () => setState(() => isGridView = true),
              ),
              IconButton(
                icon: Icon(
                  Icons.view_list,
                  color: !isGridView ? Colors.blue : Colors.grey,
                ),
                onPressed: () => setState(() => isGridView = false),
              ),
            ],
          ),
        ),
        // Devices List/Grid
        Expanded(
          child: isGridView ? _buildGridView() : _buildListView(),
        ),
      ],
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: 10, // Replace with your actual device count
      itemBuilder: (context, index) {
        return DeviceGridCard();
      },
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10, // Replace with your actual device count
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: DeviceListCard(),
        );
      },
    );
  }
}

class DeviceGridCard extends StatelessWidget {
  const DeviceGridCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Device Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              height: 120,
              width: double.infinity,
              color: Colors.grey[100],
              child: Image.asset(
                'assets/images/jeevanlite.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Device ID
                Text(
                  'JV Pro-064',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[600],
                  ),
                ),
                const SizedBox(height: 4),
                // Runtime
                Row(
                  children: [
                    Icon(Icons.access_time, size: 16, color: Colors.blue[600]),
                    const SizedBox(width: 4),
                    Text(
                      '1h',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DeviceListCard extends StatelessWidget {
  const DeviceListCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          // Handle device selection
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Device Image
              Container(
                width: 100,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  'assets/images/jeevanlite.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 16),
              // Device Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JV Pro-064',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 16, color: Colors.blue[600]),
                        const SizedBox(width: 4),
                        Text(
                          'Runtime 1h',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blue[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
              // Action Buttons
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.phone, color: Colors.blue[600]),
                    onPressed: () {
                      // Handle phone call
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.message, color: Colors.blue[600]),
                    onPressed: () {
                      // Handle message
                    },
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
