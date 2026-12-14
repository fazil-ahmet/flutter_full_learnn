import 'package:flutter/material.dart';
import 'package:flutter_full_learnn/202/cache/shared_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedLearnCache extends StatefulWidget {
  const SharedLearnCache({super.key});

  @override
  State<SharedLearnCache> createState() => _SharedLearnCacheState();
}

class _SharedLearnCacheState extends loadingStatefull<SharedLearnCache> {
  int _currentValue = 0;
  late final SharedManager _manager;

  late List<User> userItems = [];

  @override
  void initState() {
    super.initState();
    _manager = SharedManager();
    userItems = UserItems().users;
    _initialze();
  }

  Future<void> _initialze() async {
    changeLoading();
    await _manager.init();
    changeLoading();
    getDefaultValues();
  }

  Future<void> getDefaultValues() async {
    _onChangeValue(_manager.getString(SharedKeys.counter) ?? '');
  }

  void _onChangeValue(String value) {
    final _value = int.tryParse(value);
    if (_value != null) {
      setState(() {
        _currentValue = _value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentValue.toString()),
        actions: [
          isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [_saveValueButton(), _removeValueButton()],
      ),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              _onChangeValue(value);
            },
          ),

          Expanded(
            child: ListView.builder(
              itemCount: userItems.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(userItems[index].name),
                    subtitle: Text(userItems[index].desription),
                    trailing: Text(
                      userItems[index].url,
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  FloatingActionButton _saveValueButton() {
    return FloatingActionButton(
      child: Icon(Icons.save_outlined),
      onPressed: () async {
        changeLoading();
        await _manager.saveString(
          SharedKeys.counter,
          _currentValue.toString(),
        );
        changeLoading();
      },
    );
  }

  FloatingActionButton _removeValueButton() {
    return FloatingActionButton(
      child: Icon(Icons.remove_circle_rounded),
      onPressed: () async {
        changeLoading();
        await _manager.removeItem(SharedKeys.counter);
        changeLoading();
      },
    );
  }
}

class User {
  final String name;
  final String desription;
  final String url;

  User(this.name, this.desription, this.url);
}

class UserItems {
  late final List<User> users;
  UserItems() {
    users = [
      User('vb1', '101', 'vb10dev'),
      User('vb2', '102', 'vb10dev'),
      User('vb3', '103', 'vb10dev'),
    ];
  }
}

//Generic
abstract class loadingStatefull<T extends SharedLearnCache>
    extends State<T> {
  bool isLoading = false;
  void changeLoading() {
    setState(() {
      isLoading = !isLoading;
    });
  }
}
