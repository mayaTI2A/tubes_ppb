import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadOutfitScreen extends StatefulWidget {
  const UploadOutfitScreen({super.key});

  @override
  State<UploadOutfitScreen> createState() =>
      _UploadOutfitScreenState();
}

class _UploadOutfitScreenState
    extends State<UploadOutfitScreen> {
  
  final ImagePicker picker = ImagePicker();
  

  final List<Map<String, dynamic>> items = [
    {
      "name": "",
      "category": "Tops",
      "url": "",
    }
  ];

  final categories = [
    "Tops",
    "Bottoms",
    "Footwear",
    "Outerwear",
    "Accessories"
  ];

  void addItem() {
    setState(() {
      items.add({
        "name": "",
        "category": "Tops",
        "url": "",
      });
    });
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: addItem,
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {},
        ),
        title: const Text(
          "OUTLINK",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Post",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            /// STEP BAR
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Visual Identity",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Upload your hero image or moodboard.",
            ),

            const SizedBox(height: 20),

           GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Image picker belum dipasang"),
              ),
            );
          },
          child: Container(
            height: 350,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.grey.shade400,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.shade200,
                  child: const Icon(
                    Icons.add_a_photo,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Click to upload",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "JPEG, PNG or HEIC",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),

            const SizedBox(height: 32),

            const Text(
              "Tell the Story",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText:
                    "Describe the vibe, the occasion...",
                filled: true,
                fillColor:
                    Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              "The Breakdown",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 20),

            ...List.generate(
              items.length,
              (index) => _buildItemCard(index),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildItemCard(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Chip(
                label: Text(
                  "Item ${index + 1}",
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  if (items.length > 1) {
                    removeItem(index);
                  }
                },
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
              )
            ],
          ),

          TextField(
            decoration: const InputDecoration(
              labelText: "Name",
            ),
          ),

          const SizedBox(height: 10),

          DropdownButtonFormField(
            value: "Tops",
            items: categories
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ),
                )
                .toList(),
            onChanged: (_) {},
          ),

          const SizedBox(height: 10),

          TextField(
            decoration: const InputDecoration(
              labelText: "Marketplace URL",
              prefixIcon: Icon(Icons.link),
            ),
          ),
        ],
      ),
    );
  }
}