import 'package:flutter/material.dart';

class OutfitDetailScreen extends StatelessWidget {
  const OutfitDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  "https://picsum.photos/700/900",
                  height: 500,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: 50,
                  left: 15,
                  child: CircleAvatar(
                    backgroundColor:
                        Colors.white70,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),

                Positioned(
                  top: 50,
                  right: 15,
                  child: CircleAvatar(
                    backgroundColor:
                        Colors.white70,
                    child: IconButton(
                      icon: const Icon(
                        Icons.share,
                        color: Colors.black,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),

                const Positioned(
                  top: 180,
                  left: 220,
                  child: _HotSpot(),
                ),

                const Positioned(
                  top: 320,
                  left: 250,
                  child: _HotSpot(),
                ),

                const Positioned(
                  top: 430,
                  left: 180,
                  child: _HotSpot(),
                ),
              ],
            ),

            Padding(
              padding:
                  const EdgeInsets.all(20),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage:
                        NetworkImage(
                      "https://picsum.photos/100",
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Alex Rivera",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Visual Stylist",
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.black,
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Follow",
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  "Get The Look",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            _itemCard(
              "Oversized Poplin Shirt",
              "Tops",
              "\$89",
            ),

            _itemCard(
              "Relaxed Tailored Pants",
              "Bottoms",
              "\$145",
            ),

            _itemCard(
              "Archival Court Sneakers",
              "Footwear",
              "\$120",
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _itemCard(
      String title,
      String category,
      String price) {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius:
                BorderRadius.circular(12),
            child: Image.network(
              "https://picsum.photos/120",
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                Text(category),
                const SizedBox(height: 10),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            style:
                ElevatedButton.styleFrom(
              backgroundColor:
                  Colors.black,
              foregroundColor:
                  Colors.white,
            ),
            onPressed: () {},
            child: const Text(
              "Shop",
            ),
          )
        ],
      ),
    );
  }
}

class _HotSpot extends StatelessWidget {
  const _HotSpot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white54,
        borderRadius:
            BorderRadius.circular(50),
        border:
            Border.all(color: Colors.white),
      ),
      child: Center(
        child: Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}