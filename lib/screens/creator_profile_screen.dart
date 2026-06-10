import 'package:flutter/material.dart';

class CreatorProfileScreen extends StatelessWidget {
  const CreatorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      "https://picsum.photos/300/400?1",
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(
          Icons.menu,
          color: Colors.black,
        ),
        title: const Text(
          "OUTLINK",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Edit",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),

            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://picsum.photos/200",
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Maya Dwi Putri Ramadhani",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "@maya_outlink",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            const Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                _StatWidget(
                  value: "0",
                  title: "Followers",
                ),
                _StatWidget(
                  value: "1",
                  title: "Outfits",
                ),
                _StatWidget(
                  value: "1",
                  title: "Likes",
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "Fashion enthusiast sharing daily outfit inspiration through Outlink.",
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.black,
                        foregroundColor:
                            Colors.white,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  30),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Edit Profile",
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  CircleAvatar(
                    backgroundColor:
                        Colors.grey.shade200,
                    child:
                        const Icon(Icons.share),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  "My Outfits",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: images.length,
              padding:
                  const EdgeInsets.all(12),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
                childAspectRatio: .75,
              ),
              itemBuilder: (_, index) {
                return ClipRRect(
                  borderRadius:
                      BorderRadius.circular(12),
                  child: Image.network(
                    images[index],
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _StatWidget extends StatelessWidget {
  final String value;
  final String title;

  const _StatWidget({
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}