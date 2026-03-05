import 'package:decisions/core/utils/app_utils.dart';
import 'package:decisions/features/Decisions/presentation/decision_quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class DecisionScreen extends StatefulWidget {
  const DecisionScreen({super.key});

  @override
  State<DecisionScreen> createState() => _DecisionScreenState();
}

class _DecisionScreenState extends State<DecisionScreen> {
  Map decisions = {};
  Future getMyDec() async {
    decisions = await AppUtils().getMyDecisions();
    setState(() {});
  }

  @override
  void initState() {
    getMyDec();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: decisions.isEmpty ? Container() : ListView.builder(
        itemCount: decisions['decisions'].length,
        itemBuilder: (context, i) {
          return ListTile(
            onTap: () {
              AppUtils.navigateToReplace(
                context,
                DecisionQuizScreen(decDet: decisions['decisions'][i]['rootNodeId']),
              );
            },
            title: Text(decisions['decisions'][i]['title']),
            subtitle: Text("التصنيف: ${decisions['decisions'][i]['category']}"),
            trailing: Icon(Iconsax.arrow_left_1),
          );
        },
      ),
    );
  }
}
