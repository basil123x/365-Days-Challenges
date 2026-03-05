import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:wallet/core/repositories/Expenses_Repository.dart';
import 'package:wallet/core/theme/app_colors.dart';
import 'package:wallet/widgets/ButtonWidget.dart';
import 'package:wallet/widgets/InputWidget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  TextEditingController budgetController = TextEditingController();
  List<Map<String, TextEditingController>> expenseControllers = [];
  int myBudget = 0;
  List myExpenses = [];
  int totalExpenses = 0;

  void addExpenses() {
    bool allFilled = true;
    for (var e in expenseControllers) {
      if (e["expenseType"]!.text.trim().isEmpty ||
          e["expense"]!.text.trim().isEmpty) {
        allFilled = false;
        break;
      }
    }

    if (allFilled || expenseControllers.isEmpty) {
      totalExpenses = 0;
      setState(() {
        ExpensesRepository().addExpenses(
          expenseControllers.last['expense']?.text,
          expenseControllers.last['expenseType']?.text,
        );
        expenseControllers.add({
          "expenseType": TextEditingController(),
          "expense": TextEditingController(),
        });
        for (var expTotal in expenseControllers) {
          setState(() {
            totalExpenses += int.parse(expTotal['expense']!.text);
          });
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("اكمل المصروفات المفتوحة قبل إضافة جديدة"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  int originalBudget = 0;

  Future getMyBudget() async {
    SharedPreferences prefx = await SharedPreferences.getInstance();

    // جلب الميزانية الأصلية من SharedPreferences
    originalBudget = int.parse(prefx.getString("MyBudget") ?? "0");

    // جلب المصاريف من الريبو
    myExpenses = await ExpensesRepository().getExpenses();

    // حساب مجموع المصاريف
    totalExpenses = 0;
    for (var expense in myExpenses) {
      totalExpenses += int.parse(expense['Expense']);
    }

    // الميزانية المتبقية = الميزانية الأصلية - مجموع المصاريف
    int remainingBudget = originalBudget - totalExpenses;
    budgetController.text = remainingBudget.toString();

    prefx.setString("MyBudget", budgetController.text);

    // املى الـ controllers بالبيانات
    expenseControllers = myExpenses.map<Map<String, TextEditingController>>((
      expense,
    ) {
      return {
        "expense": TextEditingController(text: expense['Expense']),
        "expenseType": TextEditingController(text: expense['ExpenseType']),
      };
    }).toList();

    // أضف صف فارغ جديد للمصروفات
    expenseControllers.add({
      "expenseType": TextEditingController(),
      "expense": TextEditingController(),
    });

    setState(() {});
  }

  @override
  void initState() {
    getMyBudget();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          // الحتة الثابتة فوق
          InputWidget(
            icontroller: budgetController,
            ikeyboardType: TextInputType.number,
            iHint: "الميزانية",
            isuffixIcon: IconButton(
              onPressed: () async {
                SharedPreferences prefx = await SharedPreferences.getInstance();
                prefx.setString("MyBudget", budgetController.text.trim());
                setState(() {});
              },
              icon: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.0),
                child: Icon(Iconsax.tick_circle5, color: Colors.greenAccent),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Divider(color: AppColors.primaryColor),

          // الجزء اللي عايزه Scroll
          Expanded(
            child: ListView.builder(
              itemCount: expenseControllers.length,
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: InputWidget(
                          iHint: "نوع المصروف",
                          icontroller: expenseControllers[i]["expenseType"],
                          ikeyboardType: TextInputType.text,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: InputWidget(
                          iHint: "المصروف",
                          icontroller: expenseControllers[i]["expense"],
                          ikeyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: () {
              addExpenses();
            },
            child: const ButtonWidget(bIcon: Iconsax.add),
          ),
          const SizedBox(height: 15),

          // الجزء الثابت تحت
          InputWidget(
            isDisabled: false,
            iHint: totalExpenses.toString(),
            iAlign: TextAlign.center,
            ikeyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }
}
