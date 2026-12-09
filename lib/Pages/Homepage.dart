import 'package:company/Pages/Explor.dart';
import 'package:company/Pages/Saved.dart';
import 'package:company/Pages/inPage.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategory = 0;
  int selectedPage = 0;
  final List<String> categories = [
    'Flutter',
    'Design',
    'AI',
    'Tech',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Good morning, Reader',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xffE0E0E0),
                    child: Icon(Icons.person, color: Colors.black54),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                'SliverAppBar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text(
                    'ACTIVE',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(width: 25),
                  Text(
                    'iNACTIVE',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 38,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedCategory == index;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(categories[index]),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = index;
                          });
                        },
                        selectedColor: const Color(0xff5656D8),
                        backgroundColor: const Color(0xffE9EAF0),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontSize: 12,
                        ),
                        showCheckmark: false,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Featured Articles',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                height: 210,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xffA8C5D5),
                      Color(0xff354B60),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ArticlePage(),
                      ),
                    );
                  },

                  child: Container(
                    height: 210,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Stack(
                      children: [
                            const Center(
                              child: Icon(
                                Icons.architecture,
                                size: 100,
                                color: Colors.white54,
                              ),
                            ),
                            Positioned(
                              left: 15,
                              bottom: 15,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white70,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'Flutter',
                                      style: TextStyle(fontSize: 11),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Mastering State Management',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 11,
                                        child: Icon(Icons.person, size: 14),
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        'jenny autumn',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                        ),
                                      ),
                                      SizedBox(width: 55),
                                      Text(
                                        '4 min read',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                      ],
                    ),
                  ),
                )
              ),

              const SizedBox(height: 25),
              const Text(
                'Latest Articles',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              articleItem(
                title: 'Mastering State Management',
                author: 'Jenny Autumn',
                time: '20 Feb 2024',
                icon: Icons.architecture,
              ),
              const SizedBox(height: 15),
              articleItem(
                title: 'Latest Articles',
                author: 'Jenny Autumn',
                time: '18 Feb 2024',
                icon: Icons.phone_android,
              ),

              const SizedBox(height: 15),

              articleItem(
                title: 'Flutter Development Guide',
                author: 'John Smith',
                time: '15 Feb 2024',
                icon: Icons.code,
              ),
            ],
          ),
        ),
      ),

     
    );
  }
  Widget articleItem({
    required String title,
    required String author,
    required String time,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          width: 85,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xffDCE5EA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 40,
            color: const Color(0xff607D8B),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                author,
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(height: 5),
              Text(
                time,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),

        const Icon(
          Icons.bookmark_border,
          color: Colors.grey,
        ),
      ],
    );
  }
}