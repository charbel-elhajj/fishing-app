import 'package:dio/dio.dart';
import 'package:fish_mate/core/services/http_client_service.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';

// TODO; remove view after defining signup flow
class UserInfoTestView extends StatefulWidget {
  const UserInfoTestView({super.key});

  static const routeName = '/signup/test';

  @override
  State<UserInfoTestView> createState() => _UserInfoTestViewState();
}

class _UserInfoTestViewState extends State<UserInfoTestView> {
  var loading = true;
  Map<String, dynamic>? result;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      final client = getIt<HttpClientService>();
      try {
        final result = await client.get(RequestOptions(path: '/test/userInfo'));
        if (result.data != null) {
          setState(() {
            this.result = result.data as Map<String, dynamic>;
          });
        }
      } on Exception catch (e) {
        print(e);
      } finally {
        setState(() {
          loading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          'UserInfo',
          type: TextType.h1,
        ),
      ),
      body: loading
          ? Center(
              child: Loader(),
            )
          : Column(
              children: [
                CustomText('userId: ${result?['userId']}'),
                CustomText('username: ${result?['username']}'),
                CustomText('email: ${result?['email']}'),
              ],
            ),
    );
  }
}
