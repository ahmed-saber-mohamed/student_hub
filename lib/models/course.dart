class Course {
  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.credits,
    required this.description,
  });

  final int id;
  final String title;
  final String instructor;
  final int credits;
  final String description;
}

const List<Course> courses = [
  Course(
    id: 1,
    title: 'Data Structures',
    instructor: 'Dr. Atef Mousa',
    credits: 3,
    description:
    'Arrays, linked lists, stacks, queues, trees and graphs, with an '
        'introduction to algorithm complexity and Big O notation.',
  ),
  Course(
    id: 2,
    title: 'Object Oriented Programming',
    instructor: 'Dr. Merna Hesham',
    credits: 3,
    description:
    'Classes, inheritance, polymorphism, abstraction and interfaces, '
        'applied in Dart with real small projects.',
  ),
  Course(
    id: 3,
    title: 'Mobile App Development',
    instructor: 'Eng. Sara Adel',
    credits: 3,
    description:
    'Building cross platform mobile apps with Flutter, from widgets and '
        'layout to navigation, state management and API integration.',
  ),
  Course(
    id: 4,
    title: 'Databases',
    instructor: 'Dr. Khaled Fathy',
    credits: 3,
    description:
    'Relational modelling, SQL queries, joins, normalization and '
        'transactions, with a practical project on a real dataset.',
  ),
  Course(
    id: 5,
    title: 'Artificial Intelligence',
    instructor: 'Dr. Nour Hassan',
    credits: 3,
    description:
    'Search algorithms, knowledge representation, machine learning '
        'basics and an introduction to neural networks.',
  ),
];


