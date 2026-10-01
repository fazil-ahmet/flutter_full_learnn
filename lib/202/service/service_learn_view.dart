import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_full_learnn/202/service/post_model.dart';

class ServiceLearnView extends StatefulWidget {
  const ServiceLearnView({super.key});

  @override
  State<ServiceLearnView> createState() => _ServiceLearnViewState();
}

class _ServiceLearnViewState extends State<ServiceLearnView> {
  List<PostModel>? _items;
  bool _isLoading = false;
  late final Dio _networkManager;
  final _baseUrl = 'https://jsonplaceholder.typicode.com/';

  //initState() içersinde await diyemeyiz.
  @override
  void initState() {
    super.initState();
    _networkManager = Dio(BaseOptions(baseUrl: _baseUrl));
    fetchPostItems();
  }

  void _changeLoading(bool value) {
    setState(() {
      _isLoading = value;
    });
  }

  Future fetchPostItems() async {
    _changeLoading(true);

    final response = await Dio().get(
      'https://jsonplaceholder.typicode.com/posts',
    );
    //print(response);

    if (response.statusCode == HttpStatus.ok) {
      final _dates = response.data;

      if (_dates is List) {
        setState(() {
          _items = _dates.map((e) => PostModel.fromJson(e)).toList();
        });
      }
    }
    _changeLoading(false);
  }

  Future fetchPostItemsAdvance() async {
    _changeLoading(true);

    final response = await _networkManager.get('posts');
    //print(response);

    if (response.statusCode == HttpStatus.ok) {
      final _dates = response.data;

      if (_dates is List) {
        setState(() {
          _items = _dates.map((e) => PostModel.fromJson(e)).toList();
        });
      }
    }
    _changeLoading(false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          _isLoading
              ? CircularProgressIndicator.adaptive()
              : SizedBox.shrink(),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: _items?.length ?? 0,
        itemBuilder: (context, index) {
          return _postCard(model: _items?[index]);
        },
      ),
    );
  }
}

class _postCard extends StatelessWidget {
  const _postCard({super.key, required PostModel? model}) : _model = model;

  final PostModel? _model;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 50),
      child: ListTile(
        title: Text(_model?.title ?? ""),
        subtitle: Text(_model?.body ?? ""),
      ),
    );
  }
}
