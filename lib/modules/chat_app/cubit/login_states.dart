import 'package:flutter_projects/models/shop_models/shop_login_model.dart';

abstract class ChatLoginStates{}

class ChatLoginInitialState extends ChatLoginStates{}

class ChatLoginSuccessState extends ChatLoginStates{}
class ChatLoginLoadingState extends ChatLoginStates{}
class ChatLoginErrorState extends ChatLoginStates{}

class ChatLoginPasswordShown extends ChatLoginStates{}