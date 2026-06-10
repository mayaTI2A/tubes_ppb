import 'package:flutter/material.dart';

class SavedOutfitsScreen extends StatefulWidget {
  const SavedOutfitsScreen({super.key});

  @override
  State<SavedOutfitsScreen> createState() =>
      _SavedOutfitsScreenState();
}

class _SavedOutfitsScreenState
    extends State<SavedOutfitsScreen> {

  int selectedCategory = 0;

  final categories = [
    "All Looks",
    "Streetwear",
    "Minimal",
    "Y2K",
    "Techwear",
  ];

  final outfits = [
    {
      "title": "Berlin Core",
      "creator": "@lena_studio",
      "pink.jpeg":
          "https://picsum.photos/300/400?1",
    },
    {
      "title": "Soft Tailoring",
      "creator": "@noah_vogel",
      "hitam.jpeg":
          "https://picsum.photos/300/400?2",
    },
    {
      "title": "Cyber Cargo",
      "creator": "@kai_next",
      "coklat.jpeg":
          "https://picsum.photos/300/400?3",
    },
    {
      "title": "Knit Essentials",
      "creator": "@sarah_lux",
      "image":
          "https://picsum.photos/300/400?4",
    },
    {
      "title": "Avant Minimal",
      "creator": "@the_archivist",
      "image":
          "https://picsum.photos/300/400?5",
    },
    {
      "title": "Coastal Linen",
      "creator": "@marcus_riviera",
      "image":
          "https://picsum.photos/300/400?6",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "OUTLINK",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Saved Outfits",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      "${outfits.length} Items",
                      style: const TextStyle(
                        color: Colors.grey,
                        letterSpacing: 1,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 10),

                Divider(
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),

          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection:
                  Axis.horizontal,
              itemCount: categories.length,
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              itemBuilder: (_, index) {
                bool selected =
                    selectedCategory == index;

                return Padding(
                  padding:
                      const EdgeInsets.only(
                    right: 10,
                  ),
                  child: ChoiceChip(
                    selected: selected,
                    label:
                        Text(categories[index]),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory =
                            index;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: GridView.builder(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              itemCount: outfits.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: .65,
              ),
              itemBuilder: (_, index) {

                final outfit =
                    outfits[index];

                return Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Expanded(
                      child: Stack(
                        children: [

                          Container(
                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          20),
                              image:
                                  DecorationImage(
                                image:
                                    NetworkImage(
                                  outfit[
                                      "coklat.jpeg"]!,
                                ),
                                fit:
                                    BoxFit.cover,
                              ),
                            ),
                          ),

                          Positioned(
                            top: 10,
                            right: 10,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  Colors.white,
                              child: Icon(
                                Icons.bookmark,
                                color:
                                    Colors.black,
                                size: 20,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      outfit["title"]!,
                      style: const TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    Text(
                      "by ${outfit["creator"]}",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    )
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}