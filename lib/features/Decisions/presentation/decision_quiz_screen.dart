import 'package:decisions/core/theme/app_colors.dart';
import 'package:decisions/core/utils/app_utils.dart';
import 'package:decisions/widgets/ButtonWidget.dart';
import 'package:flutter/material.dart';

class DecisionQuizScreen extends StatefulWidget {
  final String decDet;
  const DecisionQuizScreen({super.key, required this.decDet});

  @override
  State<DecisionQuizScreen> createState() => _DecisionQuizScreenState();
}

class _DecisionQuizScreenState extends State<DecisionQuizScreen> {
  Map decision = {};
  Map options = {};
  Future getMyDec(tblx, key, value) async {
    decision = await AppUtils().getMyDecision(tblx, key, value);
    setState(() {});
  }

  Future getMyOpt(tblx, key, value) async {
    options = await AppUtils().getMyDecision(tblx, key, value);
    setState(() {});
  }

  @override
  void initState() {
    getMyDec("Nodes", "nodeId", widget.decDet);
    getMyOpt("Options", "nodeId", widget.decDet);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(widget.decDet);
    print(options);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text("قراراتي", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                decision['decision'][0]['text'] ?? "",
                style: TextStyle(fontSize: 30),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        textDirection: TextDirection.rtl,
        children: List.generate(options['decision'].length, (i) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                AppUtils.navigateToReplace(
                  context,
                  DecisionQuizScreen(
                    decDet: options['decision'][i]['nextNodeId'],
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                height: 50,
                child: ButtonWidget(btnText: options['decision'][i]['label']),
              ),
            ),
          );
        }),
      ),
    );
  }
}
