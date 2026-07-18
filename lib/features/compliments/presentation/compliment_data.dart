/// Static compliment ideas grouped by category.
class ComplimentData {
  ComplimentData._();

  static const List<String> categories = [
    'Sweet',
    'Playful',
    'Admiring',
    'Flirty',
    'First date',
  ];

  static const Map<String, List<String>> byCategory = {
    'Sweet': [
      'Your smile is absolutely contagious 😊',
      'You have the kind of warmth that makes people feel at home.',
      "There's something genuinely lovely about your energy.",
      'I could probably talk to you for hours and never get bored.',
      'You seem like the kind of person who makes ordinary days better.',
      'Your kindness really comes through in your profile.',
    ],
    'Playful': [
      "Okay, your profile just made me smile way too much — that's on you.",
      'I have a feeling you win every board game and deny it later.',
      'Warning: I will absolutely challenge you to a dessert-ordering contest.',
      'You look like trouble in the most fun way possible 😄',
      'Betting you give the best (and worst) restaurant recommendations.',
      "If we match, I'm calling first dibs on the aux cord.",
    ],
    'Admiring': [
      'I really admire how driven you seem about your work.',
      'Your ambition is honestly inspiring.',
      "It's rare to see someone so genuine in how they present themselves.",
      'You clearly have a great eye for the things you love.',
      'The way you talk about your passions is really attractive.',
      'I respect someone who knows exactly what they want.',
    ],
    'Flirty': [
      'Not gonna lie, your smile stopped my scroll 😍',
      "You're trouble, I can already tell — the good kind.",
      "If you're as fun in person as your profile, I'm in.",
      "I think we'd make a dangerously good team ☕➡🌹",
      "You've got a vibe I can't quite look away from.",
      'Coffee, you, and good conversation — when\'s good for you?',
    ],
    'First date': [
      'Coffee that turns into a long walk — good first date or great one?',
      'I know a tiny place with unreasonably good pasta. Interested?',
      "Let's do something with a good story attached — you in?",
      'First round of chai is on me if the conversation is on you.',
      'Sunset spot, no phones, real talk — how does that sound?',
      "Pick the cuisine, I'll pick the playlist. Deal?",
    ],
  };

  static List<String> linesFor(String category) =>
      byCategory[category] ?? const [];
}
