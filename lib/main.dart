import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

void
main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = openDatabase(
    join(
      await getDatabasesPath(),
      'book.db',
    ),

    onCreate:
        (
          db,
          version,
        ) async {
          await db.execute(
            '''
        CREATE TABLE books (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          author TEXT,
          year INTEGER,
          genre TEXT
        )
      ''',
          );

          await db.insert(
            "books",
            {
              "title": "Harry Potter and the Philosopher's Stone",
              "author": "J.K. Rowling",
              "year": 1997,
              "genre": "Fantasy",
            },
          );
          await db.insert(
            "books",
            {
              "title": "The Hobbit",
              "author": "J.R.R. Tolkien",
              "year": 1937,
              "genre": "Fantasy",
            },
          );
          await db.insert(
            "books",
            {
              "title": "To Kill a Mockingbird",
              "author": "Harper Lee",
              "year": 1960,
              "genre": "Classic",
            },
          );
          await db.insert(
            "books",
            {
              "title": "1984",
              "author": "George Orwell",
              "year": 1949,
              "genre": "Dystopian",
            },
          );
          await db.insert(
            "books",
            {
              "title": "Pride and Prejudice",
              "author": "Jane Austen",
              "year": 1813,
              "genre": "Romance",
            },
          );
          await db.insert(
            "books",
            {
              "title": "The Great Gatsby",
              "author": "F. Scott Fitzgerald",
              "year": 1925,
              "genre": "Classic",
            },
          );
          await db.insert(
            "books",
            {
              "title": "Moby Dick",
              "author": "Herman Melville",
              "year": 1851,
              "genre": "Adventure",
            },
          );
          await db.insert(
            "books",
            {
              "title": "War and Peace",
              "author": "Leo Tolstoy",
              "year": 1869,
              "genre": "Historical",
            },
          );
          await db.insert(
            "books",
            {
              "title": "The Catcher in the Rye",
              "author": "J.D. Salinger",
              "year": 1951,
              "genre": "Classic",
            },
          );
          await db.insert(
            "books",
            {
              "title": "The Da Vinci Code",
              "author": "Dan Brown",
              "year": 2003,
              "genre": "Thriller",
            },
          );
        },

    version:
        1,
  );

  Future<
    void
  >
  insertBook(
    Book
    book,
  ) async {
    final db =
        await database;
    await db.insert(
      'books',
      book.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<
    List<
      Book
    >
  >
  getBooks() async {
    final db =
        await database;
    final List<
      Map<
        String,
        Object?
      >
    >
    bookMaps = await db.query(
      'books',
    );
    return [
      for (final {
            'id':
                id
                as int,
            'title':
                title
                as String,
            'author':
                author
                as String,
            'year':
                year
                as int,
            'genre':
                genre
                as String,
          }
          in bookMaps)
        Book(
          id: id,
          title: title,
          author: author,
          year: year,
          genre: genre,
        ),
    ];
  }

  Future<
    void
  >
  updateBook(
    Book
    book,
  ) async {
    final db =
        await database;
    await db.update(
      'books',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [
        book.id,
      ],
    );
  }

  Future<
    void
  >
  deleteBook(
    int
    id,
  ) async {
    final db =
        await database;
    await db.delete(
      'books',
      where: 'id = ?',
      whereArgs: [
        id,
      ],
    );
  }

  print(
    await getBooks(),
  );

  var newBook = Book(
    id: 11,
    title:
        "New Book",
    author:
        "Anonymous",
    year:
        2025,
    genre:
        "Sci-Fi",
  );
  await insertBook(
    newBook,
  );

  print(
    await getBooks(),
  );

  var updatedBook = Book(
    id: newBook.id,
    title:
        newBook.title,
    author:
        newBook.author,
    year:
        2026,
    genre:
        "Updated Sci-Fi",
  );
  await updateBook(
    updatedBook,
  );

  print(
    await getBooks(),
  );

  await deleteBook(
    newBook.id,
  );

  print(
    await getBooks(),
  );
}

class Book {
  final int
  id;
  final String
  title;
  final String
  author;
  final int
  year;
  final String
  genre;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    required this.genre,
  });

  Map<
    String,
    Object?
  >
  toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'year': year,
      'genre': genre,
    };
  }

  @override
  String
  toString() {
    return 'Book{id: $id, title: $title, author: $author, year: $year, genre: $genre}';
  }
}
