// real prompts that send to the Gemini API
class AiPrompts {
  // Question 1 : Horoscope
  static String horoscopePrompt({
    required String zodiacSign,
    required String dob,
    required String currentDate,
  }) {
    return """
Generate today's horoscope for the zodiac sign: $zodiacSign.
User date of birth: $dob.
Today's date: $currentDate.

Write in a friendly, inspirational style.
Keep it concise (3–4 sentences), highlight opportunities, challenges, and advice for the day.
Avoid generic text and make it feel personalized to the zodiac sign.
""";
  }

  // Question 3 : Dating Advice
  static String datingAdvicePrompt({
    required String zodiacSign,
  }) {
    return """
Give dating advice specifically for someone with the zodiac sign: $zodiacSign.
Keep the tone light, flirty, and supportive.
Highlight strengths in love and practical tips for better connections.
Limit to 3–4 sentences.
""";
  }

  // Question 4 : Relationship Challenges
  static String relationshipChallengesPrompt({
    required String zodiacSign,
  }) {
    return """
Explain the common relationship challenges faced by someone with the zodiac sign: $zodiacSign.
Offer constructive, positive advice on how to overcome these challenges.
Keep it practical and encouraging in 3–4 sentences.
""";
  }

  // Question 5 : Perfect Date Idea
  static String perfectDateIdeaPrompt({
    required String zodiacSign,
    required String todayDate,
  }) {
    return """
Suggest a perfect date idea for someone with the zodiac sign: $zodiacSign.where today is $todayDate
Make it creative, fun, and aligned with the personality traits of the sign.
Keep the response under 3 sentences.
""";
  }
}

// Only display in a screen like dummy prompts
class PredefinedQuestions {
  static const String horoscope = "What is my today's horoscope?";
  static const String datingAdvice = "Give me dating advice based on my zodiac sign.";
  static const String relationshipChallenges = "What challenges might my zodiac sign face in relationships?";
  static const String perfectDateIdea = "Suggest a perfect date idea for my zodiac sign.";

  static const List<String> all = [
    horoscope,
    datingAdvice,
    relationshipChallenges,
    perfectDateIdea,
  ];
}
