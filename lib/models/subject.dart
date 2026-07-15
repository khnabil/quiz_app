class Subject {
  final String name;
  final int _mark;

  Subject({required this.name, required int mark}) : _mark = mark;

  // You will need this getter to display the mark on Screen 2 (Subject List)
  // since the actual field _mark is private and inaccessible from outside.
  int get mark => _mark;

  // The grade getter with the exact cutoffs from the assignment
  String get grade {
    if (_mark >= 80) {
      return 'A';
    } else if (_mark >= 65) {
      return 'B';
    } else if (_mark >= 50) {
      return 'C';
    } else {
      return 'F';
    }
  }
}
