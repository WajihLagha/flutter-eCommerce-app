
abstract class ChatLoginStates{}

class ChatLoginInitialState extends ChatLoginStates{}

class ChatLoginSuccessState extends ChatLoginStates{}
class ChatLoginLoadingState extends ChatLoginStates{}
class ChatLoginErrorState extends ChatLoginStates{}

class ChatLoginPasswordShown extends ChatLoginStates{}