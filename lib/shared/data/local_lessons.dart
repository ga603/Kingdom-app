import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';
import 'package:kingdom_kids/features/lessons/data/unit_model.dart';
import 'package:kingdom_kids/features/quizzes/data/question_model.dart';

class LocalLessons {
  // ---------------------------------------------------------------------------
  // INDIVIDUAL LESSON DEFINITIONS
  // ---------------------------------------------------------------------------

  static final LessonModel _creationLesson = LessonModel(
    id: 'gen_01',
    title: 'God Creates the World',
    reference: 'Genesis 1-2',
    iconEmoji: '🌍',
    content: 'In the beginning, God created the heavens and the earth. He spoke, and light appeared! Over six days, God created the oceans, the plants, the sun, the moon, the animals, and finally, the very first people: Adam and Eve. And God saw that it was very good.',
    memoryVerse: '"In the beginning God created the heavens and the earth." - Genesis 1:1',
    discussionPrompt: 'What is your favorite animal that God created, and why?',
    questions: [
      QuestionModel(
        id: 'q1',
        questionText: 'What did God create on the very first day?',
        options: ['Animals', 'Light', 'People', 'Plants'],
        correctAnswerIndex: 1,
        type: QuestionType.multipleChoice,
      ),
      QuestionModel(
        id: 'q2',
        questionText: 'God created the stars before He created the light.',
        options: ['True', 'False'],
        correctAnswerIndex: 1,
        type: QuestionType.trueFalse,
      ),
    ],
  );

  static final LessonModel _noahLesson = LessonModel(
    id: 'gen_02',
    title: 'Noah and the Giant Ark',
    reference: 'Genesis 6-9',
    iconEmoji: '⛵',
    content: 'God told Noah to build a massive boat called an Ark because a great flood was coming. Noah listened to God and built the Ark, gathering two of every kind of animal to keep them safe. After the flood, God put a rainbow in the sky as a promise!',
    memoryVerse: '"I have set my rainbow in the clouds, and it will be the sign of the covenant." - Genesis 9:13',
    discussionPrompt: 'Why do you think it is important to listen to God, even when it seems difficult?',
    questions: [
      QuestionModel(
        id: 'q1',
        questionText: 'What did God place in the sky as a promise?',
        options: ['A star', 'A cloud', 'A rainbow', 'A bird'],
        correctAnswerIndex: 2,
        type: QuestionType.multipleChoice,
      ),
    ],
  );

  static final LessonModel _exodusStub = LessonModel(
    id: 'ex_01',
    title: 'Baby Moses in the River',
    reference: 'Exodus 2',
    iconEmoji: '🧺',
    content: 'To keep baby Moses safe, his mother placed him in a special basket and hid him in the tall grass along the edge of the river. God watched over Moses, and the Pharaoh’s daughter found him and raised him safely!',
    memoryVerse: '"The Lord is my strength and my defense; he has become my salvation." - Exodus 15:2',
    discussionPrompt: 'How did God protect baby Moses?',
    questions: [
      QuestionModel(
        id: 'q1',
        questionText: 'Where did Moses\' mother hide his basket?',
        options: ['In a cave', 'In the tall river grass', 'In a tree', 'In a desert tent'],
        correctAnswerIndex: 1,
        type: QuestionType.multipleChoice,
      ),
    ],
  );

  static final LessonModel _davidLesson = LessonModel(
    id: 'sam_01',
    title: 'David and the Giant Goliath',
    reference: '1 Samuel 17',
    iconEmoji: '🛡️',
    content: 'The Israelite army was terrified. Across the valley stood Goliath, a Philistine champion who was nearly ten feet tall! Every day, Goliath shouted insults at God\'s army, daring anyone to fight him. But all the soldiers were too scared.\n\nOne day, a young shepherd boy named David arrived at the camp to bring food to his older brothers. When David heard Goliath mocking God, he was shocked. "Who is this giant to defy the armies of the living God?" David asked.\n\nKing Saul tried to give David heavy armor, but it was too big. Instead, David walked down to the stream, picked up five smooth stones, and took his slingshot. As Goliath laughed at the boy, David shouted, "You come against me with sword and spear, but I come against you in the name of the Lord Almighty!"\n\nDavid put a stone in his sling, swung it around, and let it fly. The stone hit Goliath right on the forehead, and the giant crashed to the ground. God had given a young shepherd boy the victory over a mighty giant!',
    memoryVerse: '"The Lord who rescued me from the paw of the lion and the paw of the bear will rescue me from the hand of this Philistine." - 1 Samuel 17:37',
    discussionPrompt: 'David was small, but he trusted a very big God. When is a time you felt small or scared, and how did God help you?',
    questions: [
      QuestionModel(
        id: 'q1',
        questionText: 'How tall was the giant Goliath?',
        options: ['Five feet', 'Nearly ten feet tall', 'Twenty feet tall', 'As tall as a mountain'],
        correctAnswerIndex: 1,
        type: QuestionType.multipleChoice,
      ),
      QuestionModel(
        id: 'q2',
        questionText: 'Why did David go to the army camp?',
        options: ['To fight the giant', 'To bring food to his brothers', 'To see the king', 'To look for his lost sheep'],
        correctAnswerIndex: 1,
        type: QuestionType.multipleChoice,
      ),
      QuestionModel(
        id: 'q3',
        questionText: 'True or False: David wore King Saul\'s heavy armor into battle.',
        options: ['True', 'False'],
        correctAnswerIndex: 1,
        type: QuestionType.trueFalse,
      ),
      QuestionModel(
        id: 'q4',
        questionText: 'How many smooth stones did David pick up from the stream?',
        options: ['One', 'Three', 'Five', 'Ten'],
        correctAnswerIndex: 2,
        type: QuestionType.multipleChoice,
      ),
      QuestionModel(
        id: 'q5',
        questionText: 'Whose name did David fight in?',
        options: ['The name of the King', 'His own name', 'The name of the Lord Almighty', 'The name of Israel'],
        correctAnswerIndex: 2,
        type: QuestionType.multipleChoice,
      ),
    ],
  );

  static final LessonModel _danielLesson = LessonModel(
    id: 'dan_01',
    title: 'Daniel in the Lions\' Den',
    reference: 'Daniel 6',
    iconEmoji: '🦁',
    content: 'Daniel was a man who prayed to God three times a day. The king made a new law saying people could only pray to him. When Daniel kept praying to God, he was thrown into a pit of hungry lions! But God sent an angel to shut the lions\' mouths. The next morning, Daniel was completely safe!',
    memoryVerse: '"My God sent his angel, and he shut the mouths of the lions." - Daniel 6:22',
    discussionPrompt: 'Daniel kept praying even when it was dangerous. How can we be brave like Daniel?',
    questions: [
      QuestionModel(
        id: 'q1',
        questionText: 'How many times a day did Daniel pray?',
        options: ['One time', 'Two times', 'Three times', 'Ten times'],
        correctAnswerIndex: 2,
        type: QuestionType.multipleChoice,
      ),
    ],
  );

  // ---------------------------------------------------------------------------
  // CURRICULUM UNITS (THE MAIN DATA STRUCTURE)
  // ---------------------------------------------------------------------------

  static final List<UnitModel> curriculumUnits = [
    UnitModel(
      id: 'unit_01',
      title: 'In the Beginning',
      subtitle: 'The Book of Genesis',
      iconEmoji: '🌱',
      lessons: [_creationLesson, _noahLesson], 
    ),
    UnitModel(
      id: 'unit_02',
      title: 'The Great Rescue',
      subtitle: 'The Book of Exodus',
      iconEmoji: '🌊',
      lessons: [_exodusStub], 
    ),
    UnitModel(
      id: 'unit_03',
      title: 'Kings & Giants',
      subtitle: '1 & 2 Samuel',
      iconEmoji: '👑',
      lessons: [_davidLesson], 
    ),
    UnitModel(
      id: 'unit_04',
      title: 'Heroes of Faith',
      subtitle: 'Exile and Prophets',
      iconEmoji: '🛡️',
      lessons: [_danielLesson], 
    ),
  ];
}