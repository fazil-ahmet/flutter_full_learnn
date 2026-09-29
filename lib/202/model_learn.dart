import 'dart:ffi';

class ModelLearn {
  int? userId;
  int? id;
  String? title;
  String? body;
  // now, initialize
}

class ModelLearn2 {
  int userId;
  int id;
  String title;
  String body;

  ModelLearn2(this.body, this.id, this.userId, this.title);
  // now, initialize
}

class ModelLearn3 {
  final int userId;
  final int id;
  final String title;
  final String body;

  ModelLearn3(this.body, this.id, this.userId, this.title);
  // now, initialize
}

class ModelLearn4 {
  final int userId;
  final int id;
  final String title;
  final String body;

  ModelLearn4({
    required this.body,
    required this.id,
    required this.userId,
    required this.title,
  });
  // named parametre alır.
}

class ModelLearn5 {
  final int _userId;
  final int _id;
  final String _title;
  final String _body;

  int get userId => _userId;
  ModelLearn5({
    required int userId,
    required int id,
    required String body,
    required String title,
  }) : _userId = userId,
       _title = title,
       _body = body,
       _id = id;
  /* {
    int _body = body;
    int _id = id;
    String _userId = userId;
    String _title = title;
  }
  // named parametre alır.
  */
}

class ModelLearn6 {
  late final int _userId;
  late final int _id;
  late final String _title;
  late final String _body;

  ModelLearn6({
    required int userId,
    required int id,
    required String body,
    required String title,
  }) {
    int _userId = userId;
    int _id = id;
    String _body = body;
    String _title = title;
  }
  // named parametre alır.
}

class ModelLearn7 {
  late final int _userId;
  late final int _id;
  late final String _title;
  late final String _body;

  ModelLearn7({
    int userId = 0,
    int id = 0,
    String body = "",
    String title = "",
  }) {
    int _userId = userId;
    int _id = id;
    String _body = body;
    String _title = title;
  }
  // named parametre alır.
}

class ModelLearn8 {
  final int? userId;
  final int? id;
  final String? title;
  String? body;

  ModelLearn8({this.body, this.id, this.userId, this.title});

  //cheak etme
  void updateBody(String? data) {
    if (data != null && data.isNotEmpty) {
      body = data;
    }
  }

  ModelLearn8 copyWith({
    int? userId,
    int? id,
    String? title,
    String? body,
  }) {
    return ModelLearn8(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }
}
