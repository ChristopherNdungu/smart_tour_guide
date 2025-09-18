import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'plan_provider.dart';

class AddToPlanScreen extends StatelessWidget {
  const AddToPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final planProvider = Provider.of<PlanProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('My Plan')),
      body: planProvider.plan.isEmpty
      ?Center(child: Text('No Items added to plan yet!'))
      :ListView.builder(
        itemCount: planProvider.plan.length,
        itemBuilder: (context, index) {
          final item = planProvider.plan[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(item['image'], width: 50, fit: BoxFit.cover),
              title: Text(item['name']),
              subtitle: Text(item['description']),
              trailing: IconButton(onPressed: () {
                showDialog(context: context, builder: (context) {
                  return AlertDialog(title: Text('Delete Product', style: TextStyle(fontWeight: FontWeight.bold)),
                  content: Text('Are you sure you want to remove this item?'),
                  actions: [TextButton(onPressed: () {Navigator.of(context).pop();}, child: Text('No',style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
                  TextButton(onPressed: () {Provider.of<PlanProvider>(context, listen: false).removeFromPlan(item['name']); Navigator.of(context).pop();}, child: Text('Yes', style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),))
                  ],
                  );
                });
              },
              icon: Icon(Icons.delete, color: Colors.red,)),
            ),
          );
          }
          ),
    );
  }
}