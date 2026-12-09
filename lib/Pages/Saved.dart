import 'package:flutter/material.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  int selectedTab = 0;
  int selectedStatus = 0;

  final List<Map<String, dynamic>> articles = [
    {
      "title": "Mastering State Management",
      "author": "Jenny W.",
      "date": "20-Feb 2024",
      "icon": Icons.architecture,
      "color": Color(0xffA8C5D5),
    },
    {
      "title": "Mastering State Management - Delletae Delete",
      "author": "Jenny W.",
      "date": "20-Oct 2024",
      "icon": Icons.phone_android,
      "color": Color(0xff354B60),
    },
    {
      "title": "Mastering State Management",
      "author": "Jenny W.",
      "date": "29 Mar 2021",
      "icon": Icons.architecture,
      "color": Color(0xffA8C5D5),
    },
    {
      "title": "Mastering State Alt Bookmark",
      "author": "John Villtars",
      "date": "15 May 2022",
      "icon": Icons.grid_view,
      "color": Color(0xff354B60),
    },
    {
      "title": "Mastering State Alt Bookmark",
      "author": "John Villtars",
      "date": "15 May 2022",
      "icon": Icons.grid_goldenratio,
      "color": Color(0xff0169cc),
    },
    {
      "title": "Mastering State Alt Bookmark",
      "author": "John Villtars",
      "date": "15 May 2022",
      "icon": Icons.grid_view_rounded,
      "color": Color(0xffee0d70),
    },
  ];

  void deleteArticle(int index) {
    setState(() {
      articles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 15),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xffE9EAF0),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = 0;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: selectedTab == 0
                              ? const Color(0xff5656D8)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          "Saved",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selectedTab == 0
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = 1;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: selectedTab == 1
                              ? const Color(0xff5656D8)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          "Reading History",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selectedTab == 1
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedStatus = 0;
                    });
                  },
                  child: Text(
                    "ACTIVE",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: selectedStatus == 0
                          ? Colors.black
                          : Colors.grey,
                    ),
                  ),
                ),

                const SizedBox(width: 30),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedStatus = 1;
                    });
                  },
                  child: Text(
                    "INACTIVE",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: selectedStatus == 1
                          ? Colors.black
                          : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: articles.length,

                itemBuilder: (context, index) {
                  final article = articles[index];
                  return Dismissible(
                    key: ObjectKey(article),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
                      ),
                    ),

                    onDismissed: (_) {
                      setState(() {
                        articles.remove(article);
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: Row(
                        children: [
                          Container(
                            width: 85,
                            height: 85,
                            decoration: BoxDecoration(
                              color: article["color"],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              article["icon"],
                              size: 45,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  article["title"],
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Row(
                                  children: [
                                    const CircleAvatar(
                                      radius: 9,
                                      child: Icon(
                                        Icons.person,
                                        size: 12,
                                      ),
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      article["author"],
                                      style: const TextStyle(fontSize: 10),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  article["date"],
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            articles.clear();
          });
        },
        backgroundColor: Colors.redAccent,
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),

    );
  }
}