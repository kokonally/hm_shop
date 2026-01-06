import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hm_shop/pages/cart/CartView.dart';
import 'package:hm_shop/pages/category/CategoryView.dart';
import 'package:hm_shop/pages/home/HomeView.dart';
import 'package:hm_shop/pages/my/MyView.dart';

/**
 * 主页页面
 */

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  //定义数据 根据数据进行渲染4个导航
  final List<Map<String, String>> _tabList = [
    {
      "icon": "lib/assets/ic_public_home_normal.png",
      "active_icon": "lib/assets/ic_public_home_active.png",
      "message": "首页",
    },
    {
      "icon": "lib/assets/ic_public_pro_normal.png",
      "active_icon": "lib/assets/ic_public_pro_active.png",
      "message": "分类",
    },
    {
      "icon": "lib/assets/ic_public_cart_normal.png",
      "active_icon": "lib/assets/ic_public_cart_active.png",
      "message": "购物车",
    },
    {
      "icon": "lib/assets/ic_public_my_normal.png",
      "active_icon": "lib/assets/ic_public_my_active.png",
      "message": "我的",
    },
  ];
  int _currentIndex = 0; //页面索引

  List<BottomNavigationBarItem> _getTabBarWidget() {
    return List.generate(
      _tabList.length,
      (index) => BottomNavigationBarItem(
        icon: Image.asset(_tabList[index]["icon"]!, width: 30, height: 30),
        //正常图标
        activeIcon: Image.asset(
          _tabList[index]["active_icon"]!,
          width: 30,
          height: 30,
        ),
        //激活图标
        label: _tabList[index]["message"],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          children: _getPagesChildren(),
          index: _currentIndex,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: _getTabBarWidget(),
        currentIndex: _currentIndex,
        selectedItemColor: Colors.black,
        showUnselectedLabels: true,
        unselectedItemColor: Colors.black,
        onTap: (index) {
          _currentIndex = index;
          setState(() {});
        },
      ),
    );
  }

  List<Widget> _getPagesChildren() {
    return [HomeView(), CategoryView(), CartView(), MyView()];
  }
}
