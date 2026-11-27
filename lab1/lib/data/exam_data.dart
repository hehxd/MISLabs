import '../models/exam.dart';

final List<Exam> hardcodedExams = [
  // Upcoming exams
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2026, 12, 18, 10, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Напреден веб дизајн',
    dateTime: DateTime(2026, 12, 5, 9, 0),
    rooms: ['Лаб 138', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 14, 12, 30),
    rooms: ['АМФ ФИНКИ', 'АМФ ТМФ'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 22, 14, 0),
    rooms: ['Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 19, 9, 30),
    rooms: ['Лаб 200АБ', 'Лаб 200В'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2026, 12, 11, 11, 0),
    rooms: ['АМФ МФ', 'Барака 1'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 23, 10, 0),
    rooms: ['Лаб 2', 'Лаб 3', 'Лаб 138'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 27, 13, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Дизајн и архитектура на софтвер',
    dateTime: DateTime(2026, 12, 28, 9, 0),
    rooms: ['Лаб 117'],
  ),

  // Passed exams
  Exam(
    subjectName: 'Структурно програмирање',
    dateTime: DateTime(2026, 6, 15, 9, 0),
    rooms: ['Лаб 2', 'Лаб 3', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 9, 4, 10, 30),
    rooms: ['Лаб 138', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 11, 12, 12, 0),
    rooms: ['Лаб 215', 'Лаб 200В'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 6, 22, 8, 30),
    rooms: ['АМФ ТМФ', 'АМФ МФ'],
  ),
  Exam(
    subjectName: 'Архитектура и организација на компјутери',
    dateTime: DateTime(2026, 9, 11, 14, 0),
    rooms: ['Барака 2', 'Барака 3'],
  ),
  Exam(
    subjectName: 'Интернет технологии',
    dateTime: DateTime(2026, 11, 20, 11, 30),
    rooms: ['Лаб 13', 'Лаб 117'],
  ),
];