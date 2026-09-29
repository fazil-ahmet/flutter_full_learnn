import 'package:flutter/material.dart';
import 'package:flutter_full_learnn/202/model_learn.dart';

class ModelLearnView extends StatefulWidget {
  const ModelLearnView({super.key});

  @override
  State<ModelLearnView> createState() => _ModelLearnViewState();
}

class _ModelLearnViewState extends State<ModelLearnView> {
  @override
  void initState() {
    super.initState();

    final user1 = ModelLearn()
      ..userId = 1
      ..id = 5
      ..body = "dd"
      ..title = "dsd";
    user1.body = "hello";

    final user2 = ModelLearn2("a", 2, 1, "b");
    user2.body = "A";

    //update yapamazsın. var yaparsın yeni değeratarsın ama değerini değitiremezsin.
    final user3 = ModelLearn3("body", 1, 1, "title");
    //user3.body = "a";

    //local
    final user4 = ModelLearn4(
      body: "body",
      id: 1,
      userId: 2,
      title: "title",
    );

    final user5 = ModelLearn5(
      userId: 1,
      id: 2,
      body: "body",
      title: "title",
    );
    user5.userId;
  }

  final user6 = ModelLearn6(
    userId: 1,
    id: 2,
    body: "body",
    title: "title",
  );

  final user7 = ModelLearn7(
    userId: 1,
    id: 2,
    body: "body",
    title: "title",
  );

  //service
  final user8 = ModelLearn8();

  ModelLearn8 user1 = ModelLearn8(body: "a");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            user1 = user1.copyWith(title: "on pressed");
            user1.updateBody("fazıl");
          });
        },
      ),
      appBar: AppBar(
        title: Text(user1.body ?? "Not Has any data"),

        /// animateColor: true,
      ),
    );
  }
}
