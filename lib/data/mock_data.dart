import '../models/school_data.dart'; // Upewnij się, że ścieżka jest poprawna

// 1. Lista Nauczycieli
final List<Teacher> mockTeachers = [
  Teacher(id: 't1', name: 'Marek Nowak', subject: 'Matematyka'),
  Teacher(id: 't2', name: 'Anna Kowalska', subject: 'Język Polski'),
  Teacher(id: 't3', name: 'Piotr Wiśniewski', subject: 'Informatyka'),
  Teacher(id: 't4', name: 'Ewa Zielińska', subject: 'Biologia'),
];

// 2. Lista Sal
final List<Room> mockRooms = [
  Room(id: 'r1', number: '101', type: 'Sala Matematyczna', capacity: 30),
  Room(id: 'r2', number: '102', type: 'Sala Polonistyczna', capacity: 25),
  Room(id: 'r3', number: '201', type: 'Pracownia Komputerowa', capacity: 15),
  Room(id: 'r4', number: '202', type: 'Sala Biologiczna', capacity: 28),
  Room(id: 'r5', number: '300', type: 'Aula', capacity: 100), // Ta sala będzie wolna
];

// 3. Generowanie Lekcji (Dynamiczne czasy!)
List<Lesson> getMockLessons() {
  final now = DateTime.now();
  
  return [
    // LEKCJA 1: Trwa TERAZ w sali 101 (Matematyka)
    // Zaczęła się 20 minut temu, kończy za 25 minut
    Lesson(
      id: 'l1',
      subjectName: 'Matematyka',
      studentClass: '3A',
      teacher: mockTeachers[0], // Marek Nowak
      room: mockRooms[0],       // Sala 101
      startTime: now.subtract(const Duration(minutes: 20)),
      endTime: now.add(const Duration(minutes: 25)),
    ),

    // LEKCJA 2: Trwa TERAZ w sali 201 (Informatyka)
    Lesson(
      id: 'l2',
      subjectName: 'Informatyka',
      studentClass: '2T',
      teacher: mockTeachers[2], // Piotr Wiśniewski
      room: mockRooms[2],       // Sala 201
      startTime: now.subtract(const Duration(minutes: 10)),
      endTime: now.add(const Duration(minutes: 35)),
    ),

    // LEKCJA 3: Już się SKOŃCZYŁA w sali 102 (Sala jest już wolna)
    Lesson(
      id: 'l3',
      subjectName: 'Język Polski',
      studentClass: '1B',
      teacher: mockTeachers[1],
      room: mockRooms[1],       // Sala 102
      startTime: now.subtract(const Duration(minutes: 60)),
      endTime: now.subtract(const Duration(minutes: 15)),
    ),

    // LEKCJA 4: Dopiero się ZACZNIE za godzinę w sali 202
    Lesson(
      id: 'l4',
      subjectName: 'Biologia',
      studentClass: '4C',
      teacher: mockTeachers[3],
      room: mockRooms[3],       // Sala 202
      startTime: now.add(const Duration(minutes: 60)),
      endTime: now.add(const Duration(minutes: 105)),
    ),
  ];
}