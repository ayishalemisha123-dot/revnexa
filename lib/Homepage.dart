
import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/prediction_result.dart';
import 'package:revnexa_flutter_app/profile.dart';
import 'package:revnexa_flutter_app/review_analysis.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedFilter = 0;
  int selectedIndex = 0;

  final List<String> filters = [
    'All (4)',
    'Genuine',
    'Suspicious',
    'Fake'
  ];

  final List<Map<String, dynamic>> reviews = [
    {
      'name': 'Boat Airdopes 141 TWS Earbuds',
      'date': 'Today, 10:42 AM',
      'rating': '89%',
      'review':
          '"Best product in the entire universe!! 100% must buy right now amazing quality wow!!"',
      'status': 'Potentially Fake',
      'type': 'Fake',
    },
    {
      'name': 'Sony WH-1000XM5 Headphones',
      'date': 'Yesterday, 6:15 PM',
      'rating': '93%',
      'review':
          '"ANC blocks train noise well, though earcups get warm after 90 minutes of wear."',
      'status': 'Potentially Genuine',
      'type': 'Genuine',
    },
    {
      'name': 'Philips Air Fryer HD9200',
      'date': 'Dec 7, 2:30 PM',
      'rating': '72%',
      'review':
          '"Received free sample for honest feedback. Works fast and looks sleek on counter."',
      'status': 'Suspicious Review',
      'type': 'Suspicious',
    },
    {
      'name': 'Anker PowerCore 20K',
      'date': 'Dec 6, 9:10 AM',
      'rating': '91%',
      'review':
          '"Charges my laptop twice on flights without overheating. Slightly heavy in pocket."',
      'status': 'Potentially Genuine',
      'type': 'Genuine',
    },
  ];

  List<Map<String, dynamic>> get filteredReviews {
    if (selectedFilter == 0) {
      return reviews;
    }

    String filter = filters[selectedFilter];

    if (filter == 'Fake') {
      return reviews.where((r) => r['type'] == 'Fake').toList();
    }

    return reviews.where((r) => r['type'] == filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),

      body: IndexedStack(
        index: selectedIndex,
        children: [

          // HOME PAGE

          SafeArea(
            child: Column(
              children: [

                // HEADER

                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 9),

                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: Color(0xFFE5E9E8),
                      ),
                    ),
                  ),

                  child: Row(
                    children: [

                      Container(
                        height: 34,
                        width: 34,
                        decoration: const BoxDecoration(
                          color: Color(0xFF087F75),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.shield_outlined,
                          color: Colors.white,
                          size: 23,
                        ),
                      ),

                      const SizedBox(width: 8),

                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Revnexa',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            'Review Trust AI',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      const CircleAvatar(
                        radius: 13,
                        backgroundColor: Color(0xFFF0F3F2),
                        child: Text(
                          'AM',
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // HOME CONTENT

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          'Check before you buy',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Georgia',
                          ),
                        ),

                        const SizedBox(height: 3),

                        const Text(
                          'Paste any product review to inspect AI\n'
                          'authenticity signals.',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // SEARCH BAR

                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Search product or recent checks...',
                            hintStyle: const TextStyle(fontSize: 11),

                            prefixIcon: const Icon(
                              Icons.search,
                              size: 17,
                            ),

                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 8),

                            filled: true,
                            fillColor: Colors.white,

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: const BorderSide(
                                color: Color(0xFFD9E0DE),
                              ),
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: const BorderSide(
                                color: Color(0xFFD9E0DE),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // STATISTICS

                        Row(
                          children: [

                            statCard('Scanned', '42', Colors.black),

                            const SizedBox(width: 5),

                            statCard(
                              'Genuine',
                              '28',
                              const Color(0xFF087F75),
                            ),

                            const SizedBox(width: 5),

                            statCard('Flagged', '14', Colors.red),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // RECENT CHECKS

                        Row(
                          children: [

                            const Text(
                              'Recent Checks',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Georgia',
                              ),
                            ),

                            const Spacer(),

                            TextButton(
                              onPressed: () {
                                setState(() {
                                  selectedIndex = 2;
                                });
                              },
                              child: const Text(
                                'View all',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF087F75),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // FILTER BUTTONS

                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,

                          child: Row(
                            children: List.generate(
                              filters.length,
                              (index) {

                                bool isSelected =
                                    selectedFilter == index;

                                return Padding(
                                  padding: const EdgeInsets.only(right: 6),

                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedFilter = index;
                                      });
                                    },

                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),

                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xFF087F75)
                                            : const Color(0xFFF1F4F3),

                                        borderRadius:
                                            BorderRadius.circular(20),

                                        border: Border.all(
                                          color: isSelected
                                              ? const Color(0xFF087F75)
                                              : const Color(0xFFD9E0DE),
                                        ),
                                      ),

                                      child: Text(
                                        filters[index],

                                        style: TextStyle(
                                          fontSize: 10,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 9),

                        // REVIEW CARDS

                        ...filteredReviews.map((review) {
                          return reviewCard(review);
                        }),

                        const SizedBox(height: 10),

                        // ANALYZE BUTTON

                        Align(
                          alignment: Alignment.centerRight,

                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                selectedIndex = 1;
                              });
                            },

                            icon: const Icon(
                              Icons.document_scanner_outlined,
                              size: 16,
                            ),

                            label: const Text(
                              'Analyze Review',
                              style: TextStyle(fontSize: 11),
                            ),

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF087F75),
                              foregroundColor: Colors.white,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 11,
                              ),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ANALYZE PAGE

         ReviewAnalysisHomePage(),

          // HISTORY PAGE

       PredictionResultApp(),
          // PROFILE PAGE

       ProfilePage()
        ],
      ),

      // BOTTOM NAVIGATION

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        selectedItemColor: const Color(0xFF087F75),

        unselectedItemColor: Colors.black54,

        selectedFontSize: 10,
        unselectedFontSize: 10,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.document_scanner_outlined),
            label: 'Analyze',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // STATISTICS CARD

  Widget statCard(String title, String value, Color color) {

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 9,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: const Color(0xFFDCE3E1),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 9,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // REVIEW CARD

  Widget reviewCard(Map<String, dynamic> review) {

    Color statusColor;
    Color backgroundColor;

    if (review['type'] == 'Fake') {
      statusColor = Colors.red.shade900;
      backgroundColor = const Color(0xFFFCE5E3);
    }

    else if (review['type'] == 'Genuine') {
      statusColor = const Color(0xFF087F75);
      backgroundColor = const Color(0xFFDDF4EF);
    }

    else {
      statusColor = Colors.brown;
      backgroundColor = const Color(0xFFFFF0D8);
    }

    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 8),

      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),

        border: Border.all(
          color: const Color(0xFFDCE3E1),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Expanded(
                child: Text(
                  review['name'],

                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(
                review['rating'],

                style: TextStyle(
                  fontSize: 10,
                  color: statusColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            review['date'],

            style: const TextStyle(
              fontSize: 9,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            review['review'],

            style: const TextStyle(
              fontSize: 10,
              height: 1.4,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 7),

          Row(
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),

                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    Icon(
                      Icons.verified_user_outlined,
                      size: 10,
                      color: statusColor,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      review['status'],

                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              const Icon(
                Icons.chevron_right,
                size: 16,
                color: Colors.black54,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


// ANALYZE PAGE

