import 'package:flutter/material.dart';

class ReadingTab extends StatelessWidget {
  const ReadingTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> readingMaterials = List.generate(
      10,
      (index) => {
        "title": "Short Story ${index + 1}",
        "description":
            "Once upon a time in a world full of wonders, there lived an individual with a thirst for knowledge. They spent their days reading ancient scrolls and modern texts. Through reading, they discovered new worlds, encountered fascinating characters, and developed a profound understanding of life's complex mysteries. This short story is a testament to the power of words and the endless adventures found inside the pages of a book.",
      },
    );

    return ListView.separated(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
      itemCount: readingMaterials.length,
      separatorBuilder: (context, index) => const SizedBox(height: 15),
      itemBuilder: (context, index) {
        final item = readingMaterials[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.menu_book,
                      color: Colors.blue,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      item["title"]!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                item["description"]!,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
