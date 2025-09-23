class AppList {
  // Data for months, dates, and years
  static List<String> months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];

  static List<String> dates = [
    "01",
    "02",
    "03",
    "04",
    "05",
    "06",
    "07",
    "08",
    "09",
    "10",
    "11",
    "12",
    "13",
    "14",
    "15",
    "16",
    "17",
    "18",
    "19",
    "20",
    "21",
    "22",
    "23",
    "24",
    "25",
    "26",
    "27",
    "28",
    "29",
    "30",
    "31"
  ];

  // Years from 1990 to 2020
  static List<String> years =
      List.generate(30, (index) => (1990 + index).toString());

  static final List<String> days =
      List.generate(31, (index) => (index + 1).toString());

  // nationality
  static List<String> nationality = [
    "Singapore",
    "Malaysia",
    "Thailand",
    "Indonesia",
    "China",
    "India",
    "Japan",
    "South Korea",
    "United States",
    "United Kingdom"
  ];

// Adventure and sports
  static List<String> hobbies = [
    "Sports",
    "Adventure Activities",
    "Competitive Games",
    "Travel",
    "Exercise",
    "Gym",
    "Outdoor Adventures",
    "Hiking",
  ];

// creative and artistic activities
  static List<String> competitiveGamesMusicPerformingArts = [
    "Music",
    "Performing Arts",
    "Fashion",
    "Leadership Activities",
    "Social Activities",
    "Singing",
    "Painting",
    "Makeup Artist",
    "Singing",
    "Dance",
  ];

// Learning and Intellectual Activities
  static List<String> learningAndIntellectualActivities = [
    "Writing",
    "Reading",
    "Learning New Language",
    "Puzzles",
    "Caching",
    "Leadership",
    "Philosophy",
    "Deep Conversations",
    "Strategy Game",
  ];

// Social and Cultural Activities
  static List<String> socialAndCulturalActivities = [
    "Socializing",
    "Social Activities",
    "Volunteering",
    "Cultural Events",
    "Counselling",
    "Leadership Activities",
    "Social Gatherings",
  ];

  static List<String> craftHealthAndWellness = [
    "Gardening",
    "Cooking",
    "Baking",
    "Home Decor",
    "DIY Crafts",
    "Organizing",
    "Fitness",
    "Yoga",
    "Health & Wellness",
    "Mediation",
    "Technology Projects",
    "Innovation",
    "Research",
    "Problem-Solving",
  ];
}
