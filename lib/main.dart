import 'package:flutter/material.dart';

void main() {
  runApp(const CampusEventApp());
}

class CampusEventApp extends StatelessWidget {
  const CampusEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Event Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'CustomCampusFont',
      ),
      home: const MainScreen(),
    );
  }
}

// --- DATA MODEL ---
// Represents all required data points for an event.
class Event {
  final String id;
  final String title;
  final String category;
  final DateTime dateTime;
  final String venue;
  final String description;
  final String imagePath;
  final int totalCapacity;
  int availablePlaces;
  bool isFavorite;
  bool isJoined;

  Event({
    required this.id,
    required this.title,
    required this.category,
    required this.dateTime,
    required this.venue,
    required this.description,
    required this.imagePath,
    required this.totalCapacity,
    required this.availablePlaces,
    this.isFavorite = false,
    this.isJoined = false,
  });
}

// --- MAIN STATEFUL WIDGET ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  final List<Event> globalEvents = [
    Event(
      id: '1',
      title: 'Ai Agent Bootcamp',
      category: 'Technology',
      dateTime: DateTime(2026, 11, 10, 14, 0),
      venue: 'Computer Engineering Lab 1',
      description: 'Hands-on experience on Ai agents architectures.',
      imagePath: 'assets/images/tech.jpg',
      totalCapacity: 30,
      availablePlaces: 10,
    ),
    Event(
      id: '2',
      title: 'Hackathon: Generative Ai',
      category: 'Technology',
      dateTime: DateTime(2026, 11, 15, 9, 0),
      venue: 'Main Campus Innovation Hub',
      description: 'A 24-hour hackathon focused on AI solutions.',
      imagePath: 'assets/images/tech.jpg',
      totalCapacity: 50,
      availablePlaces: 1,
    ),
    Event(
      id: '3',
      title: 'Campus Winter Concert',
      category: 'Arts',
      dateTime: DateTime(2026, 12, 05, 19, 30),
      venue: 'University Grand Auditorium',
      description: 'End of year celebration featuring local student bands.',
      imagePath: 'assets/images/arts.jpg',
      totalCapacity: 200,
      availablePlaces: 0,
    ),
    Event(
      id: '4',
      title: 'Photography Walk',
      category: 'Arts',
      dateTime: DateTime(2026, 11, 12, 10, 0),
      venue: 'School of Foreign Languages Main Hall',
      description: 'Explore and capture the natural beauty of the campus.',
      imagePath: 'assets/images/arts.jpg',
      totalCapacity: 25,
      availablePlaces: 5,
    ),
    Event(
      id: '5',
      title: 'Inter-faculty Basketball Final',
      category: 'Sports',
      dateTime: DateTime(2026, 11, 20, 18, 0),
      venue: 'Indoor Sports Arena',
      description: 'Come support your faculty in the championship game.',
      imagePath: 'assets/images/sports.jpg',
      totalCapacity: 150,
      availablePlaces: 40,
    ),
    Event(
      id: '6',
      title: 'Morning Run Club',
      category: 'Sports',
      dateTime: DateTime(2026, 11, 01, 7, 0),
      venue: 'Stadium Track',
      description: 'Start your day with a guided 5k run around campus.',
      imagePath: 'assets/images/sports.jpg',
      totalCapacity: 40,
      availablePlaces: 20,
    ),
  ];

  String searchQuery = '';
  String selectedCategory = 'All';
  int currentTabIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<String> categories = ['All', 'Technology', 'Arts', 'Sports'];

  // Applies search and category filters dynamically
  List<Event> getFilteredEvents() {
    List<Event> filtered = globalEvents.where((e) {
      final matchesCategory = selectedCategory == 'All' || e.category == selectedCategory;
      final matchesSearch = e.title.toLowerCase().contains(searchQuery.toLowerCase().trim());
      return matchesCategory && matchesSearch;
    }).toList();

    if (currentTabIndex == 1) {
      filtered = filtered.where((e) => e.isFavorite).toList();
    } else if (currentTabIndex == 2) {
      filtered = filtered.where((e) => e.isJoined).toList();
    }
    return filtered;
  }

  void _onFavoriteToggled(Event event) {
    setState(() {
      event.isFavorite = !event.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredEvents = getFilteredEvents();
    final totalJoined = globalEvents.where((e) => e.isJoined).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Event Explorer'),
      ),
      // The same search/filter settings apply across all tabs[cite: 1]
      body: Column(
        children: [
          // Search and Filter Header
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => searchQuery = value),
                        decoration: InputDecoration(
                          hintText: 'Search events...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchQuery.isNotEmpty
                              ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => searchQuery = '');
                            },
                          )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((cat) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: selectedCategory == cat,
                          onSelected: (selected) {
                            if (selected) setState(() => selectedCategory = cat);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 4),
                // Displaying number of matching events and total joined
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filteredEvents.length} events found',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                    if (currentTabIndex == 2)
                      Text(
                        'Total Joined: $totalJoined',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          // Event List using Expanded
          Expanded(
            child: filteredEvents.isEmpty
                ? Center(
              child: Text(
                _getEmptyStateMessage(),
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            )
                : ListView.builder(
              itemCount: filteredEvents.length,
              itemBuilder: (context, index) {
                return EventCard(
                  event: filteredEvents[index],
                  onFavoriteToggle: () => _onFavoriteToggled(filteredEvents[index]),
                  onTap: () async {
                    // Await details screen to trigger setState and refresh upon return
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EventDetailsScreen(event: filteredEvents[index]),
                      ),
                    );
                    setState(() {});
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTabIndex,
        onTap: (index) => setState(() => currentTabIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available), label: 'My Events'),
        ],
      ),
    );
  }

  String _getEmptyStateMessage() {
    if (searchQuery.isNotEmpty || selectedCategory != 'All') {
      return 'No events match your current search and filter settings.';
    }
    if (currentTabIndex == 1) return 'You have not favorited any events yet.';
    if (currentTabIndex == 2) return 'You have not joined any events yet.';
    return 'No events available.';
  }
}


class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const EventCard({
    super.key,
    required this.event,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                color: Colors.grey[300],
                child: Image.asset(
                  event.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text('${event.category} • ${event.venue}', style: const TextStyle(color: Colors.grey)),
                    Text(
                      '${event.dateTime.day}/${event.dateTime.month}/${event.dateTime.year} - ${event.dateTime.hour}:${event.dateTime.minute.toString().padLeft(2, '0')}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.availablePlaces == 0 ? 'Full' : '${event.availablePlaces} places left',
                      style: TextStyle(
                        color: event.availablePlaces == 0 ? Colors.red : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  event.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: event.isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: onFavoriteToggle,
              )
            ],
          ),
        ),
      ),
    );
  }
}

// --- DETAILS SCREEN (STATEFUL WIDGET) ---
class EventDetailsScreen extends StatefulWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {

  Future<void> _handleParticipation() async {
    final event = widget.event;

    // Cancellation Flow
    if (event.isJoined) {
      bool? confirm = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Cancel Participation'),
          content: Text('Are you sure you want to cancel your spot for ${event.title}?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('No')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Yes')),
          ],
        ),
      );

      if (confirm == true) {
        setState(() {
          event.isJoined = false;
          event.availablePlaces++;
        });
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Participation cancelled.')));
      }
    }
    // Join Flow
    else {
      bool? confirm = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Join Event'),
          content: Text('Event: ${event.title}\nDate: ${event.dateTime}\nVenue: ${event.venue}\n\nDo you want to join?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('No')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Yes')),
          ],
        ),
      );

      if (confirm == true && event.availablePlaces > 0) {
        setState(() {
          event.isJoined = true;
          event.availablePlaces--;
        });
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Successfully joined!')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        actions: [
          IconButton(
            icon: Icon(
              event.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: event.isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                event.isFavorite = !event.isFavorite;
              });
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Double-tap Image Viewer Implementation[cite: 1]
            GestureDetector(
              onDoubleTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ImageViewerScreen(imagePath: event.imagePath)),
                );
              },
              child: Container(
                height: 250,
                color: Colors.grey[300],
                child: Image.asset(
                  event.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(child: Text('Double-tap to view enlarged (Placeholder)')),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Category: ${event.category}'),
                  Text('Date: ${event.dateTime}'),
                  Text('Venue: ${event.venue}'),
                  const SizedBox(height: 16),
                  Text('Capacity: ${event.totalCapacity} | Available: ${event.availablePlaces}'),
                  const SizedBox(height: 16),
                  const Text('Description:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(event.description),
                  const SizedBox(height: 32),
                  // Participation Button Logic
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (!event.isJoined && event.availablePlaces == 0) ? null : _handleParticipation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: event.isJoined ? Colors.red : Colors.blue,
                      ),
                      child: Text(
                        event.isJoined
                            ? 'Cancel Participation'
                            : (event.availablePlaces == 0 ? 'Event Full' : 'Join Event'),
                        style: const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- ENLARGED IMAGE SCREEN ---
class ImageViewerScreen extends StatelessWidget {
  final String imagePath;

  const ImageViewerScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.white, size: 100),
        ),
      ),
    );
  }
}