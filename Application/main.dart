import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const RawdApp());
}

// ألوان التطبيق
const Color forest = Color(0xFF294B3E);
const Color sage = Color(0xFF789078);
const Color cream = Color(0xFFF7F4E9);
const Color pale = Color(0xFFE9EBDD);
const Color gold = Color(0xFFC6A75E);
const Color darkText = Color(0xFF34443B);

// أسماء التصنيفات
const String nurseriesCategory = 'الحضانات ومراكز الرعاية';
const String hotelsCategory = 'الفنادق';
const String restaurantsCategory = 'المطاعم والمقاهي';
const String volunteerCategory = 'المساعدة والتطوع';

// نموذج بيانات المكان
class Place {
  final String name;
  final String category;
  final String description;
  final String location;
  final String rating;
  final String reviews;
  final String about;
  final String workingHours;
  final String phone;
  final List<String> features;
  final List<String> images;
  final IconData icon;
  final String? googleMapsUrl;

  const Place({
    required this.name,
    required this.category,
    required this.description,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.about,
    required this.workingHours,
    required this.phone,
    required this.features,
    required this.images,
    required this.icon,
    this.googleMapsUrl,
  });
}

// جميع الأماكن في التطبيق
const List<Place> places = [

  // الحضانات ومراكز الرعاية

  Place(
    name: 'شاطئ الرمال',
    googleMapsUrl: 'https://maps.app.goo.gl/ekTKgraVzuWpEQGg8?g_st=ic',
    category: nurseriesCategory,
    description: 'حضانة لرعاية الأطفال بالقرب من الحرم',
    location: 'أبراج الساعة، مكة المكرمة',
    rating: '4.1',
    reviews: 'التقييم',
    about:
        'حضانة مخصصة لاستقبال الأطفال ورعايتهم في بيئة '
        'مناسبة وآمنة، لتمنح الوالدين فرصة أداء مناسك العمرة '
        'بكل راحة واطمئنان. توفر الحضانة غرفة خاصة لنوم '
        'الأطفال وخدمات العناية بهم وتغيير الحفاضات، '
        'وتعمل على مدار 24 ساعة.',
    workingHours: 'مفتوح 24 ساعة',
    phone: 'غير متوفر',
    features: [
      'غرفة خاصة للنوم',
      'تغيير الحفاضات',
      'مفتوح 24 ساعة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'نادي الأطفال',
    googleMapsUrl: 'https://maps.app.goo.gl/7vCT82w6DzkjsV8e9?g_st=ic',
    category: nurseriesCategory,
    description: 'نادي مخصص لرعاية الأطفال بالقرب من الحرم',
    location: 'الحرم المكي، مكة المكرمة',
    rating: '4.0',
    reviews: 'التقييم',
    about:
        'مكان مخصص لاستقبال الأطفال والعناية بهم في أجواء '
        'مناسبة، مع اهتمام براحتهم واحتياجاتهم اليومية. '
        'يتيح النادي للوالدين الاطمئنان على أطفالهم من خلال '
        'التحديثات المستمرة، ويهتم بتوفير بيئة لطيفة '
        'ومريحة للأطفال.',
    workingHours: 'طوال الأسبوع من 8:00 صباحًا إلى 7:45 مساءً',
    phone: 'غير متوفر',
    features: [
      'تحديثات للاطمئنان على الطفل',
      'خدمة تغيير الحفاضات',
      'تعامل لطيف مع الأطفال',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز بيتي مسكني',
    googleMapsUrl: 'https://maps.app.goo.gl/gEqdwdwfViz672ax9?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز لرعاية الأطفال في الشوقية',
    location: 'أسلم الطائي، الشوقية، مكة المكرمة',
    rating: '4.2',
    reviews: 'التقييم',
    about:
        'مركز يهتم برعاية الأطفال وتوفير بيئة مناسبة '
        'لاحتياجاتهم اليومية، ويقدم مجموعة من الأنشطة '
        'والفعاليات التي تساعد على تنمية مهاراتهم '
        'وتشجعهم على التفاعل والمشاركة. كما يوفر وجبات '
        'الفطور ويهتم بتقديم تجربة مريحة للأطفال.',
    workingHours: 'الأحد إلى الخميس من 6:00 صباحًا إلى 4:00 مساءً، والجمعة والسبت مغلق',
    phone: '0532781807',
    features: [
      'وجبات فطور',
      'حفلات وفعاليات',
      'أنشطة متنوعة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'روضة سواعد وأفكار',
    googleMapsUrl: 'https://maps.app.goo.gl/rGageHeNKJ5kwL6L8?g_st=ic',
    category: nurseriesCategory,
    description: 'روضة لتنمية مهارات الأطفال',
    location: 'ولي العهد، مكة المكرمة',
    rating: '4.9',
    reviews: 'التقييم',
    about:
        'أطفالكم هم أمانة في أعناقنا، ونسعى إلى توفير '
        'بيئة تعليمية وتربوية آمنة ومحفزة، تساعد الطفل '
        'على اكتشاف قدراته وتنمية مهاراته من خلال '
        'الأنشطة والمسابقات والبرامج المناسبة لعمره.',
    workingHours: 'من 6:30 صباحًا إلى 2:30 مساءً، والجمعة والسبت مغلق',
    phone: '0537505036',
    features: [
      'أنشطة متنوعة',
      'مسابقات للأطفال',
      'تنمية مهارات الطفل',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز ألوان الفرح',
    googleMapsUrl: 'https://maps.app.goo.gl/KutikCfYrwawyLQw7?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز لرعاية الأطفال في الكعكية',
    location: 'الكعكية، مكة المكرمة',
    rating: '4.5',
    reviews: 'التقييم',
    about:
        'مركز يقدم خدمات رعاية للأطفال في بيئة نظيفة '
        'ومناسبة، مع الاهتمام بتوفير الأمان والراحة '
        'للأطفال. ويقدم خدمات الرعاية خلال موسم الحج '
        'بما يساعد العائلات على الاطمئنان أثناء أداء '
        'مناسكهم.',
    workingHours: 'من 7:00 صباحًا إلى 5:00 مساءً، والجمعة والسبت مغلق',
    phone: '0539566688',
    features: [
      'رعاية خلال موسم الحج',
      'مكان نظيف',
      'بيئة آمنة للأطفال',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز أزهار القصر',
    googleMapsUrl: 'https://maps.app.goo.gl/4URfPSVXacatdxK77?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز ضيافة أطفال معتمد',
    location: 'الزايدي، مكة المكرمة',
    rating: '4.5',
    reviews: 'التقييم',
    about:
        'مركز ضيافة أطفال (حضانة أزهار القصر ومركز '
        'براعم الأزهار سابقًا)، وهو مركز معتمد في منصة قرة، '
        'ويقدم خدمات رعاية للأطفال في بيئة مناسبة '
        'تراعي احتياجاتهم اليومية.',
    workingHours: 'من 6:30 صباحًا إلى 6:00 مساءً، والجمعة والسبت مغلق',
    phone: '0547137949',
    features: [
      'تحديثات للاطمئنان',
      'توفير وجبات',
      'مكان نظيف',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز بيتي المثمر',
    googleMapsUrl: 'https://maps.google.com?q=%D9%85%D8%B1%D9%83%D8%B2%20%D8%A8%D9%8A%D8%AA%D9%8A%20%D8%A7%D9%84%D9%85%D8%AB%D9%85%D8%B1%20%D9%84%D8%B6%D9%8A%D8%A7%D9%81%D8%A9%20%D8%A7%D9%84%D8%A7%D8%B7%D9%81%D8%A7%D9%84%20%D8%A7%D9%84%D8%A7%D9%87%D9%84%D9%8A%D8%A9%D8%8C%202748%D8%8C%20%D9%85%D9%83%D8%A9%2024351&ftid=0x15c21bc3de186f0d:0xbd29fdb90c36b8ce&entry=gps&shh=CAE&lucs=,94297699,94231188,100821555,47071704,94218641,94282134,94286869,100820247,100822504,100838877,121816461,100849755&g_st=ic',
    category: nurseriesCategory,
    description: 'مركز رعاية أطفال في الشوقية',
    location: 'الشوقية، مكة المكرمة',
    rating: '4.3',
    reviews: 'التقييم',
    about:
        'مركز متخصص في رعاية الأطفال، ويهتم بتوفير '
        'بيئة مناسبة تجمع بين الرعاية والأنشطة التعليمية '
        'والترفيهية. يضم المركز كوادر ذات خبرة في التعامل '
        'مع الأطفال، ويوفر إمكانية الحجز عبر الإنترنت '
        'بالإضافة إلى تقديم الوجبات.',
    workingHours: 'من 7:00 صباحًا إلى 9:00 مساءً، والجمعة والسبت مغلق',
    phone: '0125310343',
    features: [
      'كوادر ذات خبرة',
      'حجز عبر الإنترنت',
      'توفير وجبات',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز أزهار الغد',
    googleMapsUrl: 'https://maps.app.goo.gl/aVUKpWpEuGMrikXT6?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز لرعاية الأطفال في حي الملك فهد',
    location: 'حي الملك فهد، مكة المكرمة',
    rating: 'غير متوفر',
    reviews: 'لا يوجد تقييم',
    about:
        'مركز يهتم باستقبال الأطفال وتوفير مكان مناسب '
        'لرعايتهم خلال اليوم، مع الحرص على النظافة '
        'والسلامة وتقديم أنشطة متنوعة تناسب الأطفال '
        'وتساعدهم على قضاء وقت مفيد وممتع.',
    workingHours: 'من 7:00 صباحًا إلى 7:00 مساءً، والجمعة والسبت مغلق',
    phone: '0541695047',
    features: [
      'أنشطة متنوعة',
      'مكان نظيف',
      'بيئة آمنة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'حضانة البط الصغير',
    googleMapsUrl: 'https://maps.app.goo.gl/GKcRyJZQDLRZCWPZ6?g_st=ic',
    category: nurseriesCategory,
    description: 'حضانة لرعاية الأطفال في حي الزهرة',
    location: 'حي الزهرة، مكة المكرمة',
    rating: '4.4',
    reviews: 'التقييم',
    about:
        'توفر الحضانة بيئة تمنح الطفل الأمان والطمأنينة '
        'والثقة، وتهتم بتعزيز التفاعل الاجتماعي بين الأطفال. '
        'كما تقدم رعاية متكاملة تشمل الأنشطة التعليمية '
        'والترفيهية، وأوقات النوم والتغذية، مع الحرص '
        'على متابعة احتياجات الطفل اليومية.',
    workingHours:
        'الأحد إلى الخميس من 6:30 صباحًا إلى 9:00 مساءً، '
        'والجمعة والسبت من 7:00 صباحًا إلى 9:00 مساءً',
    phone: '0553400669',
    features: [
      'تحديثات مستمرة',
      'حسن التعامل',
      'فعاليات متنوعة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'روضة طفلي النجيب',
    googleMapsUrl: 'https://maps.app.goo.gl/DAgg95oTreenhKAcA?g_st=ic',
    category: nurseriesCategory,
    description: 'روضة لرعاية الأطفال في الشوقية',
    location: 'الشوقية، مكة المكرمة',
    rating: '4.6',
    reviews: 'التقييم',
    about:
        'روضة تهتم برعاية الأطفال وتوفير أجواء مريحة '
        'ومناسبة لهم، مع الحرص على النظافة والتعامل '
        'الحنون وتقديم وجبات صحية تساعد على تلبية '
        'احتياجات الأطفال خلال اليوم.',
    workingHours: 'من 6:30 صباحًا إلى 6:00 مساءً، والجمعة والسبت مغلق',
    phone: '0565544212',
    features: [
      'وجبات صحية',
      'الاهتمام بالنظافة',
      'تعامل حنون',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'إنماء لتنمية المهارات',
    googleMapsUrl: 'https://maps.app.goo.gl/fDexABL22VrzdeyV6?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز لتنمية مهارات الأطفال',
    location: 'النوارية، مكة المكرمة',
    rating: '4.8',
    reviews: 'التقييم',
    about:
        'مركز يهتم بتنمية مهارات الأطفال من خلال برامج '
        'وأنشطة متنوعة وورش تدريبية وفعاليات ترفيهية. '
        'كما يوفر بيئة منظمة لمتابعة الأطفال والاهتمام '
        'بسلامتهم واحتياجاتهم.',
    workingHours: 'من 7:00 صباحًا إلى 8:30 مساءً، والجمعة والسبت مغلق',
    phone: '0549205491',
    features: [
      'مراقبة بالكاميرات',
      'ورش تدريبية',
      'فعاليات ترفيهية',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز الخطوات الأولى',
    googleMapsUrl: 'https://maps.app.goo.gl/x6p5CMCpPg8As8Qx9?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز رعاية وتأهيل للأطفال',
    location: 'الإسكان، مكة المكرمة',
    rating: '4.4',
    reviews: 'التقييم',
    about:
        'مركز يقدم خدمات رعاية وبرامج مخصصة للأطفال، '
        'ويستقبل حديثي الولادة، كما يوفر برامج خاصة '
        'لأطفال التوحد وأنشطة ترفيهية تساعد الأطفال '
        'على التعلم والتفاعل في بيئة مناسبة.',
    workingHours: 'من 6:30 صباحًا إلى 5:00 مساءً، والجمعة والسبت مغلق',
    phone: '0559398422',
    features: [
      'استقبال حديثي الولادة',
      'برامج خاصة لأطفال التوحد',
      'فعاليات ترفيهية',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز البداية السعيدة',
    googleMapsUrl: 'https://maps.app.goo.gl/gSQKj5MgZdPfYXhi6?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز رعاية أطفال في الإسكان',
    location: 'الإسكان، مكة المكرمة',
    rating: '3.6',
    reviews: 'التقييم',
    about:
        'مركز يهدف إلى توفير بيئة آمنة ومناسبة للأطفال، '
        'من خلال أنشطة تفاعلية تساعدهم على التعلم '
        'والاكتشاف، وتشجعهم على المشاركة وتنمية '
        'مهاراتهم بطريقة ممتعة.',
    workingHours: 'من 6:00 صباحًا إلى 6:00 مساءً، والجمعة والسبت مغلق',
    phone: '0569610410',
    features: [
      'أنشطة تفاعلية',
      'بيئة آمنة',
      'تحفيز على التعلم',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز بناء الإنسان',
    googleMapsUrl: 'https://maps.app.goo.gl/u6WAGGU5eaWeQViW7?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز لتنمية ورعاية الأطفال في العوالي',
    location: 'العوالي، مكة المكرمة',
    rating: '4.5',
    reviews: 'التقييم',
    about:
        'مركز يقدم خدمات متنوعة للأطفال تشمل جلسات '
        'النطق والتأسيس والتعليم، ويستقبل الأطفال '
        'من عمر شهرين، مع الاهتمام بتطوير مهاراتهم '
        'وتقديم برامج تناسب احتياجاتهم.',
    workingHours: 'طوال الأسبوع من 6:00 صباحًا إلى 11:59 مساءً',
    phone: '0563442726',
    features: [
      'جلسات نطق',
      'استقبال أطفال من عمر شهرين',
      'تأسيس وتعليم',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'مركز رعاية الأم',
    googleMapsUrl: 'https://maps.app.goo.gl/ozw155gyiYMMWP2t9?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز رعاية أطفال في العوالي',
    location: 'العوالي، مكة المكرمة',
    rating: '4.8',
    reviews: 'التقييم',
    about:
        'مركز يهتم برعاية الأطفال وتوفير احتياجاتهم '
        'اليومية في بيئة مناسبة، مع استقبال الرضع '
        'وتقديم وجبات نظيفة وأنشطة متنوعة تساعد '
        'الأطفال على قضاء وقت مريح ومفيد.',
    workingHours: 'من 6:30 صباحًا إلى 5:00 مساءً، والجمعة والسبت مغلق',
    phone: '0502070066',
    features: [
      'وجبات نظيفة',
      'استقبال الرضع',
      'أنشطة متنوعة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  // المركز القديم يبقى مستقلًا بصوره وبياناته
  Place(
    name: 'مركز شذى البراعم',
    googleMapsUrl: 'https://maps.google.com?q=CRCC+8QX%20%D9%85%D8%B1%D9%83%D8%B2%20%D8%B4%D8%B0%D9%89%20%D8%A7%D9%84%D8%A8%D8%B1%D8%A7%D8%B9%D9%85%D8%8C%20%D8%B7%D8%B1%D9%8A%D9%82%20%D8%A7%D8%A8%D8%B1%D8%A7%D9%87%D9%8A%D9%85%20%D8%A7%D9%84%D8%AE%D9%84%D9%8A%D9%84%D8%8C%20%D8%A7%D9%84%D8%B4%D8%A8%D9%8A%D9%83%D8%A9%D8%8C%20%D9%85%D9%83%D8%A9%2024231&ftid=0x15c2050041333269:0x58ec322264ae938e&entry=gps&shh=CAE&lucs=,94297699,94231188,100821555,47071704,94218641,94282134,94286869,100820247,100822504,100838877,121816461,100849755&g_st=ic',
    category: nurseriesCategory,
    description: 'داخل فندق حياة ريجنسي',
    location: 'جبل عمر، فندق حياة ريجنسي',
    rating: '4.8',
    reviews: 'التقييم',
    about:
        'مركز متخصص في رعاية الأطفال، يوفر بيئة آمنة ومريحة '
        'تساعد طفلك على قضاء وقت ممتع أثناء أداء الوالدين '
        'مناسك العمرة. كما يتيح للأهل الاطمئنان على أطفالهم '
        'من خلال التحديثات المستمرة، بالإضافة إلى الأنشطة '
        'المناسبة لأعمار الأطفال واحتياجاتهم.',
    workingHours: 'مفتوح 24 ساعة',
    phone: 'غير متوفر',
    features: [
      'تحديثات مستمرة للاطمئنان على طفلك',
      'أنشطة مناسبة للأطفال',
      'مفتوح 24 ساعة',
    ],
    images: [
      'assets/Shatha1.jpeg',
      'assets/Shatha2.jpeg',
      'assets/Shatha3.jpeg',
    ],
    icon: Icons.child_care_outlined,
  ),

  Place(
    name: 'شذى البراعم - فرع الخالدية',
    googleMapsUrl: 'https://maps.app.goo.gl/YbbbHRiTEgrXpxEz8?g_st=ic',
    category: nurseriesCategory,
    description: 'مركز تعليمي وتربوي للأطفال',
    location: 'الخالدية، مكة المكرمة',
    rating: '4.6',
    reviews: 'التقييم',
    about:
        'مركز تعليمي وتربوي للأطفال في مكة يقدم برامج '
        'تأسيس وأنشطة تعليمية وترفيهية لتنمية مهارات الطفل '
        'في بيئة آمنة ومحفزة بإشراف كوادر متخصصة.',
    workingHours: 'من 7:00 صباحًا إلى 5:00 مساءً، والجمعة والسبت مغلق',
    phone: '0500848587',
    features: [
      'تحديثات للاطمئنان',
      'ألعاب متنوعة',
      'أسعار ممتازة',
    ],
    images: [],
    icon: Icons.child_care_outlined,
  ),

  // المطاعم والمقاهي

  Place(
    name: 'MADO',
    category: restaurantsCategory,
    description: 'مطعم ومقهى في أبراج الساعة',
    location: 'أبراج الساعة، مكة المكرمة',
    rating: '4.1',
    reviews: 'التقييم',
    about:
        'مطعم ومقهى يتميز بموقعه في أبراج الساعة وإطلالته '
        'على الحرم المكي، ويوفر تجربة مناسبة للعائلات '
        'مع خيارات متنوعة من المأكولات والمشروبات، '
        'بالإضافة إلى توفر كراسي مخصصة للأطفال.',
    workingHours: 'جميع الأيام من 6:00 صباحًا إلى 1:00 صباحًا',
    phone: '012 594 4002',
    features: [
      'إطلالة على الحرم',
      'متوفر كراسي أطفال',
      'جلسات مناسبة للعائلات',
    ],
    images: [
      'assets/mado1.jpeg',
      'assets/mado2.jpeg',
      'assets/mado3.jpeg',
    ],
    icon: Icons.local_cafe_outlined,
  ),

  // الفنادق

  Place(
    name: 'فندق ساعة مكة المكرمة (فيرمونت)',
    googleMapsUrl: 'https://maps.app.goo.gl/798o8qZ4knH5jbKW7?g_st=ic',
    category: hotelsCategory,
    description: 'فندق فاخر في أبراج البيت',
    location: 'أبراج البيت (وقف الملك عبد العزيز)، مكة المكرمة',
    rating: '4.2',
    reviews: 'التقييم',
    about:
        'يُعد فندق ساعة مكة المكرمة (فيرمونت) من الفنادق '
        'الفاخرة المطلة على المسجد الحرام، ويتميز بموقعه '
        'المباشر بالقرب من ساحات الحرم. يوفر الفندق مرافق '
        'وخدمات تناسب العائلات، إلى جانب مرافق مخصصة للأطفال. '
        'وبحسب المعلومات المتوفرة، فإن نوادي الأطفال ودور '
        'الحضانة الداخلية مخصصة غالبًا لنزلاء الفندق، '
        'ولا يُستقبل الأطفال من الخارج عادةً إلا بترتيب خاص '
        'وموافقة إدارة الفندق.',
    workingHours: 'يرجى التواصل مع الفندق لمعرفة مواعيد خدمات الأطفال',
    phone: '0125717777',
    features: [
      'مباشرة على ساحات الحرم',
      'مرافق وخدمات للعائلات',
      'خدمات رعاية ونوادٍ مخصصة للأطفال',
    ],
    images: [],
    icon: Icons.hotel_outlined,
  ),

  Place(
    name: 'فندق دار التوحيد إنتركونتيننتال',
    googleMapsUrl: 'https://maps.app.goo.gl/Rix92emsj15Mz9vc9?g_st=ic',
    category: hotelsCategory,
    description: 'فندق فاخر مواجه للمسجد الحرام',
    location: 'أمام باب الملك فهد، مكة المكرمة',
    rating: '4.8',
    reviews: 'التقييم',
    about:
        'يتميز فندق دار التوحيد إنتركونتيننتال بموقعه '
        'المميز أمام المسجد الحرام، مما يجعله خيارًا مناسبًا '
        'للعائلات الراغبة في الإقامة بالقرب من الحرم. '
        'يوفر الفندق أجواء راقية وخدمات ضيافة متنوعة '
        'ومرافق تساعد العائلات على الاستمتاع بإقامة مريحة. '
        'وبحسب المعلومات المتوفرة، تقتصر خدمات الحضانة '
        'ونوادي الأطفال على النزلاء المقيمين في الفندق.',
    workingHours: 'يرجى التواصل مع الفندق لمعرفة مواعيد خدمات الأطفال',
    phone: '0125295000',
    features: [
      'مواجه للحرم مباشرة',
      'قريب من بوابة الملك عبد العزيز',
      'بيئة ملائمة للعائلات وعناية بالصغار',
    ],
    images: [],
    icon: Icons.hotel_outlined,
  ),

  Place(
    name: 'فندق العنوان جبل عمر مكة',
    googleMapsUrl: 'https://maps.app.goo.gl/J3KKDWRFoB3tpfkE8?g_st=ic',
    category: hotelsCategory,
    description: 'فندق فاخر في منطقة جبل عمر',
    location: 'جبل عمر، مكة المكرمة',
    rating: '4.6',
    reviews: 'التقييم',
    about:
        'يقدم فندق العنوان جبل عمر مكة تجربة إقامة فاخرة '
        'للعائلات بالقرب من المسجد الحرام. يتميز بتصميمه '
        'العصري وأجنحته الواسعة التي توفر مساحة وراحة '
        'للعائلات، مع مجموعة من الخدمات والمرافق التي '
        'تجعل الإقامة أكثر سهولة وراحة. وبحسب المعلومات '
        'المتوفرة، فإن مرافق الترفيه والأندية الداخلية '
        'مخصصة للنزلاء المقيمين في الفندق فقط.',
    workingHours: 'يرجى التواصل مع الفندق لمعرفة مواعيد خدمات الأطفال',
    phone: '0125531444',
    features: [
      'تصاميم عائلية متكاملة',
      'أجنحة واسعة تناسب العائلات',
      'مرافق وخدمات للنزلاء',
    ],
    images: [],
    icon: Icons.hotel_outlined,
  ),

  Place(
    name: 'فندق بولمان زمزم مكة',
    googleMapsUrl: 'https://maps.app.goo.gl/dLb2H2LqFtGXJeir8?g_st=ic',
    category: hotelsCategory,
    description: 'فندق عائلي في مجمع أبراج البيت',
    location: 'مجمع أبراج البيت (وقف الملك عبد العزيز)، مكة المكرمة',
    rating: '4.6',
    reviews: 'التقييم',
    about:
        'يتميز فندق بولمان زمزم مكة بموقعه في مجمع أبراج '
        'البيت ومواجهته للمسجد الحرام، مما يسهل على العائلات '
        'الوصول إلى الحرم. يوفر الفندق خيارات إقامة وخدمات '
        'ضيافة متنوعة تناسب احتياجات العائلات، مع مرافق '
        'مساندة تساعد على توفير إقامة مريحة. وبحسب المعلومات '
        'المتوفرة، فإن خدمات الأطفال مخصصة لأطفال النزلاء '
        'المقيمين في الفندق ولا تتوفر للأطفال من الخارج.',
    workingHours: 'يرجى التواصل مع الفندق لمعرفة مواعيد خدمات الأطفال',
    phone: '0125715555',
    features: [
      'مواجه للحرم مباشرة',
      'سهولة الوصول إلى المسجد الحرام',
      'خدمات ضيافة مساندة للأطفال',
    ],
    images: [],
    icon: Icons.hotel_outlined,
  ),

  Place(
    name: 'فندق سويسوتيل مكة',
    googleMapsUrl: 'https://maps.app.goo.gl/KPZrnhDihrZJdvxY7?g_st=ic',
    category: hotelsCategory,
    description: 'فندق فاخر في مجمع أبراج البيت',
    location: 'مجمع أبراج البيت، مكة المكرمة',
    rating: '4.8',
    reviews: 'التقييم',
    about:
        'يقع فندق سويسوتيل مكة ضمن مجمع أبراج البيت بالقرب '
        'من المسجد الحرام، ويتميز بموقعه الذي يسهل حركة '
        'العائلات والوصول إلى الحرم. يوفر الفندق إقامة '
        'مريحة وخدمات ضيافة ومرافق مناسبة للعائلات، '
        'مع أجواء تساعد النزلاء الصغار وعائلاتهم على '
        'الاستمتاع بإقامتهم. وبحسب المعلومات المتوفرة، '
        'تقتصر الاستفادة من مرافق الفندق على النزلاء '
        'المقيمين فيه فقط.',
    workingHours: 'يرجى التواصل مع الفندق لمعرفة مواعيد خدمات الأطفال',
    phone: '0125718222',
    features: [
      'مدخل يسهل حركة العائلات والعربات',
      'بيئة مريحة للنزلاء الصغار',
      'مرافق وخدمات مناسبة للعائلات',
    ],
    images: [],
    icon: Icons.hotel_outlined,
  ),
];

// تصنيفات الخدمات الظاهرة في التطبيق
const List<String> serviceCategories = [
  hotelsCategory,
  nurseriesCategory,
  restaurantsCategory,
  volunteerCategory,
];

// صور البطاقات العلوية للخدمات
String getCategoryImage(String category) {
  if (category == nurseriesCategory) {
    return 'assets/Hadana.jpeg';
  }

  if (category == restaurantsCategory) {
    return 'assets/Mat3am.jpeg';
  }

  return '';
}
// التطبيق الرئيسي
class RawdApp extends StatelessWidget {
  const RawdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'روض الحرمين',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forest,
          primary: forest,
          secondary: sage,
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

// الشعار
class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/logo.jpeg',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.local_florist_outlined,
            color: forest,
            size: size * 0.8,
          );
        },
      ),
    );
  }
}

// صفحة البداية
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                cream,
                Color(0xFFE8E6D8),
                sage,
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 10),
                  Column(
                    children: [
                      const AppLogo(size: 170),
                      const SizedBox(height: 12),
                      const Text(
                        'روض الحرمين',
                        style: TextStyle(
                          color: forest,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'معًا.. لرعاية أطفالكم',
                        style: TextStyle(
                          color: darkText,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 40),
                      const Text(
                        'خدمات متكاملة للعائلة\nفي قلب الحرمين',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkText,
                          fontSize: 18,
                          height: 1.8,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: forest,
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'ابدأ الآن   ←',
                            style: TextStyle(fontSize: 19),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'لديك حساب؟ سجّل الدخول',
                        style: TextStyle(color: darkText),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// صفحة تسجيل الدخول
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      showMessage(
        context,
        'يرجى إدخال البريد الإلكتروني وكلمة المرور',
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainShell(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const AppLogo(size: 160),
                  const SizedBox(height: 15),
                  const Text(
                    'روض الحرمين',
                    style: TextStyle(
                      color: forest,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'أهلًا بكِ، سجّلي دخولك للمتابعة',
                    style: TextStyle(color: darkText),
                  ),
                  const SizedBox(height: 35),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: inputDecoration(
                      'البريد الإلكتروني',
                      Icons.email_outlined,
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passwordController,
                    obscureText: hidePassword,
                    decoration: inputDecoration(
                      'كلمة المرور',
                      Icons.lock_outline,
                    ).copyWith(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: FilledButton(
                      onPressed: login,
                      style: FilledButton.styleFrom(
                        backgroundColor: forest,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'تسجيل الدخول',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// تنسيق حقول الإدخال
InputDecoration inputDecoration(String hint, IconData icon) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, color: forest),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
  );
}

// هيكل التطبيق والتنقل
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  String firstName = '';

  final Set<String> favorites = {};

  void updateFirstName(String name) {
    setState(() {
      firstName = name;
    });
  }

  void toggleFavorite(String name) {
    setState(() {
      if (favorites.contains(name)) {
        favorites.remove(name);
      } else {
        favorites.add(name);
      }
    });
  }

  void openCategory(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryPage(
          category: category,
          favorites: favorites,
          onFavorite: toggleFavorite,
        ),
      ),
    ).then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        firstName: firstName,
        onOpenCategory: openCategory,
        favorites: favorites,
        onFavorite: toggleFavorite,
      ),
      ServicesPage(onOpenCategory: openCategory),
      FavoritesPage(
        favorites: favorites,
        onFavorite: toggleFavorite,
      ),
      ProfilePage(
        firstName: firstName,
        onNameChanged: updateFirstName,
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: pages[selectedIndex],
        ),
        bottomNavigationBar: NavigationBar(
          height: 72,
          backgroundColor: const Color(0xFFFFFCF7),
          indicatorColor: pale,
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: forest),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view, color: forest),
              label: 'الخدمات',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite, color: forest),
              label: 'المفضلة',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: forest),
              label: 'الملف الشخصي',
            ),
          ],
        ),
      ),
    );
  }
}

// الصفحة الرئيسية
class HomePage extends StatelessWidget {
  final String firstName;
  final void Function(String) onOpenCategory;
  final Set<String> favorites;
  final void Function(String) onFavorite;

  const HomePage({
    super.key,
    required this.firstName,
    required this.onOpenCategory,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundColor: pale,
              child: Icon(
                Icons.person,
                color: forest,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    firstName.isEmpty
                        ? 'مرحبًا بكِ في'
                        : 'مرحبًا $firstName',
                  ),
                  const Text(
                    'روض الحرمين',
                    style: TextStyle(
                      color: forest,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsPage(),
                  ),
                );
              },
              icon: const Icon(
                Icons.notifications_none,
                color: forest,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const HaramBanner(),
        const SizedBox(height: 15),
        SearchBox(onOpenCategory: onOpenCategory),
        const SizedBox(height: 20),
        const SectionHeading(title: 'خدماتنا'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.15,
          children: [
            ServiceCard(
              title: hotelsCategory,
              icon: Icons.hotel_outlined,
              onTap: () => onOpenCategory(hotelsCategory),
            ),
            ServiceCard(
              title: restaurantsCategory,
              icon: Icons.local_cafe_outlined,
              onTap: () => onOpenCategory(restaurantsCategory),
            ),
            ServiceCard(
              title: nurseriesCategory,
              icon: Icons.child_care_outlined,
              onTap: () => onOpenCategory(nurseriesCategory),
            ),
            ServiceCard(
              title: volunteerCategory,
              icon: Icons.volunteer_activism_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const VolunteerPage(),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFE5E4D5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'روض الحرمين يساعدك على الوصول إلى الخدمات المناسبة لطفلك بسهولة.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: forest,
              fontSize: 17,
              fontWeight: FontWeight.bold,
              height: 1.8,
            ),
          ),
        ),
      ],
    );
  }
}

// بانر الرئيسية
class HaramBanner extends StatelessWidget {
  const HaramBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [forest, sage],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 8,
            bottom: -15,
            child: Icon(
              Icons.mosque_outlined,
              size: 150,
              color: Colors.white.withValues(alpha: 0.15),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'كل ما تحتاجينه لرعاية أطفالك',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'في رحلتك إلى الحرمين',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// شريط البحث
class SearchBox extends StatefulWidget {
  final void Function(String) onOpenCategory;

  const SearchBox({
    super.key,
    required this.onOpenCategory,
  });

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  final controller = TextEditingController();
  String search = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String? findCategory(String value) {
    final query = value.trim().toLowerCase();

    if (query.isEmpty) return null;

    if (query.contains('فندق') ||
        query.contains('فنادق') ||
        query.contains('فيرمونت') ||
        query.contains('دار التوحيد') ||
        query.contains('العنوان') ||
        query.contains('بولمان') ||
        query.contains('سويسوتيل') ||
        query.contains('hotel')) {
      return hotelsCategory;
    }

    if (query.contains('مطاعم') ||
        query.contains('مطعم') ||
        query.contains('مقاهي') ||
        query.contains('مقهى') ||
        query.contains('كافيه') ||
        query.contains('mado')) {
      return restaurantsCategory;
    }

    if (query.contains('حضان') ||
        query.contains('رعاية') ||
        query.contains('شذى') ||
        query.contains('براعم') ||
        query.contains('شاطئ الرمال') ||
        query.contains('نادي الأطفال') ||
        query.contains('بيتي مسكني') ||
        query.contains('ألوان الفرح') ||
        query.contains('أزهار القصر') ||
        query.contains('بيتي المثمر') ||
        query.contains('أزهار الغد') ||
        query.contains('البط الصغير') ||
        query.contains('طفلي النجيب') ||
        query.contains('إنماء') ||
        query.contains('الخطوات الأولى') ||
        query.contains('البداية السعيدة') ||
        query.contains('بناء الإنسان') ||
        query.contains('رعاية الأم')) {
      return nurseriesCategory;
    }

    if (query.contains('تطوع') || query.contains('مساعدة')) {
      return volunteerCategory;
    }

    for (final category in serviceCategories) {
      if (category.contains(query)) {
        return category;
      }
    }

    return null;
  }

  void openResult() {
    final category = findCategory(search);

    if (category == null) {
      showMessage(context, 'لم يتم العثور على الخدمة');
      return;
    }

    controller.clear();

    setState(() {
      search = '';
    });

    widget.onOpenCategory(category);
  }

  @override
  Widget build(BuildContext context) {
    final result = findCategory(search);

    return Column(
      children: [
        TextField(
          controller: controller,
          onChanged: (value) {
            setState(() {
              search = value;
            });
          },
          onSubmitted: (_) => openResult(),
          decoration: InputDecoration(
            hintText: 'ابحثي عن خدمة أو مكان ...',
            prefixIcon: const Icon(
              Icons.search,
              color: forest,
            ),
            suffixIcon: IconButton(
              onPressed: () {
                controller.clear();
                setState(() {
                  search = '';
                });
              },
              icon: const Icon(Icons.close),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        if (search.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: result == null
                ? const ListTile(
                    title: Text('لا توجد خدمة مطابقة'),
                    leading: Icon(
                      Icons.search_off,
                      color: sage,
                    ),
                  )
                : ListTile(
                    leading: const Icon(
                      Icons.search,
                      color: forest,
                    ),
                    title: Text(result),
                    trailing: const Icon(
                      Icons.arrow_back_ios,
                      size: 15,
                      color: sage,
                    ),
                    onTap: openResult,
                  ),
          ),
      ],
    );
  }
}

// عنوان القسم
class SectionHeading extends StatelessWidget {
  final String title;

  const SectionHeading({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: forest,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

// بطاقة الخدمة
class ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFFCF7),
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: const Color(0xFFE7E1D5),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: forest,
                size: 34,
              ),
              const SizedBox(height: 9),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: darkText,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// صورة أعلى صفحة الخدمة
class CategoryImageBanner extends StatelessWidget {
  final String category;

  const CategoryImageBanner({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final image = getCategoryImage(category);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 165,
        width: double.infinity,
        child: image.isEmpty
            ? Container(
                color: sage,
                child: Center(
                  child: Text(
                    category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            : Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: sage,
                    alignment: Alignment.center,
                    child: Text(
                      category,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

// صفحة الخدمات
class ServicesPage extends StatelessWidget {
  final void Function(String) onOpenCategory;

  const ServicesPage({
    super.key,
    required this.onOpenCategory,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionHeading(title: 'الخدمات'),
        const SizedBox(height: 15),
        SearchBox(onOpenCategory: onOpenCategory),
        const SizedBox(height: 20),
        const SectionHeading(title: 'جميع الخدمات'),
        const SizedBox(height: 12),
        ServiceCard(
          title: hotelsCategory,
          icon: Icons.hotel_outlined,
          onTap: () => onOpenCategory(hotelsCategory),
        ),
        const SizedBox(height: 12),
        ServiceCard(
          title: nurseriesCategory,
          icon: Icons.child_care_outlined,
          onTap: () => onOpenCategory(nurseriesCategory),
        ),
        const SizedBox(height: 12),
        ServiceCard(
          title: restaurantsCategory,
          icon: Icons.local_cafe_outlined,
          onTap: () => onOpenCategory(restaurantsCategory),
        ),
        const SizedBox(height: 12),
        ServiceCard(
          title: volunteerCategory,
          icon: Icons.volunteer_activism_outlined,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const VolunteerPage(),
              ),
            );
          },
        ),
      ],
    );
  }
}
// صفحة الأماكن داخل كل خدمة
class CategoryPage extends StatelessWidget {
  final String category;
  final Set<String> favorites;
  final void Function(String) onFavorite;

  const CategoryPage({
    super.key,
    required this.category,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final items = places
        .where((place) => place.category == category)
        .toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(category),
          backgroundColor: cream,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CategoryImageBanner(category: category),
            const SizedBox(height: 15),
            if (items.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('لا توجد أماكن مضافة حاليًا'),
                ),
              )
            else
              ...items.map(
                (place) => PlaceTile(
                  place: place,
                  isFavorite: favorites.contains(place.name),
                  onFavorite: () => onFavorite(place.name),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// بطاقة المكان
class PlaceTile extends StatelessWidget {
  final Place place;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const PlaceTile({
    super.key,
    required this.place,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlaceDetailsPage(
              place: place,
              isFavorite: isFavorite,
              onFavorite: onFavorite,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 7),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCF7),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFFE9E2D7),
          ),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: onFavorite,
              icon: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isFavorite ? Colors.redAccent : sage,
              ),
            ),
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: pale,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                place.icon,
                size: 34,
                color: forest,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      color: forest,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    place.description,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: gold,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place.rating,
                        style: const TextStyle(
                          color: darkText,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_left,
              color: sage,
            ),
          ],
        ),
      ),
    );
  }
}

// معرض الصور في تفاصيل المكان
class PlaceImageGallery extends StatefulWidget {
  final List<String> images;
  final String placeName;

  const PlaceImageGallery({
    super.key,
    required this.images,
    required this.placeName,
  });

  @override
  State<PlaceImageGallery> createState() => _PlaceImageGalleryState();
}

class _PlaceImageGalleryState extends State<PlaceImageGallery> {
  final PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 270,
        width: double.infinity,
        decoration: BoxDecoration(
          color: pale,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.placeName.contains('فندق')
                  ? Icons.hotel_outlined
                  : Icons.child_care_outlined,
              color: forest,
              size: 65,
            ),
            const SizedBox(height: 12),
            Text(
              widget.placeName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: forest,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'لا توجد صور متاحة حاليًا',
              style: TextStyle(color: darkText),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 270,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: PageView.builder(
                  controller: pageController,
                  itemCount: widget.images.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Image.asset(
                      widget.images[index],
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: pale,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            color: forest,
                            size: 65,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: forest.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${currentPage + 1}/${widget.images.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.images.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: currentPage == index ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: currentPage == index ? forest : sage,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
// صفحة تفاصيل المكان
class PlaceDetailsPage extends StatefulWidget {
  final Place place;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const PlaceDetailsPage({
    super.key,
    required this.place,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  State<PlaceDetailsPage> createState() => _PlaceDetailsPageState();
}

class _PlaceDetailsPageState extends State<PlaceDetailsPage> {
  late bool favorite;

  @override
  void initState() {
    super.initState();
    favorite = widget.isFavorite;
  }

  void changeFavorite() {
    widget.onFavorite();
    setState(() {
      favorite = !favorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
            children: [
              Stack(
                children: [
                  PlaceImageGallery(
                    images: place.images,
                    placeName: place.name,
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_forward,
                          color: forest,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          favorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: favorite ? Colors.red : forest,
                        ),
                        onPressed: changeFavorite,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                place.name,
                style: const TextStyle(
                  color: forest,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: pale,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    place.category,
                    style: const TextStyle(
                      color: forest,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: gold,
                    size: 23,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    place.rating,
                    style: const TextStyle(
                      color: darkText,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    place.reviews,
                    style: const TextStyle(color: sage),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: forest,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      place.location,
                      style: const TextStyle(
                        color: darkText,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // بطاقات المميزات الثلاث
              Row(
                children: [
                  Expanded(
                    child: FeatureCard(
                      icon: Icons.star_outline,
                      title: place.features[0],
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: FeatureCard(
                      icon: Icons.family_restroom_outlined,
                      title: place.features[1],
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: FeatureCard(
                      icon: Icons.child_care_outlined,
                      title: place.features[2],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),
              const SectionHeading(title: 'نبذة عن المكان'),
              const SizedBox(height: 12),
              Text(
                place.about,
                style: const TextStyle(
                  color: darkText,
                  fontSize: 16,
                  height: 1.9,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFCF7),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(
                    color: const Color(0xFFE9E2D7),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: forest,
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'مواعيد العمل',
                            style: TextStyle(
                              color: forest,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            place.workingHours,
                            style: const TextStyle(
                              color: darkText,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: forest,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          if (place.phone == 'غير متوفر') {
                            showMessage(
                              context,
                              'رقم التواصل غير متوفر حاليًا',
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text('التواصل مع المكان'),
                                  content: Text(
                                    'رقم الهاتف: ${place.phone}',
                                    textDirection: TextDirection.rtl,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext);
                                      },
                                      child: const Text('إغلاق'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        },
                        icon: const Icon(Icons.phone),
                        label: const Text(
                          'التواصل مع المكان',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: forest,
                          side: const BorderSide(color: forest),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () async {
                          final mapsUrl = place.googleMapsUrl;
                          if (mapsUrl == null || mapsUrl.isEmpty) {
                            showMessage(
                              context,
                              'موقع المكان غير متوفر حاليًا',
                            );
                            return;
                          }

                          final uri = Uri.parse(mapsUrl);
                          try {
                            final opened = await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                            if (!opened && context.mounted) {
                              showMessage(context, 'تعذر فتح الموقع');
                            }
                          } catch (_) {
                            if (context.mounted) {
                              showMessage(context, 'تعذر فتح الموقع');
                            }
                          }
                        },
                        icon: const Icon(Icons.location_on_outlined),
                        label: const Text(
                          'الموقع',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// بطاقات مميزات المكان
class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 125,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF7),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE9E2D7),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: forest,
            size: 30,
          ),
          const SizedBox(height: 9),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: darkText,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// صفحة المفضلة
class FavoritesPage extends StatelessWidget {
  final Set<String> favorites;
  final void Function(String) onFavorite;

  const FavoritesPage({
    super.key,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final items = places
        .where((place) => favorites.contains(place.name))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionHeading(title: 'المفضلة'),
        const SizedBox(height: 15),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 90),
            child: Column(
              children: [
                Icon(
                  Icons.favorite_border,
                  color: sage,
                  size: 65,
                ),
                SizedBox(height: 15),
                Text(
                  'ما أضفتِ أي مكان للمفضلة حتى الآن',
                  style: TextStyle(color: darkText),
                ),
              ],
            ),
          )
        else
          ...items.map(
            (place) => PlaceTile(
              place: place,
              isFavorite: true,
              onFavorite: () => onFavorite(place.name),
            ),
          ),
      ],
    );
  }
}
// الملف الشخصي
class ProfilePage extends StatelessWidget {
  final String firstName;
  final void Function(String) onNameChanged;

  const ProfilePage({
    super.key,
    required this.firstName,
    required this.onNameChanged,
  });

  @override
  Widget build(BuildContext context) {
    final rows = [
      [Icons.person_outline, 'بياناتي الشخصية'],
      [Icons.notifications_none, 'الإشعارات'],
      [Icons.mail_outline, 'تواصل معنا'],
      [Icons.info_outline, 'عن التطبيق'],
      [Icons.settings_outlined, 'الإعدادات'],
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 30, 22, 20),
      children: [
        const CircleAvatar(
          radius: 43,
          backgroundColor: pale,
          child: Icon(
            Icons.person,
            color: forest,
            size: 48,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          firstName.isEmpty ? 'مستخدم روض الحرمين' : firstName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: forest,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          'مستخدم بالتطبيق',
          textAlign: TextAlign.center,
          style: TextStyle(color: darkText),
        ),
        const SizedBox(height: 28),
        ...rows.map(
          (row) => Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCF7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE9E2D7),
              ),
            ),
            child: ListTile(
              leading: Icon(
                row[0] as IconData,
                color: forest,
              ),
              title: Text(
                row[1] as String,
                style: const TextStyle(color: darkText),
              ),
              trailing: const Icon(
                Icons.chevron_left,
                color: sage,
              ),
              onTap: () {
                final title = row[1] as String;

                if (title == 'بياناتي الشخصية') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PersonalDataPage(
                        currentName: firstName,
                        onSave: onNameChanged,
                      ),
                    ),
                  );
                } else if (title == 'الإشعارات') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsPage(),
                    ),
                  );
                } else if (title == 'تواصل معنا') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ContactPage(),
                    ),
                  );
                } else if (title == 'عن التطبيق') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AboutAppPage(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SettingsPage(),
                    ),
                  );
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 15),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const WelcomePage(),
              ),
              (route) => false,
            );
          },
          icon: const Icon(Icons.logout),
          label: const Text('تسجيل الخروج'),
          style: OutlinedButton.styleFrom(
            foregroundColor: forest,
            side: const BorderSide(color: sage),
            padding: const EdgeInsets.all(14),
          ),
        ),
      ],
    );
  }
}

// صفحة البيانات الشخصية
class PersonalDataPage extends StatefulWidget {
  final String currentName;
  final void Function(String) onSave;

  const PersonalDataPage({
    super.key,
    required this.currentName,
    required this.onSave,
  });

  @override
  State<PersonalDataPage> createState() => _PersonalDataPageState();
}

class _PersonalDataPageState extends State<PersonalDataPage> {
  late final TextEditingController firstNameController;
  final secondNameController = TextEditingController();
  final ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController(
      text: widget.currentName,
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    secondNameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  void saveData() {
    final name = firstNameController.text.trim();
    final secondName = secondNameController.text.trim();
    final age = ageController.text.trim();

    if (name.isEmpty || secondName.isEmpty || age.isEmpty) {
      showMessage(context, 'يرجى تعبئة جميع البيانات');
      return;
    }

    widget.onSave(name);
    showMessage(context, 'تم حفظ البيانات بنجاح');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('بياناتي الشخصية'),
          backgroundColor: cream,
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SectionHeading(title: 'المعلومات الشخصية'),
            const SizedBox(height: 20),
            TextField(
              controller: firstNameController,
              decoration: inputDecoration(
                'الاسم الأول',
                Icons.person_outline,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: secondNameController,
              decoration: inputDecoration(
                'الاسم الثاني',
                Icons.person_outline,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: inputDecoration(
                'العمر',
                Icons.calendar_today_outlined,
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 55,
              child: FilledButton(
                onPressed: saveData,
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                ),
                child: const Text(
                  'إرسال',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// صفحة الإشعارات
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإشعارات'),
          backgroundColor: cream,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.notifications_none,
                color: sage,
                size: 65,
              ),
              SizedBox(height: 15),
              Text(
                'لا توجد إشعارات',
                style: TextStyle(
                  color: darkText,
                  fontSize: 17,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// صفحة تواصل معنا
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تواصل معنا'),
          backgroundColor: cream,
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.support_agent,
              size: 75,
              color: forest,
            ),
            const SizedBox(height: 20),
            const Text(
              'نسعد بتواصلك معنا',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: forest,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            const Card(
              color: Color(0xFFFFFCF7),
              child: ListTile(
                leading: Icon(Icons.phone, color: forest),
                title: Text('رقم الهاتف'),
                subtitle: Text('+966 0000 000'),
              ),
            ),
            const Card(
              color: Color(0xFFFFFCF7),
              child: ListTile(
                leading: Icon(Icons.email_outlined, color: forest),
                title: Text('البريد الإلكتروني'),
                subtitle: Text('info@rawd-alharamain.com'),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'ملاحظة: بيانات التواصل المعروضة تجريبية.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: sage,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// صفحة عن التطبيق
class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('عن التطبيق'),
          backgroundColor: cream,
        ),
        body: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const Center(
              child: AppLogo(size: 130),
            ),
            const SizedBox(height: 15),
            const Text(
              'روض الحرمين',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: forest,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'تطبيق روض الحرمين هو منصة إلكترونية تهدف إلى مساعدة الأمهات المصاحبات لأطفالهن أثناء أداء مناسك الحج والعمرة في مكة المكرمة والمدينة المنورة، من خلال توفير معلومات وخدمات متكاملة تسهّل الوصول إلى مرافق رعاية الأطفال واحتياجاتهم، وتساعد الأم على أداء مناسكها براحة واطمئنان.',
              style: TextStyle(
                color: darkText,
                fontSize: 16,
                height: 2,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}

// صفحة الإعدادات
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإعدادات'),
          backgroundColor: cream,
        ),
        body: const Center(
          child: Text(
            'لا توجد إعدادات متاحة حاليًا',
            style: TextStyle(
              color: darkText,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

// صفحة المساعدة والتطوع
class VolunteerPage extends StatelessWidget {
  const VolunteerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المساعدة والتطوع'),
          backgroundColor: cream,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 165,
                width: double.infinity,
                child: Image.asset(
                  'assets/Tatawo3.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: sage,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.volunteer_activism,
                        color: Colors.white,
                        size: 75,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'معًا نصنع فرقًا وندعم مجتمعنا',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: forest,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            Card(
              color: const Color(0xFFFFFCF7),
              child: ListTile(
                leading: const Icon(
                  Icons.groups_outlined,
                  color: forest,
                ),
                title: const Text('التطوع'),
                subtitle: const Text('كن جزءًا من العطاء'),
                onTap: () {
                  showMessage(
                    context,
                    'سيتم إضافة نموذج التطوع لاحقًا',
                  );
                },
              ),
            ),
            Card(
              color: const Color(0xFFFFFCF7),
              child: ListTile(
                leading: const Icon(
                  Icons.support_agent,
                  color: forest,
                ),
                title: const Text('طلب المساعدة'),
                subtitle: const Text('نحن هنا لخدمتك'),
                onTap: () {
                  showMessage(
                    context,
                    'سيتم إضافة نموذج طلب المساعدة لاحقًا',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// رسائل التطبيق
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
    ),
  );
}