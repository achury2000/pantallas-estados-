// ignore_for_file: avoid_print
/// Clase Book: representa un libro.
class Book {
  String title;
  String isbn;
  bool isAvailable;
  Book({required this.title, required this.isbn, this.isAvailable = true});
}

class Member {
  String name;
  int id;
  final List<String> borrowedIsbns = [];
  Member({required this.name, required this.id});
}

class Library {
  final List<Book> _books = [];
  final List<Member> _members = [];

  void addBook(Book book) => _books.add(book);
  void addMember(Member member) => _members.add(member);

  Book? _findBook(String isbn) => _books.cast<Book?>().firstWhere((b) => b?.isbn == isbn, orElse: () => null);
  Member? _findMember(int id) => _members.cast<Member?>().firstWhere((m) => m?.id == id, orElse: () => null);

  bool borrowBook(String isbn, int memberId) {
    final book = _findBook(isbn);
    final member = _findMember(memberId);
    if (book == null || member == null || !book.isAvailable) return false;

    book.isAvailable = false;
    member.borrowedIsbns.add(isbn);
    return true;
  }

  bool returnBook(String isbn, int memberId) {
    final book = _findBook(isbn);
    final member = _findMember(memberId);
    if (book == null || member == null || !member.borrowedIsbns.contains(isbn)) return false;

    book.isAvailable = true;
    member.borrowedIsbns.remove(isbn);
    return true;
  }

  List<String> get availableTitles => _books.where((b) => b.isAvailable).map((b) => b.title).toList();
}

void demoPunto9() {
  final lib = Library();
  final b1 = Book(title: "Cien años", isbn: "A1");
  final m1 = Member(name: "Ana", id: 1);

  lib.addBook(b1);
  lib.addMember(m1);

  print('Libro prestado: ${lib.borrowBook("A1", 1)}');
  print('Disponibles: ${lib.availableTitles}');

  print('Libro devuelto: ${lib.returnBook("A1", 1)}');
  print('Disponibles: ${lib.availableTitles}');
}

void main(List<String> args) {
  demoPunto9();
}
