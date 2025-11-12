abstract class NewsStates {}

class NewsInitialState extends NewsStates {}

class NewsChangeButtonNavBar extends NewsStates {}

class NewsLodingState extends NewsStates {}
class NewsBusinessSuccessState extends NewsStates {}
class NewsBusinessErrorState extends NewsStates {
  Error error;
  NewsBusinessErrorState(this.error);
}

class NewsSportsLodingState extends NewsStates {}
class NewsSportsSuccessState extends NewsStates {}
class NewsSportsErrorState extends NewsStates {
  Error error;
  NewsSportsErrorState(this.error);
}

class NewsSienceLodingState extends NewsStates {}
class NewsSienceSuccessState extends NewsStates {}
class NewsSienceErrorState extends NewsStates {
  Error error;
  NewsSienceErrorState(this.error);
}

class NewsSearchLodingState extends NewsStates {}
class NewsSearchSuccessState extends NewsStates {}
class NewsSearchErrorState extends NewsStates {
  Error error;
  NewsSearchErrorState(this.error);
}

class NewsChangeThemeState extends NewsStates {}