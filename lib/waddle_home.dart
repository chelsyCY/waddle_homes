import 'dart:async';

import 'package:flame/camera.dart';
import 'package:flame/game.dart';
import 'package:flame/widgets.dart';
import 'package:waddle_home/level.dart';

class WaddleHome extends FlameGame{
  
  late final CameraComponent cam;
  final waddle = Level();

  @override
  FutureOr<void> onLoad() {
    cam = CameraComponent.withFixedResolution(world:waddle, width:640, height: 360);
    cam.viewfinder.zoom = 1.0;
    cam.viewfinder.anchor = Anchor.topLeft;
    world=waddle;
    addAll([cam,world]);
    return super.onLoad();
  }

}