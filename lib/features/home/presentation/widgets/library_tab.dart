import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class LibraryTab extends StatelessWidget {
  const LibraryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> books = [
      {'title': 'Introduction to Algorithms', 'author': 'Thomas H. Cormen', 'size': '15 MB', 'type': 'PDF'},
      {'title': 'Clean Code', 'author': 'Robert C. Martin', 'size': '5 MB', 'type': 'PDF'},
      {'title': 'Réseaux Informatiques', 'author': 'Andrew Tanenbaum', 'size': '25 MB', 'type': 'PDF'},
      {'title': 'Tutoriel Flutter (Vidéo)', 'author': 'Prof. Dubois', 'size': '150 MB', 'type': 'MP4'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        final isVideo = book['type'] == 'MP4';

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(
              isVideo ? Icons.video_library : Icons.picture_as_pdf,
              color: AppColors.primary,
              size: 40,
            ),
            title: Text(book['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${book['author']} • ${book['size']}'),
            trailing: IconButton(
              icon: const Icon(Icons.download, color: AppColors.secondary),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Téléchargement de ${book['title']}...'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
