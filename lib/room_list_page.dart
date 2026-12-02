import 'package:flutter/material.dart';

class HotelRoom {
  final String id;
  final String name;
  final String type;
  final double pricePerNight;
  final String shortDesc;
  final String detailedDesc;
  final String bedInfo;
  final String sizeInfo;
  final List<String> facilities;
  final String imageUrl;
  bool isExpanded;

  HotelRoom({
    required this.id,
    required this.name,
    required this.type,
    required this.pricePerNight,
    required this.shortDesc,
    required this.detailedDesc,
    required this.bedInfo,
    required this.sizeInfo,
    required this.facilities,
    required this.imageUrl,
    this.isExpanded = false,
  });
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  // 1. Slider state: Max price preference
  double _maxPrice = 450.0;

  // 2. Radio Button state: Preferred room type
  String _selectedRoomType = 'All';
  final List<String> _roomTypes = ['All', 'Standard', 'Deluxe', 'Suite'];

  // 3. Checkbox state: Additional facilities
  final Map<String, bool> _selectedFacilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  // Room Catalog with Expansion Panel state
  final List<HotelRoom> _rooms = [
    HotelRoom(
      id: 'r1',
      name: 'Cozy Garden Standard Room',
      type: 'Standard',
      pricePerNight: 120.0,
      shortDesc: 'Bright modern room overlooking lush courtyard gardens.',
      detailedDesc:
          'Ideal for solo travelers or couples. Includes a work desk, rain shower, smart 50-inch TV, and complimentary high-speed wireless internet.',
      bedInfo: '1 Queen Bed',
      sizeInfo: '28 sqm',
      facilities: ['Wi-Fi', 'Parking'],
      imageUrl:
          'https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&w=900&q=80',
    ),
    HotelRoom(
      id: 'r2',
      name: 'Oceanfront Deluxe King',
      type: 'Deluxe',
      pricePerNight: 240.0,
      shortDesc: 'Private balcony with direct sunset views over the marina.',
      detailedDesc:
          'Spacious coastal retreat featuring floor-to-ceiling windows, espresso machine, daily buffet breakfast for two, and full access to the rooftop infinity pool.',
      bedInfo: '1 King Bed',
      sizeInfo: '42 sqm',
      facilities: ['Wi-Fi', 'Breakfast', 'Swimming Pool'],
      imageUrl:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=900&q=80',
    ),
    HotelRoom(
      id: 'r3',
      name: 'Royal Panoramic Suite',
      type: 'Suite',
      pricePerNight: 420.0,
      shortDesc: 'Separate living lounge, soaking tub, and VIP concierge.',
      detailedDesc:
          'Our signature luxury suite offering a separate dining & lounge area, marble bathroom with deep soaking tub, valet parking, gourmet breakfast, and private pool cabana access.',
      bedInfo: '1 Super King Bed + Sofa Lounge',
      sizeInfo: '76 sqm',
      facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      imageUrl:
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=80',
    ),
  ];

  List<HotelRoom> get _filteredRooms {
    final requiredFacilities = _selectedFacilities.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    return _rooms.where((room) {
      final matchesPrice = room.pricePerNight <= _maxPrice;
      final matchesType =
          _selectedRoomType == 'All' || room.type == _selectedRoomType;
      final matchesFacilities = requiredFacilities.every(
        (facility) => room.facilities.contains(facility),
      );
      return matchesPrice && matchesType && matchesFacilities;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredRooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(title: const Text('Rooms & Preferences')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FILTER CONTROLS CARD
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.tune_rounded,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Filter Your Stay',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),

                    // WIDGET: SLIDER (Room Price Preference)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Max Price / Night',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondary.withValues(
                              alpha: 0.2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '\$${_maxPrice.round()}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _maxPrice,
                      min: 100,
                      max: 500,
                      divisions: 8,
                      label: '\$${_maxPrice.round()}',
                      onChanged: (value) {
                        setState(() {
                          _maxPrice = value;
                        });
                      },
                    ),

                    const SizedBox(height: 8),

                    // WIDGET: RADIO BUTTONS (Room Type Selection)
                    const Text(
                      'Preferred Room Type',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Wrap(
                      spacing: 4,
                      children: _roomTypes.map((type) {
                        return SizedBox(
                          width: 155,
                          child: RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(type),
                            value: type,
                            groupValue: _selectedRoomType,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _selectedRoomType = value;
                                });
                              }
                            },
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 8),

                    // WIDGET: CHECKBOXES (Additional Facilities)
                    const Text(
                      'Required Facilities',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Wrap(
                      spacing: 4,
                      children: _selectedFacilities.keys.map((facility) {
                        return SizedBox(
                          width: 165,
                          child: CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(facility),
                            value: _selectedFacilities[facility],
                            onChanged: (checked) {
                              setState(() {
                                _selectedFacilities[facility] = checked ?? false;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text(
              'Available Rooms (${filteredRooms.length})',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),

            if (filteredRooms.isEmpty)
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 48,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'No rooms match your current filter preferences.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              // WIDGET: EXPANSION PANEL LIST (Expandable Room Details)
              ExpansionPanelList(
                elevation: 2,
                expandedHeaderPadding: const EdgeInsets.symmetric(vertical: 4),
                expansionCallback: (int index, bool isExpanded) {
                  setState(() {
                    filteredRooms[index].isExpanded = isExpanded;
                  });
                },
                children: filteredRooms.map<ExpansionPanel>((room) {
                  return ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: room.isExpanded,
                    headerBuilder: (BuildContext context, bool isExpanded) {
                      return Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                width: 84,
                                height: 84,
                                child: Image.network(
                                  room.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                    color: theme.colorScheme.primary.withValues(
                                      alpha: 0.15,
                                    ),
                                    child: Icon(
                                      Icons.bed_rounded,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primary
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      room.type.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    room.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    room.shortDesc,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '\$${room.pricePerNight.toStringAsFixed(0)} / night',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: theme.colorScheme.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    body: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          Text(
                            'Room Details & Amenities',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            room.detailedDesc,
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.king_bed_outlined, size: 18),
                              const SizedBox(width: 6),
                              Text(room.bedInfo),
                              const SizedBox(width: 18),
                              const Icon(Icons.square_foot_rounded, size: 18),
                              const SizedBox(width: 6),
                              Text(room.sizeInfo),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: room.facilities.map((facility) {
                              return Chip(
                                avatar: const Icon(
                                  Icons.check_circle_outline,
                                  size: 16,
                                ),
                                label: Text(
                                  facility,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                backgroundColor: theme.colorScheme.surface,
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Selected "${room.name}" (\$${room.pricePerNight.toStringAsFixed(0)}/night)',
                                  ),
                                ),
                              );
                            },
                            child: const Text('Select This Room'),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          }
        },
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bed_outlined),
            activeIcon: Icon(Icons.bed_rounded),
            label: 'Rooms & Suites',
          ),
        ],
      ),
    );
  }
}