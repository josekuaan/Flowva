import 'dart:ui';

import 'package:flutter/material.dart';

class MissionResponse {
  final String id;
  final String title;
  Widget rightIcon;
  final String reward;
  final String bTitle;
  final double progress;
  final bool completed;

  MissionResponse({
    required this.id,
    required this.title,
    required this.rightIcon,
    required this.reward,
    required this.bTitle,
    required this.progress,
    required this.completed,
  });

  Widget get icon {
    switch (id) {
      case 'watch':
        return Image.asset("assets/images/10.png", height: 28);
      case 'download':
        return Image.asset("assets/images/20.png", height: 28);
      case 'stars':
        return Image.asset("assets/images/30.png", height: 28);
      default:
        return Container();
    }
  }

  MissionResponse copyWith({bool? completed}) {
    return MissionResponse(
      id: id,
      title: title,
      rightIcon: rightIcon,
      reward: reward,
      bTitle: bTitle,
      progress:progress ,
      completed: completed ?? this.completed,
    );
  }
}