import 'dart:math';

import 'package:flutter/material.dart';

class SideBar extends StatefulWidget {
  final dynamic child;

  const SideBar({super.key , required this.child});

  @override
  State<SideBar> createState() => SideBarState();
}

class SideBarState extends State<SideBar> {
  late bool _isDragging;
  void openSideMenu() => setState(() {
      _isDragging = true;
  });
  void closeSideMenu() => setState(() {
      _isDragging = false;
  });
  bool get isOpend => _isDragging;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder
    (
      builder: (context, constraints) {
        final mq = MediaQuery.of(context);
        final size = mq.size;
        final statusBarHeight = mq.padding.top;
        return Material
        (
          color: Colors.transparent,
          child: Stack
          (
            fit: StackFit.expand,
            children: 
            [
              Positioned
              (
                top: statusBarHeight + (40.0) *2,
                bottom: 0.0,
                width: min(size.width * 0.7, 500.0),
                child: Container
              (
                child: const Column
                (
                  children:
                  [
                    Text('home'),
                    Text('home'),
                    Text('home'),
                    Text('home'),
                    Text('home'),
                    
                  ],
                ),
              )),
              AnimatedContainer
              (
                duration: const Duration(milliseconds: 200),
                width: constraints.maxWidth,
                height: double.infinity,
                curve: Curves.fastLinearToSlowEaseIn,
                alignment: Alignment.topLeft,
                transform: _getTransform(size),
                decoration: BoxDecoration
                (
                  borderRadius: _getBorderRadius()
                ),
                child: ()
                {
                  if(_isDragging)
                  {
                    return SafeArea
                    (
                      child: ClipRRect
                      (
                        borderRadius: _getBorderRadius(),
                        clipBehavior: Clip.antiAlias,
                        child: widget.child,

                      )
                    );
                  }
                  return widget.child ;
                }(),
                
              )
            ],
          ),
        );
      }
    );
  }

  BorderRadius _getBorderRadius()=>
    _isDragging? BorderRadius.circular(10) : BorderRadius.zero;

  Matrix4 _getTransform(Size size) {
  if (_isDragging) {
    return Matrix4.identity()
      ..translate((size.width / 1.5) * 0.9, (size.height * 0.1))
      ..scale(400 / size.width, 1);
  }
  // Return identity if not dragging
  return Matrix4.identity();
}

}

// // ...inside SideBarState class...
// Matrix4 _getTransform(Size size) {
//   if (_isGragging) {
//     return Matrix4.identity()
//       ..translate((size.width / 1.5) * 0.9, (size.height * 0.1))
//       ..scale(400 / size.width, 1);
//   }
//   // Return identity if not dragging
//   return Matrix4.identity();
// }

// // ...inside SideBarState class...
// Matrix4 _getTransform(Size size) {
//   if (_isGragging) {
//     return Matrix4.identity()
//       ..translate((size.width / 1.5) * 0.9, (size.height * 0.1))
//       ..scale(400 / size.width, 1);
//   }
//   // Return identity if not dragging
//   return Matrix4.identity();
// }