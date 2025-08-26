import 'package:event_budget_management/domain/models/event.dart';
import 'package:event_budget_management/domain/models/member.dart';
import 'package:event_budget_management/domain/models/program.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);

  // Register Hive Adapters
  Hive.registerAdapter(MemberAdapter());
  Hive.registerAdapter(ProgramAdapter());
  Hive.registerAdapter(EventAdapter());

  // Open our boxes
  await Hive.openBox<Member>('members');
  await Hive.openBox<Program>('programs');
  await Hive.openBox<Event>('events');

  // TODO: Add GetIt and BLoC setup here

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Club Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Placeholder(child: Text('Home Screen will go here')),
    );
  }
}
