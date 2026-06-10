import 'package:flutter/material.dart';

class OutfitCard extends StatelessWidget {
  final String creator;
  final String username;
  final String image;
  final String title;
  final VoidCallback onCreatorTap;
  final VoidCallback onOutfitTap;

  const OutfitCard({
    super.key,
    required this.creator,
    required this.username,
    required this.image,
    required this.title,
    required this.onCreatorTap,
    required this.onOutfitTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOutfitTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [

            /// HEADER
            ListTile(
              onTap: onCreatorTap,
              leading: CircleAvatar(
                backgroundImage:
                    NetworkImage(image),
              ),
              title: Text(
                creator,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(username),
              trailing: const Icon(
                Icons.more_horiz,
              ),
            ),

            /// FOTO OUTFIT
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(20),
              child: Image.network(
                image,
                width: double.infinity,
                height: 420,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.favorite_border,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.send_outlined,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.bookmark_border,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Tap to view product links",
                    style: TextStyle(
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
  }
}