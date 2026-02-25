class HealthRecord {
  final int? id;          // Unique ID for each record (nullable for new entries)
  final String date;      // Date in text format, e.g., "2025-10-25"
  final int steps;        // Steps walked that day
  final int calories;     // Calories burned
  final int water;        // Water intake (ml)

  // Constructor - used when creating a new health record
  HealthRecord({
    this.id,
    required this.date,
    required this.steps,
    required this.calories,
    required this.water,
  });

  // Convert the object into a Map for saving into the database
  Map<String, dynamic> toMap() => {
    'id': id,
    'date': date,
    'steps': steps,
    'calories': calories,
    'water': water,
  };

  // Create a HealthRecord object from a Map (used when reading from database)
  factory HealthRecord.fromMap(Map<String, dynamic> map) => HealthRecord(
    id: map['id'],
    date: map['date'],
    steps: map['steps'],
    calories: map['calories'],
    water: map['water'],
  );
}


// test data example for undertand this code file
//
// // Create a record
// final record = HealthRecord(date: '2025-10-25', steps: 7000, calories: 300, water: 2000);
//
// // Convert to Map for SQLite
// print(record.toMap());
// // Output: {id: null, date: 2025-10-25, steps: 7000, calories: 300, water: 2000}
//
// // Convert from Map to object
// final newRecord = HealthRecord.fromMap({
// 'id': 1,
// 'date': '2025-10-25',
// 'steps': 7000,
// 'calories': 300,
// 'water': 2000
// });
// print(newRecord.date); // Output: 2025-10-25
