import 'package:flutter/material.dart';
import 'outfit_detail_screen.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() =>
      _HomeFeedScreenState();
}

class _HomeFeedScreenState
    extends State<HomeFeedScreen> {
  bool liked1 = false;
  bool saved1 = false;

  bool liked2 = false;
  bool saved2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F4),

      appBar: AppBar(
        backgroundColor: const Color(0xffF4F4F4),
        elevation: 0,
        leading: const Icon(
          Icons.menu,
          color: Colors.black,
        ),
        title: const Text(
          "OUTLINK",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(
              Icons.notifications_none,
              color: Colors.black,
            ),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Trending Outfits",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See all",
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection:
                    Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                children: [
                  _trendCard(
                    "MINIMAL",
                    "https://picsum.photos/300/400?1",
                  ),
                  _trendCard(
                    "TECHWEAR",
                    "https://picsum.photos/300/400?2",
                  ),
                  _trendCard(
                    "ECO-LUX",
                    "https://picsum.photos/300/400?3",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _postHeader(
              "Elena Rossi",
              "2 hours ago",
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const OutfitDetailScreen(),
                  ),
                );
              },
              child: Container(
                margin:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                height: 450,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(35),
                  image:
                      const DecorationImage(
                    image: NetworkImage(
                      "https://picsum.photos/600/900?4",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        liked1 = !liked1;
                      });
                    },
                    icon: Icon(
                      liked1
                          ? Icons.favorite
                          : Icons
                              .favorite_border,
                      color: liked1
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        saved1 = !saved1;
                      });
                    },
                    icon: Icon(
                      saved1
                          ? Icons.bookmark
                          : Icons
                              .bookmark_border,
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),

            const Padding(
              padding:
                  EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          "Elena Rossi ",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text:
                          "Keeping it simple today with neutral tones and a pop of blue...",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            _postHeader(
              "Marcus Chen",
              "5 hours ago",
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const OutfitDetailScreen(),
                  ),
                );
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 320,
                        decoration:
                            BoxDecoration(
                          borderRadius:
                              BorderRadius
                                  .circular(
                                      28),
                          image:
                              const DecorationImage(
                            image:
                                NetworkImage(
                              "https://picsum.photos/400/600?5",
                            ),
                            fit:
                                BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            height: 150,
                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          28),
                              image:
                                  const DecorationImage(
                                image:
                                    NetworkImage(
                                  "https://picsum.photos/400/300?6",
                                ),
                                fit:
                                    BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(
                              height: 12),
                          Container(
                            height: 158,
                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          28),
                              image:
                                  const DecorationImage(
                                image:
                                    NetworkImage(
                                  "https://picsum.photos/400/300?7",
                                ),
                                fit:
                                    BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        liked2 = !liked2;
                      });
                    },
                    icon: Icon(
                      liked2
                          ? Icons.favorite
                          : Icons
                              .favorite_border,
                      color: liked2
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        saved2 = !saved2;
                      });
                    },
                    icon: Icon(
                      saved2
                          ? Icons.bookmark
                          : Icons
                              .bookmark_border,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  static Widget _trendCard(
    String title,
    String image,
  ) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(
        right: 15,
      ),
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget _postHeader(
    String name,
    String time,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage:
                NetworkImage(
              "https://picsum.photos/100",
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert),
        ],
      ),
    );
  }
}