import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() => runApp(const PatthanApp());

class PatthanApp extends StatelessWidget {
  const PatthanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ပဋ္ဌာန်း ၅ ကျမ်း မြန်မာပြန်',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5E16)),
        useMaterial3: true,
      ),
      home: const BookListPage(),
    );
  }
}

class Book {
  final String title;
  final String file;
  const Book(this.title, this.file);
}

const books = [
  Book('ပဋ္ဌာန်းကျမ်း ပထမတွဲ', 'ပ႒ာန္းက်မ္း ပထမတွဲ-compressed.pdf'),
  Book('ပဋ္ဌာန်းကျမ်း ဒုတိယတွဲ', 'ပ႒ာန္းက်မ္း ဒုတိယတွဲ-compressed.pdf'),
  Book('ပဋ္ဌာန်းကျမ်း တတိယတွဲ', 'ပ႒ာန္းကျမ်း တတိယတွဲ-compressed.pdf'),
  Book('ပဋ္ဌာန်းကျမ်း စတုတ္ထတွဲ', 'ပ႒ာန္းက်မ္း စတုတၳတြဲ-compressed.pdf'),
  Book('ပဋ္ဌာန်းကျမ်း ပဉ္စမတွဲ', 'ပ႒ာန္းက်မ္း ပဥၥမတြဲ-compressed.pdf'),
];

class BookListPage extends StatelessWidget {
  const BookListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ပဋ္ဌာန်း ၅ ကျမ်း မြန်မာပြန်'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: books.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final book = books[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(book.title, style: const TextStyle(fontSize: 17)),
              subtitle: const Text('ဖတ်ရှုရန် နှိပ်ပါ'),
              trailing: const Icon(Icons.menu_book),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PdfPage(book: book)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class PdfPage extends StatelessWidget {
  final Book book;
  const PdfPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SfPdfViewer.asset('assets/pdf/${book.file}'),
    );
  }
}
