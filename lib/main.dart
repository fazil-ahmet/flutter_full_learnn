import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_full_learnn/101/appbar_learn.dart';
import 'package:flutter_full_learnn/101/button_learn.dart';
import 'package:flutter_full_learnn/101/card_learn.dart';
import 'package:flutter_full_learnn/101/color_learn.dart';
import 'package:flutter_full_learnn/101/column_row_learn.dart';
import 'package:flutter_full_learnn/101/container_sized_box_learn.dart';
import 'package:flutter_full_learnn/101/custom_widget_learn.dart';
import 'package:flutter_full_learnn/101/image_learn.dart';
import 'package:flutter_full_learnn/101/indicator_learn.dart';
import 'package:flutter_full_learnn/101/list_tile_learn.dart';
import 'package:flutter_full_learnn/101/list_view_builder_learn.dart';
import 'package:flutter_full_learnn/101/list_view_learn.dart';
import 'package:flutter_full_learnn/101/navigation_learn.dart';
import 'package:flutter_full_learnn/101/padding_learn.dart';
import 'package:flutter_full_learnn/101/page_view_learn.dart';
import 'package:flutter_full_learnn/101/scaffold_learn.dart';
import 'package:flutter_full_learnn/101/stack_learn.dart';
import 'package:flutter_full_learnn/101/state_full_learn.dart';
import 'package:flutter_full_learnn/101/statefull_life_cycle_learn.dart';
import 'package:flutter_full_learnn/101/stateless_learn.dart';
import 'package:flutter_full_learnn/101/text_field_learn.dart';
import 'package:flutter_full_learnn/101/text_learn_view.dart';
import 'package:flutter_full_learnn/101/icon_learn.dart';
import 'package:flutter_full_learnn/202/cache/shared_learn_cache.dart';
import 'package:flutter_full_learnn/202/model_learn_view.dart';
import 'package:flutter_full_learnn/202/service/service_post_learn.dart';
import 'package:flutter_full_learnn/202/tab_learn.dart';
import 'package:flutter_full_learnn/demos/color_demos_view.dart';
import 'package:flutter_full_learnn/demos/color_life_cycle_view.dart';
import 'package:flutter_full_learnn/demos/my_collection_demos.dart';
import 'package:flutter_full_learnn/demos/note_demos_view.dart';
import 'package:flutter_full_learnn/demos/stack_demo_view.dart';
import 'package:flutter_full_learnn/202/service/service_learn_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        //BUrada otamatik olrak bu şekilde oluşturur.
        tabBarTheme: TabBarThemeData(
          indicatorColor: Colors.deepOrangeAccent,
          //text color
          labelColor: Colors.cyanAccent,
          //select olmayını white yapmak
          unselectedLabelColor: Colors.white,
          indicatorSize: TabBarIndicatorSize.label,
        ),

        bottomAppBarTheme: BottomAppBarThemeData(
          //FloatingActionButton cente iöin ara yere açar;
          shape: CircularNotchedRectangle(),
        ),
        progressIndicatorTheme: ProgressIndicatorThemeData(
          color: Colors.white,
        ),
        listTileTheme: ListTileThemeData(contentPadding: EdgeInsets.zero),
        cardColor: ColorsItems().Porsche,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 36, 126, 126),
          elevation: 8,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: SharedLearnCache(),
    );
  }
}
