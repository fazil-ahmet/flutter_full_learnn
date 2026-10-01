import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_full_learnn/202/service/post_model.dart';

class ServicePostLearn extends StatefulWidget {
  const ServicePostLearn({super.key});

  @override
  State<ServicePostLearn> createState() => _ServicePostLearnState();
}

class _ServicePostLearnState extends State<ServicePostLearn> {
  String? name;
  String? data;
  bool _isloading = false;
  late final Dio _dio;
  final _baseUrl = 'https://jsonplaceholder.typicode.com/';

  TextEditingController _titleController = TextEditingController();
  TextEditingController _bodyController = TextEditingController();
  TextEditingController _userIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _dio = Dio(BaseOptions(baseUrl: _baseUrl));
    name = "Ahmet";
  }

  void _changeLoading() {
    setState(() {
      _isloading = !_isloading;
    });
  }

  Future<void> _addItemToService(PostModel postModel) async {
    _changeLoading();
    final response = await _dio.post('posts', data: postModel.toJson());

    if (response.statusCode == HttpStatus.ok) {
      data = "Başarılı";
    }
    _changeLoading();
    print(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name ?? ""),
        actions: [
          _isloading
              ? CircularProgressIndicator.adaptive()
              : SizedBox.shrink(),
        ],
      ),
      body: Column(
        children: [
          TextField(
            controller: _titleController,
            keyboardType: TextInputType.text,
            //klavyede diğer textfield geçme tuşu çıkartıyor.
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: _bodyController,
            keyboardType: TextInputType.text,
            //klavyede diğer textfield geçme tuşu çıkartıyor.
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: "body"),
          ),
          TextField(
            controller: _userIdController,
            //tlf klavyesi numaraları gösterir.
            keyboardType: TextInputType.number,
            autofillHints: [AutofillHints.creditCardNumber],
            decoration: InputDecoration(labelText: "UserId"),
          ),

          TextButton(
            onPressed: _isloading
                ? null
                : () {
                    if (_titleController.text.isNotEmpty &&
                        _bodyController.text.isNotEmpty &&
                        _userIdController.text.isNotEmpty) {
                      final model = PostModel(
                        title: _titleController.text,
                        body: _bodyController.text,
                        userId: int.tryParse(_userIdController.text),
                      );
                      _addItemToService(model);
                    }
                  },
            child: Text("Send"),
          ),
        ],
      ),
    );
  }
}
