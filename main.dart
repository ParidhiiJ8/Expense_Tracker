import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       title: 'Tabbed App',
      theme: ThemeData(useMaterial3: true),
      home: HomePage(),
    );
  }
}


class Transaction {
  final String title;
  final double amount;
  final String type;

  Transaction({required this.title, required this.amount, required this.type});
}



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double money = 0;

  List<Transaction> transactions = [];

  void addExpense(String title, double amount) {
    setState(() {
      money -= amount;
      transactions.add(Transaction(title: title, amount: amount, type: "expense"));
    });
  }

  void addIncome(String title, double amount) {
    setState(() {
      money += amount;
      transactions.add(Transaction(title: title, amount: amount, type: "income"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
           title: Text('Expense Tracker',style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif'),),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.shopping_cart), text: 'Expense'),
              Tab(icon: Icon(Icons.savings), text: 'Income'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
           
            Column(
              children: [
                SizedBox(height: 20),

                Text(
                  "Balance: $money",
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                    Expanded(
                      child: Center(
                       child: Container(
                           width: 300,
                           child: ListView.builder(
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                    final item = transactions[index];

                    return Container(
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                        ),
                        child: ListTile(
                          leading: Icon(
                          item.type == "income"
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          color: item.type == "income"
                              ? Colors.green
                              : Colors.red,
                          ),
                          title: Text(item.title),
                          trailing: Text(
                          "₹ ${item.amount}",
                          style: TextStyle(
                              color: item.type == "income"
                                  ? Colors.green
                                  : Colors.red,
                          ),
                          ),
                        ),
                    );
                    },
                ),
                ),
            ),
            ),
                Align(
                 alignment: Alignment.centerRight,
                    child: Text(
                     "Made by Paridhi Jain",
                     style: TextStyle(color: Colors.grey),
                 ),
           ),
              ],
            ),

           
            ExpenseTab(onAdd: addExpense),

          
            IncomeTab(onAdd: addIncome),
          ],
          
        ),

      ),
    );
  }
}


class ExpenseTab extends StatelessWidget {
  final Function(String, double) onAdd;

  ExpenseTab({required this.onAdd});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
        
          TextField(
            controller: titleController,
            decoration: InputDecoration(
              labelText: "Enter Expense Name",
            ),
          ),

          
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Enter Amount",
            ),
          ),

          SizedBox(height: 20),

          
          ElevatedButton(
            onPressed: () {
              String title = titleController.text;

              double amount = double.tryParse(amountController.text) ?? 0;

              if (title == "" || amount == 0) {
                return; 
              }

              onAdd(title, amount); 

              titleController.clear();
              amountController.clear();
            },
            child: Text("Add Expense"),
          ),
        ],
      ),
    );
  }
}

class IncomeTab extends StatelessWidget {
  final Function(String, double) onAdd;

  IncomeTab({super.key, required this.onAdd});

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Income Source"),
          ),

          TextField(
            controller: amountController,
            decoration: const InputDecoration(labelText: "Amount"),
            keyboardType: TextInputType.number,
          ),

           SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
             String title = titleController.text;

              double amount = double.tryParse(amountController.text) ?? 0;

              if (title == "" || amount == 0) {
                return; 
              }

              onAdd(title, amount); 

              titleController.clear();
              amountController.clear();
            },
            child: const Text("Add Income"),
          ),
        ],
      ),
    );
  }
}