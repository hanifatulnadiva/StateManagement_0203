import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//provider
final namaProvider = StateProvider <String> ((ref)=>"");
final emailProvider = StateProvider <String> ((ref)=>"");

void main(){
  runApp(
    ProviderScope(
      child:MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FormPage(),
    );
  }
}

//UI
class FormPage extends ConsumerWidget{
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nama= ref.watch (namaProvider);
    final email= ref.watch (namaProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Form Riverpod"),
      ),
      
    );
  }
}