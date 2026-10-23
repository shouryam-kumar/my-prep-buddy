import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

// One bundle per card kind, from the examples in docs/m6-content-format.md,
// for checking the kinds on a phone before real content is live (hidden
// design page → "Card samples"). Not shown to learners.

const _geo = FeedTopic(id: 'sample-geo', name: 'Iron and steel', subject: 'Geography');
const _eco = FeedTopic(id: 'sample-eco', name: 'Inflation', subject: 'Indian Economy');
const _his = FeedTopic(id: 'sample-his', name: 'Revolt of 1857', subject: 'History');

const _steelImage = 'iron_steel_plants_raw_materials_map.png';

BundleCard _card(String id, String kind, Map<String, dynamic> data, {String? image, String? hook, String? answer}) {
  final json = {
    'quiz': [
      {
        'q': 'Why is iron and steel called a basic industry?',
        'options': ['Its products are inputs for many other industries', 'It needs very little money', 'It uses only farm produce'],
        'answer': 0,
        'why': 'Steel goes into machines, railways, buildings and ships.',
      },
    ],
    'hook': hook ?? 'Why is steel called a basic industry?',
    'answer': answer ?? 'Because other industries are built on it: machines, railways, ships and buildings all start with steel.',
    'remember': 'Basic industry: its output is the input of many others.',
    'data': data,
  };
  return BundleCard(LessonCard(id: id, title: 'Sample', imageUrl: image), content: CardContent.tryParse(kind, json));
}

List<Bundle> sampleBundles() => [
      Bundle(
        id: 'sample-feed',
        topic: _geo,
        level: 1,
        position: 1,
        title: 'Why steel is a basic industry',
        presentation: BundlePresentation.feed,
        cards: [
          _card('s-basic', 'basic', {}, image: _steelImage),
          _card('s-poster', 'poster', {'hero': '1907', 'hero_type': 'date', 'line': 'Tata Iron and Steel Company opens at Jamshedpur'}),
          _card('s-reveal', 'reveal', {
            'layers': [
              {'type': 'text', 'text': 'Because steel is what other industries are made of.'},
              {'type': 'but', 'text': 'But a plant can only survive near cheap coal and iron ore.'},
              {'type': 'image'},
            ],
          }, image: _steelImage, hook: 'Why are most steel plants in the east?'),
          _card('s-chat', 'chat', {
            'messages': [
              {'from': 'user', 'text': 'Why are steel plants all in the east?'},
              {'from': 'medha', 'text': 'Follow the raw materials. Iron ore and coal are heavy, and both are found in Jharkhand and Odisha.'},
              {'from': 'medha', 'image': true, 'text': "Here's the map."},
              {'from': 'user', 'text': 'So the plant moves to the ore, not the other way?'},
              {'from': 'medha', 'text': 'Exactly. Cheaper to move the steel than the rocks.'},
            ],
          }, image: _steelImage),
          _card('s-cloze', 'cloze', {
            'text': 'A steel plant needs iron ore, {{coking coal}} and {{limestone}}, plus water and power.',
            'decoys': ['bauxite', 'mica', 'copper'],
          }),
          _card('s-flow', 'living', {
            'template': 'flow',
            'title': 'From ore to steel',
            'steps': [
              {'label': 'Iron ore + coke', 'note': 'fed into the blast furnace'},
              {'label': 'Pig iron', 'note': 'molten iron with carbon'},
              {'label': 'Steel', 'note': 'carbon cut down, alloys added'},
            ],
          }, hook: 'How does iron ore become steel?', answer: 'The blast furnace makes pig iron; cutting its carbon makes steel.'),
          _card('s-versus', 'living', {
            'template': 'versus',
            'title': 'Cyclone vs anticyclone',
            'left': {'label': 'Cyclone'},
            'right': {'label': 'Anticyclone'},
            'rows': [
              {'k': 'Pressure', 'left': 'Low', 'right': 'High'},
              {'k': 'Air', 'left': 'Rises', 'right': 'Sinks'},
              {'k': 'Weather', 'left': 'Clouds, rain', 'right': 'Clear, calm'},
            ],
          }, hook: 'Cyclone or anticyclone?', answer: 'Low pressure pulls air in and up, which brings rain.'),
          _card('s-cycle', 'living', {
            'template': 'cycle',
            'title': 'Wage-price spiral',
            'center': 'Prices keep rising',
            'steps': [
              {'label': 'Prices rise'},
              {'label': 'Workers ask for more'},
              {'label': 'Costs rise'},
            ],
          }, hook: 'Why does inflation keep feeding itself?', answer: "Expect higher prices, ask for higher pay, prices rise again. That's built-in inflation."),
          _card('s-map', 'living', {
            'template': 'map',
            'title': 'Big steel plants',
            'pins': [
              {'label': 'Jamshedpur', 'lat': 22.8, 'lon': 86.2},
              {'label': 'Bhilai', 'lat': 21.2, 'lon': 81.4},
              {'label': 'Rourkela', 'lat': 22.2, 'lon': 84.9},
              {'label': 'Bokaro', 'lat': 23.7, 'lon': 86.1},
              {'label': 'Vizag', 'lat': 17.7, 'lon': 83.2},
            ],
          }, hook: 'Where are the big steel plants?', answer: 'Mostly in the east, near the iron ore and coal of Jharkhand and Odisha.'),
          _card('s-order', 'order', {
            'prompt': 'Oldest first',
            'items': [
              {'label': 'Jamshedpur', 'note': '1907'},
              {'label': 'Bhilai', 'note': '1959'},
              {'label': 'Bokaro', 'note': '1972'},
              {'label': 'Visakhapatnam', 'note': '1992'},
            ],
          }, hook: 'Which steel plant came first?', answer: 'Private Jamshedpur came first; the big public plants followed after independence.'),
          _card('s-locate', 'locate', {
            'pins': [
              {'label': 'Jamshedpur', 'lat': 22.8, 'lon': 86.2},
              {'label': 'Bhilai', 'lat': 21.2, 'lon': 81.4},
              {'label': 'Salem', 'lat': 11.65, 'lon': 78.15},
              {'label': 'Visakhapatnam', 'lat': 17.7, 'lon': 83.2},
            ],
          }, hook: 'Can you find the steel cities?', answer: 'Most sit near iron ore and coal in the east; Salem uses ore from the south.'),
          _card('s-myth', 'poster', {'hero': 'MYTH', 'hero_type': 'myth', 'claim': 'Earth is closest to the Sun in July'},
              answer: 'It is closest in early January. Seasons come from the tilt, not the distance.'),
        ],
      ),
      Bundle(
        id: 'sample-deck',
        topic: _eco,
        level: 1,
        position: 1,
        title: 'Kinds of inflation',
        presentation: BundlePresentation.deck,
        cards: [
          _card('s-d1', 'deck', {'front': 'Demand-pull', 'back': 'Prices rise because buyers want more than the economy can make.'}),
          _card('s-d2', 'deck', {'front': 'Cost-push', 'back': 'Prices rise because making things got costlier: wages, fuel, raw materials.'}),
          _card('s-d3', 'deck', {'front': 'Built-in', 'back': 'People expect prices to rise, ask for more pay, and prices rise again.'}),
        ],
      ),
      Bundle(
        id: 'sample-story',
        topic: _his,
        level: 1,
        position: 1,
        title: 'Why India rose up in 1857',
        presentation: BundlePresentation.story,
        cards: [
          _card('s-st1', 'story', {
            'frames': [
              {'text': 'Why did India rise up in 1857?'},
              {'text': 'Political: annexations like Awadh angered rulers.'},
            ],
          }),
          _card('s-st2', 'story', {
            'frames': [
              {'text': 'Economic: heavy taxes, and artisans lost work to British goods.'},
              {'text': 'Military: sepoys got lower pay and fewer promotions.'},
            ],
          }),
        ],
      ),
    ];
