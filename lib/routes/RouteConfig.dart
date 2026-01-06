import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hm_shop/pages/login/LoginPage.dart';
import 'package:hm_shop/pages/root/RootPage.dart';

/**
 * 管理路由
 */


//返回App根组件
Widget getRootWidget(){
  return MaterialApp(
    //命名路由
    routes: getRootRoutes(),
    initialRoute: "/",
  );
}

/**
 * 返回路由配置
 */
Map<String, WidgetBuilder> getRootRoutes(){
  return {
    "/": (context) => RootPage(),  //主页路由
    "/login": (context) => LoginPage(),  //登录路由
  };
}

