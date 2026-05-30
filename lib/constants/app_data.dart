// lib/constants/app_data.dart

const List<String> kDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];

const List<String> kDepartments = [
  'All Departments',
  'CS Department (CS)',
  'Software Engineering (SE)',
  'Electrical Engineering (EE)',
  'Mechanical Engineering (ME)',
  'Management Sciences (MS)',
];

const List<String> kFloors = [
  'All Floors',
  'Ground Floor',
  '1st Floor',
  '2nd Floor',
  '3rd Floor',
];

const List<String> kCapacities = [
  'Any Capacity',
  '20-30 Students',
  '30-40 Students',
  '40-60 Students',
  '60+ Students',
];

const List<Map<String, String>> kTimeSlots = [
  {'label': '8:40 AM – 10:10 AM', 'start': '8:40'},
  {'label': '10:10 AM – 11:40 AM', 'start': '10:10'},
  {'label': '11:40 AM – 1:10 PM', 'start': '11:40'},
  {'label': '1:30 PM – 3:00 PM', 'start': '13:30'},
  {'label': '3:00 PM – 4:30 PM', 'start': '15:00'},
  {'label': '4:30 PM – 6:00 PM', 'start': '16:30'},
  {'label': '6:00 PM – 7:30 PM', 'start': '18:00'},
];

const List<String> kCourses = [
  'ML (Machine Learning)',
  'Data Structures',
  'OOP',
  'Database Systems',
  'Web Engineering',
  'Computer Networks',
  'Artificial Intelligence',
  'Software Engineering',
  'Operating Systems',
  'Human Computer Interaction',
];

const List<String> kSections = [
  'BSCS-6A',
  'BSCS-6B',
  'BSCS-4A',
  'BSSE-4B',
  'BSIT-2A',
  'BSCS-2B',
  'BSSE-6A',
];

const List<String> kPurposes = [
  'Makeup Class',
  'Lab Session',
  'Extra Class',
  'Seminar',
  'Workshop',
];

// Room data
final List<Map<String, dynamic>> kRooms = [
  {
    'id': 'CS-101',
    'name': 'CS-101',
    'floor': '1st Floor',
    'department': 'CS Department (CS)',
    'capacity': '40-60 Students',
    'type': 'Lecture Room',
    'status': 'available',
    'isBestMatch': true,
  },
  {
    'id': 'CS-102',
    'name': 'CS-102',
    'floor': '1st Floor',
    'department': 'CS Department (CS)',
    'capacity': '30-40 Students',
    'type': 'Lab Room',
    'status': 'available',
    'isBestMatch': false,
  },
  {
    'id': 'SE-201',
    'name': 'SE-201',
    'floor': '2nd Floor',
    'department': 'Software Engineering (SE)',
    'capacity': '40-60 Students',
    'type': 'Lecture Room',
    'status': 'available',
    'isBestMatch': false,
  },
  {
    'id': 'EE-301',
    'name': 'EE-301',
    'floor': '3rd Floor',
    'department': 'Electrical Engineering (EE)',
    'capacity': '20-30 Students',
    'type': 'Seminar Room',
    'status': 'occupied',
    'isBestMatch': false,
  },
  {
    'id': 'LIB-G01',
    'name': 'LIB-G01',
    'floor': 'Ground Floor',
    'department': 'Management Sciences (MS)',
    'capacity': '60+ Students',
    'type': 'Auditorium',
    'status': 'available',
    'isBestMatch': false,
  },
  {
    'id': 'CS-LAB-2',
    'name': 'CS-LAB-2',
    'floor': '2nd Floor',
    'department': 'CS Department (CS)',
    'capacity': '30-40 Students',
    'type': 'Computer Lab',
    'status': 'available',
    'isBestMatch': false,
  },
];

// Heatmap data
final List<Map<String, String>> kHeatmapData = [
  {'day': 'Monday', 'slot': '8:40', 'status': 'occupied'},
  {'day': 'Monday', 'slot': '10:10', 'status': 'free'},
  {'day': 'Monday', 'slot': '11:40', 'status': 'occupied'},
  {'day': 'Monday', 'slot': 'duhar', 'status': 'break'},
  {'day': 'Monday', 'slot': '13:30', 'status': 'makeup'},
  {'day': 'Monday', 'slot': '15:00', 'status': 'free'},
  {'day': 'Monday', 'slot': '16:30', 'status': 'occupied'},
  {'day': 'Monday', 'slot': '18:00', 'status': 'free'},

  {'day': 'Tuesday', 'slot': '8:40', 'status': 'free'},
  {'day': 'Tuesday', 'slot': '10:10', 'status': 'occupied'},
  {'day': 'Tuesday', 'slot': '11:40', 'status': 'free'},
  {'day': 'Tuesday', 'slot': 'duhar', 'status': 'break'},
  {'day': 'Tuesday', 'slot': '13:30', 'status': 'makeup'},
  {'day': 'Tuesday', 'slot': '15:00', 'status': 'makeup'},
  {'day': 'Tuesday', 'slot': '16:30', 'status': 'free'},
  {'day': 'Tuesday', 'slot': '18:00', 'status': 'occupied'},

  {'day': 'Wednesday', 'slot': '8:40', 'status': 'makeup'},
  {'day': 'Wednesday', 'slot': '10:10', 'status': 'free'},
  {'day': 'Wednesday', 'slot': '11:40', 'status': 'occupied'},
  {'day': 'Wednesday', 'slot': 'duhar', 'status': 'break'},
  {'day': 'Wednesday', 'slot': '13:30', 'status': 'free'},
  {'day': 'Wednesday', 'slot': '15:00', 'status': 'occupied'},
  {'day': 'Wednesday', 'slot': '16:30', 'status': 'makeup'},
  {'day': 'Wednesday', 'slot': '18:00', 'status': 'free'},

  {'day': 'Thursday', 'slot': '8:40', 'status': 'free'},
  {'day': 'Thursday', 'slot': '10:10', 'status': 'occupied'},
  {'day': 'Thursday', 'slot': '11:40', 'status': 'makeup'},
  {'day': 'Thursday', 'slot': 'duhar', 'status': 'break'},
  {'day': 'Thursday', 'slot': '13:30', 'status': 'free'},
  {'day': 'Thursday', 'slot': '15:00', 'status': 'occupied'},
  {'day': 'Thursday', 'slot': '16:30', 'status': 'free'},
  {'day': 'Thursday', 'slot': '18:00', 'status': 'makeup'},

  {'day': 'Friday', 'slot': '8:40', 'status': 'occupied'},
  {'day': 'Friday', 'slot': '10:10', 'status': 'free'},
  {'day': 'Friday', 'slot': '11:40', 'status': 'free'},
  {'day': 'Friday', 'slot': 'duhar', 'status': 'break'},
  {'day': 'Friday', 'slot': '13:30', 'status': 'makeup'},
  {'day': 'Friday', 'slot': '15:00', 'status': 'free'},
  {'day': 'Friday', 'slot': '16:30', 'status': 'occupied'},
  {'day': 'Friday', 'slot': '18:00', 'status': 'free'},
];

const Map<String, String> kSlotLabels = {
  '8:40': '8:40–10:10',
  '10:10': '10:10–11:40',
  '11:40': '11:40–1:10',
  'duhar': 'Duhar Break',
  '13:30': '1:30–3:00',
  '15:00': '3:00–4:30',
  '16:30': '4:30–6:00',
  '18:00': '6:00–7:30',
};