import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = const [
    Story(
      'Your car has blown a tire on a winding road in the middle of nowhere with no cell phone reception. You decide to hitchhike.',
      'I\'ll hitchhike.',
      'I\'ll wait for the police.',
    ),
    Story(
      'You walk down the road. It is dark and cold. A stranger pulls over and asks if you need a ride.',
      'Get in the stranger\'s car.',
      'Say no thanks.',
    ),
    Story(
      'The stranger smiles. He says he is a serial killer. What do you do?',
      'Jump out of the car!',
      'Try to reason with him.',
    ),
    Story(
      'The stranger is angry. He drives away and leaves you alone on the road.',
      'Restart',
      '',
    ),
    Story(
      'You convince the stranger to turn around. A few miles later, you are safe.',
      'Restart',
      '',
    ),
    Story(
      'You jump out and roll safely into a ditch. The stranger drives away.',
      'Restart',
      '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;
  bool getShouldDisplayChoice2() => _storyNumber < 3;

  void nextStory(int choiceNumber) {
    if (_storyNumber == 0) {
      _storyNumber = choiceNumber == 1 ? 2 : 1;
    } else if (_storyNumber == 1) {
      _storyNumber = choiceNumber == 1 ? 2 : 3;
    } else if (_storyNumber == 2) {
      _storyNumber = choiceNumber == 1 ? 5 : 4;
    } else {
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool getStoryIsFinished() => _storyNumber >= 3;
}
