class AppList {
  static final List<String> educations = [
    'High-School',
    'College/university',
    'Bachelors',
    'Masters',
    'Ph.D.',
  ];

  static final List<String> ethnicities = [
    'White',
    'African',
    'Caribbean',
    'Indian',
    'Melanesian',
    'Australian/Aboriginal',
    'Chinese',
    'Guamanian',
    'Japanese',
    'Korean',
    'Polynesian',
    'European/Anglo-Saxon',
    'Other Pacific Islander',
    'Latin American',
    'Arabic',
    'Vietnamese',
    'Micronesian',
    'Other Hispanic',
    'US or Canadian Indian',
    'Other Asian',
    'Puerto Rican',
    'Filipino',
    'Mexican',
    'Alaskan Native',
    'Cuban',
  ];

  static final List<String> religions = [
    'Christianity',
    'Buddhism',
    'Islam',
    'Judaism',
    'Jainism',
    'Non-Religious',
    'Folk Religion',
    'Zoroastrianism',
    'Hinduism',
    "Baha'i Faith",
    'Sikhism',
    'Taoism',
    'Shinto',
  ];

  static final List<String> kidsOptions = [
    'Have kids',
    "Don't want kids",
    'Want kids',
    "Haven’t decided yet",
  ];

  static List<String> months = [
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

  static final List<String> days =
  List.generate(31, (index) => (index + 1).toString());

  static final List<String> years =
  List.generate(100, (index) => (DateTime.now().year - index).toString());


  static final List<String> feets =
  List.generate(8, (index) => (index + 1).toString());

  static final List<String> inches =
  List.generate(11, (index) => (index + 1).toString());
}