import 'package:flutter/material.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search...",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_list),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                "Trending Tags",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 35,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _Tag(text: "#UIUX"),
                    _Tag(text: "#Dart"),
                    _Tag(text: "#Minimalism"),
                    _Tag(text: "#Flutter"),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Top Writers",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),
              SizedBox(
                height: 85,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _Writer(name: "Jenny W.", color: Colors.pink),
                    _Writer(name: "Janaeh", color: Colors.brown),
                    _Writer(name: "Saved", color: Colors.indigo),
                    _Writer(name: "Asyuter", color: Colors.blueGrey),
                    _Writer(name: "Rian", color: Colors.orange),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "GridView.builder",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final titles = [
                    "Mobile Architecture",
                    "GridView Collection",
                    "UI Design",
                    "Flutter Basics",
                    "App Development",
                    "Technology",
                  ];

                  final articles = [
                    "12 Articles",
                    "22 Articles",
                    "15 Articles",
                    "18 Articles",
                    "10 Articles",
                    "30 Articles",
                  ];

                  final icons = [
                    Icons.phone_android,
                    Icons.grid_view,
                    Icons.design_services,
                    Icons.code,
                    Icons.apps,
                    Icons.computer,
                  ];

                  final colors = [
                    const Color(0xff000000),
                    const Color(0xff000000),
                    const Color(0xff000000),
                    const Color(0xff000000),
                    const Color(0xff000000),
                    const Color(0xff000000),
                  ];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: colors[index],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            icons[index],
                            size: 55,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 7),

                      Text(
                        titles[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        articles[index],
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),

    );
  }
}
class _Tag extends StatelessWidget {
  final String text;
  const _Tag({required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: const Color(0xff5656D8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
class _Writer extends StatelessWidget {
  final String name;
  final Color color;

  const _Writer({
    required this.name,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 17),
      child: Column(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color,
            child: const Icon(
              Icons.person,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            name,
            style: const TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}