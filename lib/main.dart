import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
void main() {
  runApp(const StillSpaceApp());
}


class StillSpaceApp extends StatefulWidget {
  const StillSpaceApp({super.key});

  @override
  State<StillSpaceApp> createState() => _StillSpaceAppState();
}
class _StillSpaceAppState extends State<StillSpaceApp> {
  ThemeMode _themeMode = ThemeMode.system;

  Future<void> changeTheme(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('app_theme', mode.name);

    if (!mounted) return;

    setState(() {
      _themeMode = mode;
    });
  }
@override
void initState() {
  super.initState();
  loadTheme();
}

Future<void> loadTheme() async {
  final prefs = await SharedPreferences.getInstance();

  final savedTheme = prefs.getString('app_theme');

  if (!mounted) return;

  setState(() {
    if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }
  });
}
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StillSpace',
      debugShowCheckedModeBanner: false,

      themeMode: _themeMode,

      // LIGHT MODE
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF91A995),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF2EDE2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF2EDE2),
          foregroundColor: Color(0xFF30363D),
          elevation: 0,
        ),
      ),

      // DARK MODE
    darkTheme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF78977F),
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: const Color(0xFF26352D),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF26352D),
    foregroundColor: Color(0xFFF6F8F4),
    elevation: 0,
  ),
),

      home: HomeScreen(
  onThemeChanged: changeTheme,
),
    );
  }
}
class HomeScreen extends StatelessWidget {
  final ValueChanged<ThemeMode> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
  });

  static const List<String> dailyMessages = [
    'You do not have to figure everything out today.',
    'Small steps still move you forward.',
    'Give yourself permission to pause.',
    'Every day is a fresh opportunity.',
    'You deserve kindness, including from yourself.',
    'Take things one moment at a time.',
    'Progress does not have to be perfect.',
    'It is okay to take things slowly.',
  ];

  String get todaysMessage {
    final day = DateTime.now().difference(
      DateTime(DateTime.now().year, 1, 1),
    ).inDays;

    return dailyMessages[day % dailyMessages.length];
  }

  final List<Map<String, dynamic>> moods = const [
    {'name': 'Calm', 'emoji': '😌', 'activities': ['Gratitude Moment', 'Mindful Walking', 'Positive Reflection']},
    {'name': 'Happy', 'emoji': '😊', 'activities': ['Happy Memories', 'Celebrate Yourself', 'Share Kindness']},
    {'name': 'Okay', 'emoji': '🙂', 'activities': ['Daily Reflection', 'Gentle Stretching', 'Mindful Breathing']},
    {'name': 'Anxious', 'emoji': '😟', 'activities': ['Breathing Exercise', '5 Senses Grounding', 'Calm Thoughts']},
    {'name': 'Low', 'emoji': '😔', 'activities': ['Small Positive Steps', 'Self Kindness', 'Reach Out to Someone']},
  ];
  @override
  Widget build(BuildContext context) {
    const cardColors = [
      Color(0xFFE8F0E8),
      Color(0xFFF1EEE3),
      Color(0xFFE9EFF0),
      Color(0xFFF2E9E5),
      Color(0xFFEDEAF2),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 15),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      'StillSpace 🌿',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Color(0xFF526F5C),
      ),
    ),
    IconButton(
      icon: const Icon(
        Icons.settings,
        color: Color(0xFF526F5C),
        size: 28,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SettingsScreen(
              onThemeChanged: onThemeChanged,
            ),
          ),
        );
      },
    ),
  ],
),

const SizedBox(height: 18),

Card(
  color: const Color(0xFFE8F0E8),
  child: Padding(
    padding: const EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'A thought for today 🌿',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF526F5C),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          todaysMessage,
          style: const TextStyle(
            fontSize: 17,
            color: Color(0xFF354B3B),
          ),
        ),
      ],
    ),
  ),
),

const SizedBox(height: 20),

            
            const SizedBox(height: 8),

            const Text(
              'A little space for yourself.',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF68776B),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFE4EDE4),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Take a breath. You are here. 🌱',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF405D49),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'You deserve a moment of peace. '
                    'Take things one step at a time.',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF526F5C),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'How are you feeling today?',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF354B3B),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Choose the feeling that best describes your day.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF68776B),
              ),
            ),

            const SizedBox(height: 18),

            ...moods.asMap().entries.map((entry) {
              final mood = entry.value;
              final cardColor =
                  cardColors[entry.key % cardColors.length];

              return Card(
                color: cardColor,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  leading: Text(
                    mood['emoji'],
                    style: const TextStyle(fontSize: 32),
                  ),
                  title: Text(
                    mood['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF354B3B),
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 17,
                    color: Color(0xFF526F5C),
                  ),
                  onTap: () async {
                    final prefs =
                        await SharedPreferences.getInstance();

                    final history =
                        prefs.getStringList('mood_history') ?? [];

                    final now = DateTime.now();

                    final today =
                        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

                    final selectedMood =
                        mood['name'].toString();

                    history.removeWhere(
                      (entry) => entry.startsWith('$today|'),
                    );

                    history.add('$today|$selectedMood');

                    await prefs.setStringList(
                      'mood_history',
                      history,
                    );

                    if (!context.mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ActivitiesScreen(
                          mood: selectedMood,
                          activities:
                              List<String>.from(mood['activities']),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'One moment at a time. 💚',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF68776B),
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}


class ActivitiesScreen extends StatelessWidget {
  final String mood;
  final List<String> activities;

  const ActivitiesScreen({
    super.key,
    required this.mood,
    required this.activities,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$mood Activities')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Activities for when you feel $mood.',
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          ...activities.map((activity) => Card(
            child: ListTile(
              leading: const Icon(Icons.spa),
              title: Text(activity),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) {
     if (activity == 'Gratitude Moment') {
  return const GratitudeScreen();
}

if (activity == 'Mindful Walking') {
  return const MindfulWalkingScreen();
}

if (activity == 'Mindful Breathing') {
  return const BreathingScreen();
}

if (activity == 'Positive Reflection') {
  return const PositiveReflectionScreen();
}
 if (activity == 'Daily Reflection') {
  return const DailyReflectionScreen();
}   
  if (activity == 'Happy Memories') {
  return const HappyMemoriesScreen();
}     
 if (activity == 'Celebrate Yourself') {
  return const CelebrateYourselfScreen();
}       
if (activity == 'Share Kindness') {
  return const ShareKindnessScreen();
}
  if (activity == 'Calm Thoughts') {
  return const CalmThoughtsScreen();
}      
return ActivityDetailScreen(title: activity);
      },
    ),
  );
},
            ),
          )),
        ],
      ),
    );
  }
}


class GratitudeScreen extends StatefulWidget {
  const GratitudeScreen({super.key});

  @override
  State<GratitudeScreen> createState() =>
      _GratitudeScreenState();
}

class _GratitudeScreenState extends State<GratitudeScreen> {
  final TextEditingController firstController =
      TextEditingController();

  final TextEditingController secondController =
      TextEditingController();

  final TextEditingController thirdController =
      TextEditingController();

  List<Map<String, dynamic>> savedEntries = [];

  @override
  void initState() {
    super.initState();
    loadEntries();
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    thirdController.dispose();
    super.dispose();
  }

  Future<void> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();

    final entries =
        prefs.getStringList('gratitude_entries') ?? [];

    final loaded = <Map<String, dynamic>>[];

    for (final entry in entries) {
      try {
        loaded.add(
          Map<String, dynamic>.from(jsonDecode(entry)),
        );
      } catch (_) {
        // Skip an unreadable entry.
      }
    }

    if (!mounted) return;

    setState(() {
      savedEntries = loaded.reversed.toList();
    });
  }

  Future<void> saveGratitude() async {
    final first = firstController.text.trim();
    final second = secondController.text.trim();
    final third = thirdController.text.trim();

    if (first.isEmpty || second.isEmpty || third.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all three entries.'),
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    final entries =
        prefs.getStringList('gratitude_entries') ?? [];

    final newEntry = {
      'date': DateTime.now().toIso8601String(),
      'first': first,
      'second': second,
      'third': third,
    };

    entries.add(jsonEncode(newEntry));

    await prefs.setStringList(
      'gratitude_entries',
      entries,
    );

    if (!mounted) return;

    setState(() {
      savedEntries.insert(0, newEntry);
    });

    firstController.clear();
    secondController.clear();
    thirdController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your gratitude has been saved! 🌿'),
      ),
    );
  }

  Widget gratitudeField(
    String label,
    String hint,
    TextEditingController controller,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.teal),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: hint,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gratitude Moment 🌿'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Find joy in the little things.',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Take a moment to think about three things '
            'you appreciate today. They can be big or small.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          gratitudeField(
            '1. Something I appreciate',
            'I am grateful for...',
            firstController,
            Icons.favorite_outline,
          ),

          gratitudeField(
            '2. Someone I appreciate',
            'I appreciate...',
            secondController,
            Icons.people_outline,
          ),

          gratitudeField(
            '3. Something that made me happy',
            'One good moment was...',
            thirdController,
            Icons.wb_sunny_outlined,
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: saveGratitude,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save Gratitude'),
            ),
          ),

          const SizedBox(height: 35),

          const Text(
            'My Gratitude Journal 🌱',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          if (savedEntries.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'Your saved gratitude moments will appear here.',
                ),
              ),
            ),

          ...savedEntries.map((entry) {
            final date = DateTime.parse(entry['date']);

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                leading: const Icon(
                  Icons.spa,
                  color: Colors.teal,
                ),
                title: Text(
                  '${date.day}/${date.month}/${date.year}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: const Text('View your gratitude'),
                childrenPadding:
                    const EdgeInsets.all(16),
                children: [
                  ListTile(
                    title: const Text('I appreciate'),
                    subtitle: Text(entry['first']),
                  ),
                  ListTile(
                    title: const Text('Someone I appreciate'),
                    subtitle: Text(entry['second']),
                  ),
                  ListTile(
                    title: const Text('A happy moment'),
                    subtitle: Text(entry['third']),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class MindfulWalkingScreen extends StatefulWidget {
  const MindfulWalkingScreen({super.key});

  @override
  State<MindfulWalkingScreen> createState() =>
      _MindfulWalkingScreenState();
}

class _MindfulWalkingScreenState
    extends State<MindfulWalkingScreen> {
  int currentStep = 0;
  bool isIndoor = false;

  final TextEditingController reflectionController =
      TextEditingController();

  final List<Map<String, String>> stages = [
    {
      'title': 'Begin Gently 🌿',
      'description':
          'Find a comfortable place to walk, indoors or outdoors. '
          'Move at your own natural pace. There is no rush.',
      'prompt': 'Take a moment to settle into the present.'
    },
    {
      'title': 'Notice What You See 👀',
      'description':
          'Look around gently. Notice the colours, shapes, '
          'patterns and little details around you.',
      'prompt': 'What is one interesting thing you can see?'
    },
    {
      'title': 'Listen Carefully 👂',
      'description':
          'Pause somewhere safe. Notice the sounds around you. '
          'They might be birds, wind, voices or quiet sounds.',
      'prompt': 'What sounds can you hear?'
    },
    {
      'title': 'Notice How You Feel 🌱',
      'description':
          'Notice the feeling of your feet as you move. '
          'Pay attention to the air and the space around you.',
      'prompt': 'What do you notice about this moment?'
    },
    {
      'title': 'Finish With Gratitude 💚',
      'description':
          'Slow down and take a comfortable pause. '
          'Think of one small thing you appreciated during this activity.',
      'prompt': 'What is one thing you enjoyed?'
    },
  ];

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
  }

  void nextStep() {
    if (currentStep < stages.length - 1) {
      setState(() {
        currentStep++;
      });
    } else {
      setState(() {
        currentStep++;
      });
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  void finishActivity() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Well done! 🌿'),
        content: const Text(
          'You completed your Mindful Walking activity. '
          'Thank yourself for taking this little moment.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(this.context);
            },
            child: const Text('Finish'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool completed = currentStep >= stages.length;
    final double progress =
        completed ? 1.0 : (currentStep + 1) / stages.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mindful Walking 🌿'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          if (!completed) ...[
            const Text(
              'Take a gentle moment for yourself.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Choose a safe place and move at a pace '
              'that feels comfortable. You can also do '
              'this activity while standing or sitting.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 22),

            Card(
              child: SwitchListTile(
                title: const Text('Indoor activity'),
                subtitle: const Text(
                  'Choose this if you are staying indoors.',
                ),
                value: isIndoor,
                onChanged: (value) {
                  setState(() {
                    isIndoor = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 12),

            Text(
              'Step ${currentStep + 1} of ${stages.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stages[currentStep]['title']!,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      stages[currentStep]['description']!,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        stages[currentStep]['prompt']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousStep,
                      child: const Text('Previous'),
                    ),
                  ),
                if (currentStep > 0)
                  const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: nextStep,
                    child: Text(
                      currentStep == stages.length - 1
                          ? 'Finish Activity'
                          : 'Next Step',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.spa,
              size: 75,
              color: Colors.teal,
            ),
            const SizedBox(height: 20),
            const Text(
              'You made time for yourself! 💚',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Before you finish, take a moment to reflect '
              'on your experience.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: reflectionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'My reflection',
                hintText: 'I noticed...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: finishActivity,
                child: const Text('Complete Activity'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class PositiveReflectionScreen extends StatefulWidget {
  const PositiveReflectionScreen({super.key});

  @override
  State<PositiveReflectionScreen> createState() =>
      _PositiveReflectionScreenState();
}

class _PositiveReflectionScreenState
    extends State<PositiveReflectionScreen> {

  int currentPrompt = 0;

  final TextEditingController reflectionController =
      TextEditingController();

  final List<String> prompts = [
    'What is one good thing that happened today? 🌸',
    'What is something you appreciate about yourself? 💚',
    'What is a small moment that made you happy? ☀️',
    'What is something you are looking forward to? 🌿',
    'What is one kind thing you can tell yourself today? 💛',
  ];

  final List<String> reflections = [];

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
  }

  void nextPrompt() {
    reflections.add(reflectionController.text.trim());

    if (currentPrompt < prompts.length - 1) {
      setState(() {
        currentPrompt++;
        reflectionController.clear();
      });
    } else {
      setState(() {
        currentPrompt++;
      });
    }
  }

  void previousPrompt() {
    if (currentPrompt > 0) {
      setState(() {
        currentPrompt--;
        reflectionController.text =
            reflections[currentPrompt];
        reflections.removeLast();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool completed = currentPrompt >= prompts.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Positive Reflection 🌸'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (!completed) ...[
            const Text(
              'Make space for positive thoughts.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Take your time. There are no right or wrong answers. '
              'Simply reflect on the little things that matter.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentPrompt + 1) / prompts.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Reflection ${currentPrompt + 1} of ${prompts.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Text(
                  prompts[currentPrompt],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: reflectionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write your thoughts here...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentPrompt > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousPrompt,
                      child: const Text('Previous'),
                    ),
                  ),

                if (currentPrompt > 0)
                  const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: nextPrompt,
                    child: Text(
                      currentPrompt == prompts.length - 1
                          ? 'Complete'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.local_florist,
              size: 75,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            const Text(
              'You did something wonderful! 💚',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Thank yourself for taking time to reflect. '
              'Remember that small positive moments matter.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 25),

            FilledButton(
              onPressed: () {
                setState(() {
                  currentPrompt = 0;
                  reflections.clear();
                  reflectionController.clear();
                });
              },
              child: const Text('Reflect Again'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back to Activities'),
            ),
          ],
        ],
      ),
    );
  }
}

class DailyReflectionScreen extends StatefulWidget {
  const DailyReflectionScreen({super.key});

  @override
  State<DailyReflectionScreen> createState() =>
      _DailyReflectionScreenState();
}

class _DailyReflectionScreenState extends State<DailyReflectionScreen> {
  final TextEditingController answerController = TextEditingController();

  final List<String> questions = [
    'What is one thing you are grateful for today?',
    'What made you smile today?',
    'What is something you learned about yourself?',
    'What is one challenge you handled today?',
    'What is one thing you hope for tomorrow?',
  ];

  int currentQuestion = 0;
  final List<String> answers = List.filled(5, '');
  bool completed = false;
  bool saving = false;

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  Future<void> saveReflection() async {
    if (saving) return;

    setState(() {
      saving = true;
    });

    final prefs = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> entries = [];

    final savedData = prefs.getString('daily_reflection_entries');

    if (savedData != null) {
      try {
        final decoded = jsonDecode(savedData) as List;
        entries = decoded
            .map((entry) => Map<String, dynamic>.from(entry))
            .toList();
      } catch (_) {
        entries = [];
      }
    }

    final now = DateTime.now();

    entries.insert(0, {
      'date': now.toIso8601String(),
      'answers': List<String>.from(answers),
    });

    await prefs.setString(
      'daily_reflection_entries',
      jsonEncode(entries),
    );

    if (!mounted) return;

    setState(() {
      saving = false;
      completed = true;
    });
  }

  void nextQuestion() {
    final answer = answerController.text.trim();

    if (answer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please write your reflection first.'),
        ),
      );
      return;
    }

    answers[currentQuestion] = answer;

    if (currentQuestion == questions.length - 1) {
      saveReflection();
    } else {
      setState(() {
        currentQuestion++;
        answerController.text = answers[currentQuestion];
      });
    }
  }

  void previousQuestion() {
    if (currentQuestion == 0) return;

    answers[currentQuestion] = answerController.text;

    setState(() {
      currentQuestion--;
      answerController.text = answers[currentQuestion];
    });
  }

  void startAgain() {
    setState(() {
      currentQuestion = 0;
      completed = false;
      for (int i = 0; i < answers.length; i++) {
        answers[i] = '';
      }
      answerController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Reflection'),
        actions: [
          IconButton(
            tooltip: 'My Reflection Journal',
            icon: const Icon(Icons.menu_book),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const DailyReflectionJournalScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: completed
            ? Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        size: 75,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Reflection Saved!',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Thank you for taking a moment for yourself today.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.menu_book),
                          label: const Text('Open My Reflection Journal'),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const DailyReflectionJournalScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: startAgain,
                        child: const Text('Start Another Reflection'),
                      ),
                    ],
                  ),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Take a moment for yourself 🌿',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'There is no right or wrong answer. Just be honest with yourself.',
                    style: TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 25),
                  LinearProgressIndicator(
                    value: (currentQuestion + 1) / questions.length,
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Question ${currentQuestion + 1} of ${questions.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    questions[currentQuestion],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: TextField(
                      controller: answerController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        hintText: 'Write your thoughts here...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        filled: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      if (currentQuestion > 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: previousQuestion,
                            child: const Text('Back'),
                          ),
                        ),
                      if (currentQuestion > 0)
                        const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: saving ? null : nextQuestion,
                          child: saving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  currentQuestion == questions.length - 1
                                      ? 'Complete'
                                      : 'Next',
                                ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class DailyReflectionJournalScreen extends StatefulWidget {
  const DailyReflectionJournalScreen({super.key});

  @override
  State<DailyReflectionJournalScreen> createState() =>
      _DailyReflectionJournalScreenState();
}

class _DailyReflectionJournalScreenState
    extends State<DailyReflectionJournalScreen> {
  List<Map<String, dynamic>> entries = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadEntries();
  }

  Future<void> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString('daily_reflection_entries');

    List<Map<String, dynamic>> loadedEntries = [];

    if (savedData != null) {
      try {
        final decoded = jsonDecode(savedData) as List;
        loadedEntries = decoded
            .map((entry) => Map<String, dynamic>.from(entry))
            .toList();
      } catch (_) {
        loadedEntries = [];
      }
    }

    if (!mounted) return;

    setState(() {
      entries = loadedEntries;
      loading = false;
    });
  }

  Future<void> deleteEntry(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete reflection?'),
        content: const Text(
          'This reflection will be permanently removed from your journal.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      entries.removeAt(index);
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'daily_reflection_entries',
      jsonEncode(entries),
    );
  }

  String formatDate(String dateString) {
    final date = DateTime.parse(dateString).toLocal();

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  void openEntry(Map<String, dynamic> entry) {
    final savedAnswers = List<String>.from(entry['answers']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(formatDate(entry['date'])),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < savedAnswers.length; i++) ...[
                  Text(
                    'Question ${i + 1}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(savedAnswers[i]),
                  const SizedBox(height: 18),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reflection Journal'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : entries.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 70,
                        ),
                        SizedBox(height: 18),
                        Text(
                          'Your journal is empty',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Complete a Daily Reflection and your saved entries will appear here.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final entry = entries[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.edit_note),
                        ),
                        title: Text(
                          formatDate(entry['date']),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: const Text('Tap to read your reflection'),
                        trailing: IconButton(
                          tooltip: 'Delete reflection',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => deleteEntry(index),
                        ),
                        onTap: () => openEntry(entry),
                      ),
                    );
                  },
                ),
    );
  }
}


class HappyMemoriesScreen extends StatefulWidget {
  const HappyMemoriesScreen({super.key});

  @override
  State<HappyMemoriesScreen> createState() =>
      _HappyMemoriesScreenState();
}

class _HappyMemoriesScreenState
    extends State<HappyMemoriesScreen> {

  int currentQuestion = 0;

  final TextEditingController memoryController =
      TextEditingController();

  final List<String> questions = [
    'What is one moment that made you smile recently? 😊',
    'Who is someone who makes you feel appreciated? 💚',
    'What is a fun experience you would love to remember? 🌸',
    'What is a small achievement you are proud of? 🌟',
    'What is one beautiful moment you hope to experience again? 🌿',
  ];

  final List<String> memories = [];

  @override
  void dispose() {
    memoryController.dispose();
    super.dispose();
  }

  void nextQuestion() {
    memories.add(memoryController.text.trim());

    setState(() {
      currentQuestion++;
      memoryController.clear();
    });
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        memoryController.text = memories[currentQuestion];
        memories.removeLast();
      });
    }
  }

  void restartActivity() {
    setState(() {
      currentQuestion = 0;
      memories.clear();
      memoryController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool completed =
        currentQuestion >= questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Happy Memories 😊'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (!completed) ...[
            const Text(
              'Remember the little things. 💚',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Take a gentle moment to revisit '
              'experiences that brought you joy. '
              'Write as much or as little as you like.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentQuestion + 1) /
                  questions.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Memory ${currentQuestion + 1} '
              'of ${questions.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Text(
                  questions[currentQuestion],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: memoryController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write about your memory...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentQuestion > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousQuestion,
                      child: const Text('Previous'),
                    ),
                  ),

                if (currentQuestion > 0)
                  const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: nextQuestion,
                    child: Text(
                      currentQuestion ==
                              questions.length - 1
                          ? 'Complete'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.favorite,
              size: 75,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            const Text(
              'Beautiful Memories! 💚',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Thank yourself for taking time '
              'to appreciate meaningful moments. '
              'Keep making room for new memories.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 25),

            FilledButton(
              onPressed: restartActivity,
              child: const Text('Remember Again'),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Activities'),
            ),
          ],
        ],
      ),
    );
  }
}

class CelebrateYourselfScreen extends StatefulWidget {
  const CelebrateYourselfScreen({super.key});

  @override
  State<CelebrateYourselfScreen> createState() =>
      _CelebrateYourselfScreenState();
}

class _CelebrateYourselfScreenState
    extends State<CelebrateYourselfScreen> {

  int currentQuestion = 0;

  final TextEditingController answerController =
      TextEditingController();

  final List<String> questions = [
    'What is something you accomplished recently? 🌟',
    'What is a challenge you handled well? 💚',
    'What is something you have learned about yourself? 🌱',
    'What is one quality you appreciate about yourself? 🌸',
    'What is one small achievement you want to celebrate today? 🎉',
  ];

  final List<String> answers = [];

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  void nextQuestion() {
    answers.add(answerController.text.trim());

    setState(() {
      currentQuestion++;
      answerController.clear();
    });
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        answerController.text = answers[currentQuestion];
        answers.removeLast();
      });
    }
  }

  void restartActivity() {
    setState(() {
      currentQuestion = 0;
      answers.clear();
      answerController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool completed =
        currentQuestion >= questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Celebrate Yourself 🎉'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (!completed) ...[
            const Text(
              'Every little achievement matters! 💚',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Take some time to recognise your efforts, '
              'growth and the little things you have '
              'accomplished. You deserve to appreciate '
              'your progress.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentQuestion + 1) /
                  questions.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Question ${currentQuestion + 1} '
              'of ${questions.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Text(
                  questions[currentQuestion],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: answerController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write your answer here...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentQuestion > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousQuestion,
                      child: const Text('Previous'),
                    ),
                  ),

                if (currentQuestion > 0)
                  const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: nextQuestion,
                    child: Text(
                      currentQuestion ==
                              questions.length - 1
                          ? 'Complete'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.celebration,
              size: 80,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            const Text(
              'You Are Worth Celebrating! 🎉',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Take pride in the progress you have made. '
              'Every step, no matter how small, '
              'is worth recognising.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 25),

            FilledButton(
              onPressed: restartActivity,
              child: const Text('Celebrate Again'),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Activities'),
            ),
          ],
        ],
      ),
    );
  }
}

class ShareKindnessScreen extends StatefulWidget {
  const ShareKindnessScreen({super.key});

  @override
  State<ShareKindnessScreen> createState() =>
      _ShareKindnessScreenState();
}

class _ShareKindnessScreenState
    extends State<ShareKindnessScreen> {

  int currentStep = 0;

  final TextEditingController reflectionController =
      TextEditingController();

  final List<Map<String, String>> activities = [
    {
      'title': 'Offer Encouragement 💚',
      'description':
          'Think of someone who might appreciate '
          'a few encouraging words. Write something '
          'kind you could say to them.',
      'prompt': 'What encouraging words would you share?'
    },
    {
      'title': 'Show Appreciation 🌸',
      'description':
          'Think about someone who has helped you '
          'or made your day better. Consider telling '
          'them how much you appreciate them.',
      'prompt': 'Who would you like to appreciate?'
    },
    {
      'title': 'Share Your Time 🌿',
      'description':
          'Think of a simple way to spend quality time '
          'with someone, such as having a conversation '
          'or listening to them.',
      'prompt': 'How could you make time for someone?'
    },
    {
      'title': 'Help Someone ☀️',
      'description':
          'Consider a small, safe and thoughtful way '
          'to help someone in your everyday life.',
      'prompt': 'What helpful action could you take?'
    },
    {
      'title': 'Reflect on Kindness 💛',
      'description':
          'Think about how small acts of kindness '
          'can make everyday experiences better.',
      'prompt': 'What does kindness mean to you?'
    },
  ];

  final List<String> responses = [];

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
  }

  void nextStep() {
    responses.add(reflectionController.text.trim());

    setState(() {
      currentStep++;
      reflectionController.clear();
    });
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
        reflectionController.text = responses[currentStep];
        responses.removeLast();
      });
    }
  }

  void restartActivity() {
    setState(() {
      currentStep = 0;
      responses.clear();
      reflectionController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool completed = currentStep >= activities.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Share Kindness 💚'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (!completed) ...[
            const Text(
              'A little kindness goes a long way.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Explore simple ways to bring kindness '
              'into everyday life. Choose actions that '
              'feel comfortable and appropriate.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentStep + 1) / activities.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Activity ${currentStep + 1} of ${activities.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activities[currentStep]['title']!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      activities[currentStep]['description']!,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 22),

                    Text(
                      activities[currentStep]['prompt']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: reflectionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write your thoughts here...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousStep,
                      child: const Text('Previous'),
                    ),
                  ),

                if (currentStep > 0)
                  const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: nextStep,
                    child: Text(
                      currentStep == activities.length - 1
                          ? 'Complete'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.volunteer_activism,
              size: 80,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            const Text(
              'Kindness Starts With You! 💚',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Thank yourself for taking time to '
              'think about others. Even small acts '
              'of kindness can make a difference.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 25),

            FilledButton(
              onPressed: restartActivity,
              child: const Text('Try Again'),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Activities'),
            ),
          ],
        ],
      ),
    );
  }
}

class CalmThoughtsScreen extends StatefulWidget {
  const CalmThoughtsScreen({super.key});

  @override
  State<CalmThoughtsScreen> createState() =>
      _CalmThoughtsScreenState();
}

class _CalmThoughtsScreenState
    extends State<CalmThoughtsScreen> {

  int currentStep = 0;

  final TextEditingController thoughtController =
      TextEditingController();

  final List<Map<String, String>> steps = [
    {
      'title': 'Pause for a Moment 🌿',
      'description':
          'Find a comfortable and safe place. '
          'Allow yourself a moment without rushing. '
          'You do not need to solve everything right now.',
      'prompt': 'What would help you feel more comfortable right now?'
    },
    {
      'title': 'Notice Your Surroundings 👀',
      'description':
          'Look around gently. Notice the colours, '
          'shapes and objects around you.',
      'prompt': 'Name one thing you can see.'
    },
    {
      'title': 'Listen to the Present 👂',
      'description':
          'Notice the sounds around you. '
          'You might hear birds, voices, music '
          'or the quiet sounds of everyday life.',
      'prompt': 'What is one sound you can hear?'
    },
    {
      'title': 'Take a Comfortable Breath 💚',
      'description':
          'Breathe naturally and comfortably. '
          'Allow your shoulders to relax if that feels good.',
      'prompt': 'What do you notice after pausing for a moment?'
    },
    {
      'title': 'Choose a Gentle Next Step 🌸',
      'description':
          'Think about one small, manageable thing '
          'you could do next. It is okay to take things slowly.',
      'prompt': 'What is one gentle next step you could take?'
    },
  ];

  final List<String> reflections = [];

  @override
  void dispose() {
    thoughtController.dispose();
    super.dispose();
  }

  void nextStep() {
    reflections.add(thoughtController.text.trim());

    setState(() {
      currentStep++;
      thoughtController.clear();
    });
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
        thoughtController.text = reflections[currentStep];
        reflections.removeLast();
      });
    }
  }

  void restartActivity() {
    setState(() {
      currentStep = 0;
      reflections.clear();
      thoughtController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool completed = currentStep >= steps.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calm Thoughts 🌿'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (!completed) ...[
            const Text(
              'Give yourself a little breathing space.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Move through these gentle exercises '
              'at your own pace. You can skip writing '
              'if you prefer simply to reflect.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentStep + 1) / steps.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Step ${currentStep + 1} of ${steps.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      steps[currentStep]['title']!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      steps[currentStep]['description']!,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 22),

                    Text(
                      steps[currentStep]['prompt']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: thoughtController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Write your thoughts here (optional)...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                if (currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: previousStep,
                      child: const Text('Previous'),
                    ),
                  ),

                if (currentStep > 0)
                  const SizedBox(width: 12),

                Expanded(
                  child: FilledButton(
                    onPressed: nextStep,
                    child: Text(
                      currentStep == steps.length - 1
                          ? 'Complete'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            const Icon(
              Icons.spa,
              size: 80,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            const Text(
              'You Made Space for Yourself 💚',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Thank yourself for taking this moment. '
              'Remember that you can return to these '
              'gentle exercises whenever you need them.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 25),

            FilledButton(
              onPressed: restartActivity,
              child: const Text('Start Again'),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Activities'),
            ),
          ],
        ],
      ),
    );
  }
}


class SmallPositiveStepsScreen extends StatefulWidget {
  const SmallPositiveStepsScreen({super.key});

  @override
  State<SmallPositiveStepsScreen> createState() =>
      _SmallPositiveStepsScreenState();
}

class _SmallPositiveStepsScreenState
    extends State<SmallPositiveStepsScreen> {
  final List<String> steps = [
    'Drink a glass of water',
    'Step outside for some fresh air',
    'Listen to a song you enjoy',
    'Tidy one small area',
    'Write down something you appreciate',
    'Take a few comfortable breaths',
  ];

  final Set<int> completedSteps = {};
  final TextEditingController reflectionController =
      TextEditingController();

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = completedSteps.length / steps.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Small Positive Steps'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Small steps still count 🌱',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'You do not have to do everything at once. '
              'Choose one small thing that feels manageable today.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your progress',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 9,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${completedSteps.length} of ${steps.length} steps completed',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Choose a small step',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ...List.generate(steps.length, (index) {
              final isCompleted =
                  completedSteps.contains(index);

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: isCompleted,
                  activeColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    steps[index],
                    style: TextStyle(
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        completedSteps.add(index);
                      } else {
                        completedSteps.remove(index);
                      }
                    });
                  },
                ),
              );
            }),

            const SizedBox(height: 20),
            const Text(
              'A little reflection',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'How did taking a small step make you feel?',
            ),
            const SizedBox(height: 10),

            TextField(
              controller: reflectionController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Write your thoughts here...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (completedSteps.isEmpty &&
                      reflectionController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Choose a step or write a reflection first.',
                        ),
                      ),
                    );
                    return;
                  }

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Well done! 🌿'),
                      content: const Text(
                        'Every small step matters. '
                        'Give yourself credit for showing up today.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Continue'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Finish Activity'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    completedSteps.clear();
                    reflectionController.clear();
                  });
                },
                child: const Text('Start Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SelfKindnessScreen extends StatefulWidget {
  const SelfKindnessScreen({super.key});

  @override
  State<SelfKindnessScreen> createState() =>
      _SelfKindnessScreenState();
}

class _SelfKindnessScreenState
    extends State<SelfKindnessScreen> {
  final List<String> reminders = [
    'I am allowed to learn at my own pace.',
    'I do not have to be perfect.',
    'My feelings deserve kindness.',
    'Rest is important too.',
    'I can take things one step at a time.',
  ];

  int selectedReminder = -1;
  final TextEditingController messageController =
      TextEditingController();

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Self Kindness'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Be gentle with yourself 🌷',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Take a moment to practise speaking to yourself '
              'with the same kindness you would offer someone else.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),

            const Text(
              'Choose a kind reminder',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ...List.generate(reminders.length, (index) {
              final selected = selectedReminder == index;

              return Card(
                color: selected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                child: ListTile(
                  leading: Icon(
                    selected
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                  title: Text(reminders[index]),
                  trailing: selected
                      ? const Icon(Icons.check_circle)
                      : const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    setState(() {
                      selectedReminder = index;
                    });
                  },
                ),
              );
            }),

            const SizedBox(height: 24),
            const Text(
              'Write yourself a kind message',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'What is something supportive you would like '
              'to tell yourself today?',
            ),
            const SizedBox(height: 12),

            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Write your kind message here...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (selectedReminder == -1 &&
                      messageController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Choose a reminder or write a message first.',
                        ),
                      ),
                    );
                    return;
                  }

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('A moment of kindness 🌿'),
                      content: const Text(
                        'Thank you for taking time to treat yourself '
                        'with kindness. Carry that gentle reminder '
                        'with you today.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.favorite),
                label: const Text('Complete Activity'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    selectedReminder = -1;
                    messageController.clear();
                  });
                },
                child: const Text('Start Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReachOutScreen extends StatefulWidget {
  const ReachOutScreen({super.key});

  @override
  State<ReachOutScreen> createState() =>
      _ReachOutScreenState();
}

class _ReachOutScreenState extends State<ReachOutScreen> {
  final TextEditingController personController =
      TextEditingController();

  final TextEditingController messageController =
      TextEditingController();

  String selectedMethod = 'In person';

  final List<String> methods = [
    'In person',
    'Phone call',
    'Text message',
  ];

  @override
  void dispose() {
    personController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reach Out to Someone'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Connection matters 💚',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'You do not have to figure everything out alone. '
              'Connecting with someone you trust can be a helpful '
              'first step.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),

            const Text(
              'Who would you like to connect with?',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: personController,
              decoration: const InputDecoration(
                hintText: 'Friend, family member, or trusted adult',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'How would you like to connect?',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            ...methods.map((method) {
              return RadioListTile<String>(
                title: Text(method),
                value: method,
                groupValue: selectedMethod,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedMethod = value;
                    });
                  }
                },
              );
            }),

            const SizedBox(height: 20),

            const Text(
              'What would you like to say?',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Write a few words...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.lightbulb_outline),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'You can keep your message simple. '
                        'For example: "Hi, could we talk? '
                        'I could use someone to listen."',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (personController.text.trim().isEmpty ||
                      messageController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please fill in who you want to contact '
                          'and your message.',
                        ),
                      ),
                    );
                    return;
                  }

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('You have a plan 💚'),
                      content: Text(
                        'You have chosen to connect with '
                        '${personController.text.trim()} '
                        'through $selectedMethod.\n\n'
                        'Your message is ready. You can now '
                        'reach out whenever you feel comfortable.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.favorite_outline),
                label: const Text('Complete Activity'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    personController.clear();
                    messageController.clear();
                    selectedMethod = 'In person';
                  });
                },
                child: const Text('Start Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActivityDetailScreen extends StatefulWidget {
  final String title;

  const ActivityDetailScreen({
    super.key,
    required this.title,
  });

  @override
  State<ActivityDetailScreen> createState() =>
      _ActivityDetailScreenState();
}

class _ActivityDetailScreenState
    extends State<ActivityDetailScreen> {

  int currentStep = 0;

  final TextEditingController reflectionController =
      TextEditingController();

  final List<String> steps = [
    'Find a comfortable place and give yourself a moment to settle.',
    'Take a slow breath and focus on the present moment.',
    'Think about one small thing you would like to appreciate or notice today.',
    'Take your time. There is no pressure to get anything right.',
  ];

  @override
  void dispose() {
    reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLastStep = currentStep == steps.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: (currentStep + 1) /
                  (steps.length + 1),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 15),

            Text(
              'Step ${currentStep + 1} of ${steps.length + 1}',
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 35),

            Expanded(
              child: SingleChildScrollView(
                child: isLastStep
                    ? Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          const Text(
                            'Your Reflection 🌿',
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            'How did this activity make you feel? '
                            'Write anything you would like to remember.',
                            style: TextStyle(
                              fontSize: 17,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 20),

                          TextField(
                            controller: reflectionController,
                            maxLines: 5,
                            decoration: const InputDecoration(
                              hintText: 'Write your thoughts here...',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      )
                    : Text(
                        steps[currentStep],
                        style: const TextStyle(
                          fontSize: 21,
                          height: 1.6,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            if (currentStep > 0)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      currentStep--;
                    });
                  },
                  child: const Text('Previous'),
                ),
              ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (!isLastStep) {
                    setState(() {
                      currentStep++;
                    });
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Well Done! 🌿'),
                        content: const Text(
                          'You have completed this activity. '
                          'Thank yourself for taking this time.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            child: const Text('Finish'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: Text(
                  isLastStep ? 'Complete Activity' : 'Next Step',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() =>
      _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Timer? breathingTimer;

  int phase = 0;
  int secondsRemaining = 4;
  int completedCycles = 0;

  bool voiceEnabled = true;
  bool isPaused = false;
  bool isFinished = false;

  final List<Map<String, dynamic>> phases = [
    {
      'name': 'Breathe In',
      'message': 'Breathe in gently.',
      'duration': 4,
      'size': 220.0,
    },
    {
      'name': 'Pause',
      'message': 'Pause gently.',
      'duration': 2,
      'size': 220.0,
    },
    {
      'name': 'Breathe Out',
      'message': 'Breathe out slowly.',
      'duration': 4,
      'size': 120.0,
    },
    {
      'name': 'Rest',
      'message': 'Relax for a moment.',
      'duration': 2,
      'size': 120.0,
    },
  ];

  @override
  void initState() {
    super.initState();
    setupVoice();
  }

  Future<void> setupVoice() async {
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(1.0);

    if (mounted) {
      startExercise();
    }
  }

  Future<void> speakInstruction() async {
    if (!voiceEnabled) return;

    await flutterTts.stop();
    await flutterTts.speak(phases[phase]['message']);
  }

  void startExercise() {
    breathingTimer?.cancel();

    setState(() {
      phase = 0;
      secondsRemaining = 4;
      completedCycles = 0;
      isPaused = false;
      isFinished = false;
    });

    speakInstruction();

    breathingTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (secondsRemaining > 1) {
          setState(() {
            secondsRemaining--;
          });
        } else {
          moveToNextPhase();
        }
      },
    );
  }

  void moveToNextPhase() {
    if (phase == 3) {
      if (completedCycles + 1 >= 5) {
        breathingTimer?.cancel();

        setState(() {
          completedCycles = 5;
          isFinished = true;
        });

        flutterTts.stop();
        return;
      }

      completedCycles++;
    }

    setState(() {
      phase = (phase + 1) % phases.length;
      secondsRemaining = phases[phase]['duration'];
    });

    speakInstruction();
  }

  void pauseExercise() {
    breathingTimer?.cancel();
    flutterTts.stop();

    setState(() {
      isPaused = true;
    });
  }

  void resumeExercise() {
    if (isFinished) return;

    setState(() {
      isPaused = false;
    });

    speakInstruction();

    breathingTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (secondsRemaining > 1) {
          setState(() {
            secondsRemaining--;
          });
        } else {
          moveToNextPhase();
        }
      },
    );
  }

  Future<void> toggleVoice() async {
    setState(() {
      voiceEnabled = !voiceEnabled;
    });

    if (voiceEnabled && !isPaused && !isFinished) {
      await speakInstruction();
    } else {
      await flutterTts.stop();
    }
  }

  @override
  void dispose() {
    breathingTimer?.cancel();
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPhase = phases[phase];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Breathing Coach'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Take a moment for yourself',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              AnimatedContainer(
                duration: Duration(
                  seconds: currentPhase['duration'],
                ),
                curve: Curves.easeInOut,
                width: currentPhase['size'],
                height: currentPhase['size'],
                decoration: BoxDecoration(
                  color: Colors.teal.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.teal,
                    width: 3,
                  ),
                ),
                child: Center(
                  child: Text(
                    isFinished
                        ? 'Done!'
                        : '$secondsRemaining',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Text(
                isFinished
                    ? 'Well done! You completed your breathing session.'
                    : currentPhase['name'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Completed cycles: $completedCycles / 5',
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 25),

              OutlinedButton.icon(
                onPressed: toggleVoice,
                icon: Icon(
                  voiceEnabled
                      ? Icons.volume_up
                      : Icons.volume_off,
                ),
                label: Text(
                  voiceEnabled ? 'Voice ON' : 'Voice OFF',
                ),
              ),

              const SizedBox(height: 12),

              if (!isFinished)
                FilledButton.icon(
                  onPressed: isPaused
                      ? resumeExercise
                      : pauseExercise,
                  icon: Icon(
                    isPaused ? Icons.play_arrow : Icons.pause,
                  ),
                  label: Text(
                    isPaused ? 'Resume' : 'Pause',
                  ),
                ),

              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: startExercise,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Exercise'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  final ValueChanged<ThemeMode> onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Appearance',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.light_mode),
                  title: const Text('Light mode'),
                  subtitle: const Text('Use a bright appearance'),
                  onTap: () => onThemeChanged(ThemeMode.light),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.dark_mode),
                  title: const Text('Dark mode'),
                  subtitle: const Text('Use a darker appearance'),
                  onTap: () => onThemeChanged(ThemeMode.dark),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.settings_suggest),
                  title: const Text('System default'),
                  subtitle: const Text('Follow your phone settings'),
                  onTap: () => onThemeChanged(ThemeMode.system),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'About StillSpace',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Card(
            child: ListTile(
              leading: Icon(Icons.spa),
              title: Text('StillSpace'),
              subtitle: Text(
                'A little space for yourself. '
                'Take things one moment at a time.',
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Privacy',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),
Card(
  child: ListTile(
    leading: const Icon(Icons.calendar_month),
    title: const Text('Mood History'),
    subtitle: const Text(
      'View your recorded moods on a calendar.',
    ),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const MoodHistoryScreen(),
        ),
      );
    },
  ),
),
         
const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: const Icon(Icons.insights),
    title: const Text('Mood Insights'),
    subtitle: const Text(
      'See patterns in your recorded moods.',
    ),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const MoodInsightsScreen(),
        ),
      );
    },
  ),
),
 
const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: const Icon(Icons.privacy_tip_outlined),
    title: const Text('Privacy Policy'),
    subtitle: const Text(
      'Learn how StillSpace handles your information.',
    ),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PrivacyPolicyScreen(),
        ),
      );
    },
  ),
),
      
const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: const Icon(Icons.health_and_safety_outlined),
    title: const Text('Mental Wellness & Safety'),
    subtitle: const Text(
      'Important information about using StillSpace.',
    ),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const WellnessSafetyScreen(),
        ),
      );
    },
  ),
),
    

        ],
      ),
    );
  }
}

class MoodHistoryScreen extends StatefulWidget {
  const MoodHistoryScreen({super.key});

  @override
  State<MoodHistoryScreen> createState() =>
      _MoodHistoryScreenState();
}

class _MoodHistoryScreenState extends State<MoodHistoryScreen> {
  DateTime selectedMonth = DateTime.now();

  Map<String, String> moodHistory = {};

  @override
  void initState() {
    super.initState();
    loadMoodHistory();
  }

  Future<void> loadMoodHistory() async {
    final prefs = await SharedPreferences.getInstance();

    final history = prefs.getStringList('mood_history') ?? [];

    final Map<String, String> loadedHistory = {};

    for (final entry in history) {
      final parts = entry.split('|');

      if (parts.length == 2) {
        loadedHistory[parts[0]] = parts[1];
      }
    }

    if (!mounted) return;

    setState(() {
      moodHistory = loadedHistory;
    });
  }

  String dateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void changeMonth(int amount) {
    setState(() {
      selectedMonth = DateTime(
        selectedMonth.year,
        selectedMonth.month + amount,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(
      selectedMonth.year,
      selectedMonth.month,
      1,
    );

    final daysInMonth = DateTime(
      selectedMonth.year,
      selectedMonth.month + 1,
      0,
    ).day;

    final startingWeekday = firstDay.weekday - 1;

    const weekdays = [
      'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood History'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => changeMonth(-1),
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                '${_monthName(selectedMonth.month)} ${selectedMonth.year}',
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => changeMonth(1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),

          const SizedBox(height: 20),

          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: weekdays.map((day) {
              return Center(
                child: Text(
                  day,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: startingWeekday + daysInMonth,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              if (index < startingWeekday) {
                return const SizedBox();
              }

              final day = index - startingWeekday + 1;

              final date = DateTime(
                selectedMonth.year,
                selectedMonth.month,
                day,
              );

              final mood = moodHistory[dateKey(date)];

              final emojis = {
                'Calm': '😌',
                'Happy': '😊',
                'Okay': '🙂',
                'Anxious': '😟',
                'Low': '😔',
              };

              return GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text('Day $day'),
                      content: Text(
                        mood == null
                            ? 'No mood recorded on this day.'
                            : 'Recorded mood: $mood ${emojis[mood] ?? ''}',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () =>
                              Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: mood == null
                        ? const Color(0xFFF1F4EF)
                        : const Color(0xFFE0EBE0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$day',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (mood != null)
                        Text(
                          emojis[mood] ?? '•',
                          style: const TextStyle(fontSize: 17),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 25),

          const Text(
            'Your mood journey, one day at a time. 🌿',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      'January', 'February', 'March', 'April',
      'May', 'June', 'July', 'August',
      'September', 'October', 'November', 'December'
    ];

    return months[month - 1];
  }
}


class MoodInsightsScreen extends StatefulWidget {
  const MoodInsightsScreen({super.key});

  @override
  State<MoodInsightsScreen> createState() =>
      _MoodInsightsScreenState();
}

class _MoodInsightsScreenState extends State<MoodInsightsScreen> {
  List<Map<String, dynamic>> moodEntries = [];
  bool loading = true;

  final List<String> moods = [
    'Calm',
    'Happy',
    'Okay',
    'Anxious',
    'Low',
  ];

  final Map<String, String> moodEmojis = {
    'Calm': '😌',
    'Happy': '😊',
    'Okay': '🙂',
    'Anxious': '😟',
    'Low': '😔',
  };

  @override
  void initState() {
    super.initState();
    loadMoodInsights();
  }

  Future<void> loadMoodInsights() async {
    final prefs = await SharedPreferences.getInstance();
    final savedHistory = prefs.getStringList('mood_history') ?? [];

    List<Map<String, dynamic>> loaded = [];

    for (final item in savedHistory) {
      final parts = item.split('|');

      if (parts.length >= 2) {
        try {
          final date = DateTime.parse(parts[0]);
          final mood = parts[1];

          if (moods.contains(mood)) {
            loaded.add({
              'date': date,
              'mood': mood,
            });
          }
        } catch (_) {
          continue;
        }
      }
    }

    if (!mounted) return;

    setState(() {
      moodEntries = loaded;
      loading = false;
    });
  }

  Map<String, int> countMoods(List<Map<String, dynamic>> entries) {
    final counts = {
      for (final mood in moods) mood: 0,
    };

    for (final entry in entries) {
      final mood = entry['mood'] as String;
      counts[mood] = (counts[mood] ?? 0) + 1;
    }

    return counts;
  }

  List<Map<String, dynamic>> entriesBetween(
    DateTime start,
    DateTime end,
  ) {
    return moodEntries.where((entry) {
      final date = entry['date'] as DateTime;

      return !date.isBefore(start) && date.isBefore(end);
    }).toList();
  }

  String getMostRecordedMood(Map<String, int> counts) {
    if (moodEntries.isEmpty) return 'No entries yet';

    String bestMood = moods.first;
    int highest = 0;

    for (final mood in moods) {
      if ((counts[mood] ?? 0) > highest) {
        highest = counts[mood] ?? 0;
        bestMood = mood;
      }
    }

    return '$bestMood ${moodEmojis[bestMood]}';
  }

  String getEncouragement(String mood) {
    switch (mood) {
      case 'Calm':
        return 'You have recorded moments of calm. Keep making space for peaceful moments.';
      case 'Happy':
        return 'You have recorded happy moments. Take time to appreciate the little things.';
      case 'Okay':
        return 'Every day does not have to be extraordinary. Showing up for yourself matters.';
      case 'Anxious':
        return 'Remember to take things one step at a time. Give yourself room to pause and breathe.';
      case 'Low':
        return 'Be gentle with yourself. Small steps and reaching out for support can matter.';
      default:
        return 'Every check-in is an opportunity to understand yourself a little better.';
    }
  }

  Widget buildStatCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(
                icon,
                size: 28,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMoodBars(Map<String, int> counts) {
    final total = counts.values.fold<int>(
      0,
      (sum, value) => sum + value,
    );

    return Column(
      children: moods.map((mood) {
        final count = counts[mood] ?? 0;
        final percentage = total == 0 ? 0.0 : count / total;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    '${moodEmojis[mood]} $mood',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text('$count check-ins'),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LinearProgressIndicator(
                  value: percentage,
                  minHeight: 11,
                  backgroundColor:
                      Theme.of(context).colorScheme.surfaceContainerHighest,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(const Duration(days: 6));
    final tomorrow = today.add(const Duration(days: 1));

    final monthStart = DateTime(now.year, now.month, 1);
    final nextMonth = DateTime(now.year, now.month + 1, 1);

    final weeklyEntries = entriesBetween(weekStart, tomorrow);
    final monthlyEntries = entriesBetween(monthStart, nextMonth);

    final allCounts = countMoods(moodEntries);
    final weeklyCounts = countMoods(weeklyEntries);
    final monthlyCounts = countMoods(monthlyEntries);

    final mostMood = getMostRecordedMood(allCounts);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Insights'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh insights',
            onPressed: () {
              setState(() {
                loading = true;
              });
              loadMoodInsights();
            },
          ),
        ],
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: loadMoodInsights,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'Understand Your Feelings 🌿',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your mood check-ins can help you notice patterns and reflect on your wellbeing.',
                    style: TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      buildStatCard(
                        'Total Check-ins',
                        '${moodEntries.length}',
                        Icons.favorite_outline,
                      ),
                      buildStatCard(
                        'This Week',
                        '${weeklyEntries.length}',
                        Icons.calendar_view_week,
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your Most Recorded Mood',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            mostMood,
                            style: const TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            moodEntries.isEmpty
                                ? 'Start checking in to discover your mood patterns.'
                                : getEncouragement(
                                    mostMood.split(' ').first,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Weekly Insights',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Your check-ins from the last seven days.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weeklyEntries.length} mood check-ins',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          buildMoodBars(weeklyCounts),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Monthly Insights',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Your mood activity for ${_monthName(now.month)} ${now.year}.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${monthlyEntries.length} mood check-ins',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          buildMoodBars(monthlyCounts),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'All-Time Mood Breakdown',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: buildMoodBars(allCounts),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.spa_outlined,
                            size: 38,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'A Gentle Reminder',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Your feelings are allowed to change. These insights are here to help you reflect, not judge yourself. Every check-in matters.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  String _monthName(int month) {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return names[month - 1];
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'StillSpace Privacy Policy 🌿',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Last updated: November 2026',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          const Text(
            '1. Introduction',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Welcome to StillSpace. We respect your privacy '
            'and aim to protect your personal information. '
            'This policy explains how information is handled '
            'when you use the app.',
          ),

          const SizedBox(height: 20),

          const Text(
            '2. Information Stored',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'StillSpace stores your selected daily moods '
            'on your device using local app storage. '
            'Your mood history is used to display your '
            'Mood History calendar and Mood Insights.',
          ),

          const SizedBox(height: 20),

          const Text(
            '3. How Information Is Used',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Information stored by the app helps you '
            'review your mood entries and use the app '
            'features. StillSpace is designed to support '
            'personal reflection and general wellbeing.',
          ),

          const SizedBox(height: 20),

          const Text(
            '4. Sharing of Information',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'StillSpace does not currently provide a '
            'feature for sharing your mood history with '
            'other users. If advertising or other third-party '
            'services are added, this policy must be updated '
            'to explain what information those services '
            'may collect and how it is used.',
          ),

          const SizedBox(height: 20),

          const Text(
            '5. Data Security and Control',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your mood history is stored locally on your '
            'device. Anyone with access to your unlocked '
            'device may be able to access information '
            'stored in the app. Uninstalling the app or '
            'clearing its data may remove locally stored '
            'mood records.',
          ),

          const SizedBox(height: 20),

          const Text(
            '6. Children and Young Users',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'StillSpace aims to provide a respectful and '
            'welcoming experience. The app should not '
            'replace guidance from a trusted adult or '
            'qualified professional when additional support '
            'is needed.',
          ),

          const SizedBox(height: 20),

          const Text(
            '7. Changes to This Policy',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'This policy may be updated when StillSpace '
            'features or services change. The latest version '
            'should be made available to app users.',
          ),

          const SizedBox(height: 20),

          const Text(
            '8. Contact',
            style: TextStyle(
              fontSize: 19, 
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            'For privacy questions, please contact the '
            'StillSpace app developer using the official '
            'contact details provided with the app.',
          ),

          const SizedBox(height: 30),

          const Text(
            'StillSpace 🌿\n'
            'A little space for yourself. '
            'Take things one moment at a time.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
class WellnessSafetyScreen extends StatelessWidget {
  const WellnessSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mental Wellness & Safety'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'Your Wellbeing Matters',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'StillSpace is designed to support relaxation, '
            'reflection and everyday emotional wellbeing.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          Text(
            'Important Information',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'StillSpace is not a medical service. It does not '
            'diagnose or treat mental health conditions and '
            'is not a replacement for professional care.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          Text(
            'Getting Support',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'If you are feeling overwhelmed, consider speaking '
            'with someone you trust, a school counsellor or a '
            'qualified healthcare professional.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          Text(
            'Urgent Help',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'If you feel unsafe or need urgent help, contact '
            'local emergency services or tell a trusted adult '
            'immediately.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class DailyGoalsScreen extends StatefulWidget {
  const DailyGoalsScreen({super.key});

  @override
  State<DailyGoalsScreen> createState() => _DailyGoalsScreenState();
}

class _DailyGoalsScreenState extends State<DailyGoalsScreen> {
  final List<String> goals = [
    'Take a few minutes to relax',
    'Write down one thing I am grateful for',
    'Spend time doing something I enjoy',
  ];

  List<bool> completed = [false, false, false];

  Map<String, List<bool>> history = {};

  bool loading = true;

  String get todayKey {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  DateTime parseDate(String key) {
    final parts = key.split('-');

    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  String formatDate(String key) {
    final date = parseDate(key);

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  Future<void> loadGoals() async {
    final prefs = await SharedPreferences.getInstance();

    final savedHistory =
        prefs.getString('daily_goals_history');

    if (savedHistory != null) {
      try {
        final decoded = jsonDecode(savedHistory)
            as Map<String, dynamic>;

        decoded.forEach((key, value) {
          history[key] = List<bool>.from(value);
        });
      } catch (_) {
        history = {};
      }
    }

    // Recover progress from the previous version.
    final oldDate = prefs.getString('daily_goals_date');
    final oldCompleted =
        prefs.getStringList('daily_goals_completed');

    if (oldDate != null &&
        oldCompleted != null &&
        oldCompleted.length == goals.length &&
        !history.containsKey(oldDate)) {
      history[oldDate] =
          oldCompleted.map((value) => value == 'true').toList();
    }

    // Create today's goals if they do not exist.
    if (!history.containsKey(todayKey)) {
      history[todayKey] = List.filled(goals.length, false);
    }

    completed = List<bool>.from(history[todayKey]!);

    await saveHistory();

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  Future<void> saveHistory() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'daily_goals_history',
      jsonEncode(history),
    );

    // Keep the previous storage keys updated too.
    await prefs.setString('daily_goals_date', todayKey);

    await prefs.setStringList(
      'daily_goals_completed',
      completed.map((value) => value.toString()).toList(),
    );
  }

  Future<void> toggleGoal(int index, bool value) async {
    setState(() {
      completed[index] = value;
      history[todayKey] = List<bool>.from(completed);
    });

    await saveHistory();
  }

  int completedCountFor(List<String> dates) {
    int total = 0;

    for (final date in dates) {
      final dayGoals = history[date] ?? [];

      total += dayGoals.where((value) => value).length;
    }

    return total;
  }

  int getCompletedDays(List<String> dates) {
    return dates.where((date) {
      final dayGoals = history[date] ?? [];
      return dayGoals.isNotEmpty &&
          dayGoals.every((value) => value);
    }).length;
  }

  List<String> getDatesBetween(
    DateTime start,
    DateTime end,
  ) {
    return history.keys.where((key) {
      final date = parseDate(key);

      return !date.isBefore(start) && date.isBefore(end);
    }).toList();
  }

  void showPreviousDay(String date) {
    final dayGoals = history[date] ?? [];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Goals - ${formatDate(date)}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < goals.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    dayGoals[i]
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: dayGoals[i]
                        ? Colors.green
                        : null,
                  ),
                  title: Text(goals[i]),
                  subtitle: Text(
                    dayGoals[i] ? 'Completed' : 'Not completed',
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget buildStatCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Icon(
                icon,
                size: 28,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(const Duration(days: 6));
    final tomorrow = today.add(const Duration(days: 1));

    final monthStart = DateTime(now.year, now.month, 1);
    final nextMonth = DateTime(now.year, now.month + 1, 1);

    final weeklyDates =
        getDatesBetween(weekStart, tomorrow);

    final monthlyDates =
        getDatesBetween(monthStart, nextMonth);

    final weeklyCompleted =
        completedCountFor(weeklyDates);

    final monthlyCompleted =
        completedCountFor(monthlyDates);

    final totalCompleted =
        completedCountFor(history.keys.toList());

    final sortedDates = history.keys.toList()
      ..sort((a, b) => parseDate(b).compareTo(parseDate(a)));

    final todayCount =
        completed.where((value) => value).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Goals'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                const Text(
                  'Small Steps, Better Days 🌿',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Build gentle habits and celebrate your progress one day at a time.',
                ),

                const SizedBox(height: 22),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Progress",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$todayCount of ${goals.length} goals completed',
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: todayCount / goals.length,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          todayCount == goals.length
                              ? 'Wonderful! You completed all your goals today! 🌟'
                              : 'Keep going at your own pace.',
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'Your Daily Goals',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ...List.generate(goals.length, (index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: CheckboxListTile(
                      value: completed[index],
                      onChanged: (value) {
                        toggleGoal(index, value ?? false);
                      },
                      title: Text(
                        goals[index],
                        style: TextStyle(
                          decoration: completed[index]
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      secondary: Icon(
                        Icons.spa_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 20),

                const Text(
                  'Weekly Progress',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  children: [
                    buildStatCard(
                      'Goals completed',
                      '$weeklyCompleted',
                      Icons.check_circle_outline,
                    ),
                    buildStatCard(
                      'Full days',
                      '${getCompletedDays(weeklyDates)}',
                      Icons.calendar_today,
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                const Text(
                  'Monthly Progress',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  children: [
                    buildStatCard(
                      'Goals completed',
                      '$monthlyCompleted',
                      Icons.flag_outlined,
                    ),
                    buildStatCard(
                      'Full days',
                      '${getCompletedDays(monthlyDates)}',
                      Icons.emoji_events_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.insights),
                    title: const Text('All-Time Achievements'),
                    subtitle: Text(
                      '$totalCompleted goals completed across ${history.length} recorded days',
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Daily Goals History',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                if (sortedDates.isEmpty)
                  const Text('Your previous goals will appear here.')
                else
                  ...sortedDates.map((date) {
                    final dayGoals = history[date]!;
                    final count = dayGoals
                        .where((value) => value)
                        .length;

                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.calendar_month),
                        title: Text(formatDate(date)),
                        subtitle: Text(
                          '$count of ${goals.length} goals completed',
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                        ),
                        onTap: () => showPreviousDay(date),
                      ),
                    );
                  }),

                const SizedBox(height: 20),

                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      children: [
                        Icon(Icons.favorite_outline, size: 35),
                        SizedBox(height: 10),
                        Text(
                          'Remember',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Progress is not about being perfect. Every small step you take deserves recognition.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}


