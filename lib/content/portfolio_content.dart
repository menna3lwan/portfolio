// Portfolio copy in English and Arabic. Source of facts: the CV dated
// December 2026 and the project notes agreed with Menna.
import 'models.dart';

abstract final class Ui {
  static const loading = Tx('Loading', 'جارٍ التحميل');
  static const work = Tx('Work', 'المشاريع');
  static const experience = Tx('Experience', 'الخبرة');
  static const openSource = Tx('Open source', 'المصدر المفتوح');
  static const skills = Tx('Skills', 'المهارات');
  static const about = Tx('About', 'عني');
  static const getInTouch = Tx('Get in touch', 'تواصل معي');
  static const myCv = Tx('my CV', 'سيرتي');
  static const hireMe = Tx('hire me', 'وظّفني');
  static const search = Tx('Search…', 'ابحث…');
  static const menu = Tx('Menu', 'القائمة');
  static const darkMode = Tx('Dark mode', 'الوضع الداكن');
  static const kicker = Tx(
    'Menna Elwan · software engineer',
    'منة علوان · مهندسة برمجيات',
  );
  static const headStart = Tx(
    'I build Flutter apps that',
    'أبني تطبيقات Flutter',
  );
  static const headMark = Tx('keep working', 'تظل تعمل');
  static const headEnd = Tx(
    'when the network doesn’t.',
    'حتى حين تنقطع الشبكة.',
  );
  static const seeWork = Tx('See my work', 'شاهد مشاريعي');
  static const readCv = Tx('Read my CV', 'اقرأ سيرتي الذاتية');
  static const statsNote = Tx(
    '*Two in training and internships, two in professional work.',
    '*سنتان في التدريب وسنتان في العمل المهني.',
  );
  static const classOf = Tx('class of 2026', 'دفعة 2026');
  static const pullPlug = Tx('psst… pull the plug!', 'جرّب اقطع النت!');
  static const tryOffline = Tx('Try offline mode', 'جرّب وضع عدم الاتصال');
  static const online = Tx('Online', 'متصل');
  static const offline = Tx('Offline', 'غير متصل');
  static const newInvoice = Tx('+ New invoice', '+ فاتورة جديدة');
  static const synced = Tx('Synced', 'تمت المزامنة');
  static const queued = Tx('Queued', 'في الانتظار');
  static const invoice = Tx('Invoice', 'فاتورة');
  static const nowNote = Tx('what I’m doing right now', 'ما أعمل عليه الآن');
  static const workedAt = Tx(
    'Where I’ve worked and trained',
    'أماكن عملت وتدربت فيها',
  );
  static const rulesKicker = Tx('my little rules', 'قواعدي الصغيرة');
  static const howTitle = Tx('How I work', 'كيف أعمل');
  static const notesKicker = Tx('stuck on my wall', 'على الحيطة عندي');
  static const notesTitle = Tx('Sticky notes', 'ستيكي نوتس');
  static const notesHint = Tx(
    'tap to flip, drag to move',
    'اضغط لتقلبها واسحبها لتحركها',
  );
  static const tidy = Tx('Tidy up', 'رتّبها');
  static const workKicker = Tx('the fun part', 'الجزء الممتع');
  static const workTitle = Tx('Selected work', 'مشاريع مختارة');
  static const workSub = Tx(
    'Open a card to read the challenge and what I built.',
    'افتح البطاقة لتقرأ التحدي وما بنيته.',
  );
  static const myPart = Tx('My part', 'دوري');
  static const readIt = Tx('Read it', 'اقرأ المزيد');
  static const close = Tx('Close', 'إغلاق');
  static const challenge = Tx('The challenge', 'التحدي');
  static const viewCode = Tx('View code on GitHub', 'الكود على GitHub');
  static const noMatch = Tx(
    'No project matches that search.',
    'لا يوجد مشروع يطابق البحث.',
  );
  static const xpKicker = Tx('one step at a time', 'خطوة بخطوة');
  static const xpTitle = Tx('The whole journey', 'الرحلة كاملة');
  static const xpSub = Tx(
    'Work, freelance, internships, training and teaching. Tap a row for details.',
    'عمل وعمل حر وتدريب وتدريس. اضغط على أي صف للتفاصيل.',
  );
  static const ossKicker = Tx('giving back', 'ردّ الجميل');
  static const ossSub = Tx(
    'Three pull requests sent upstream to Flutter projects.',
    'ثلاثة طلبات دمج أُرسلت إلى مشاريع Flutter.',
  );
  static const viewOnGitHub = Tx('View on GitHub', 'شاهده على GitHub');
  static const skillsKicker = Tx('my toolbox', 'صندوق أدواتي');
  static const sayHello = Tx('say hello', 'قل مرحبًا');
  static const contactTitle = Tx(
    'Have an app that has to work?',
    'عندك تطبيق لازم يشتغل؟',
  );
  static const contactSub = Tx(
    'Tell me about it. I reply by email.',
    'احكِ لي عنه، وأرد بالبريد.',
  );
  static const copy = Tx('Copy', 'نسخ');
  static const copied = Tx('Email copied', 'تم نسخ البريد');
  static const zoomIn = Tx('Zoom in', 'تكبير');
  static const fitWidth = Tx('Fit width', 'ملاءمة العرض');
  static const downloadPdf = Tx('Download PDF', 'تحميل PDF');
  static const cvTitle = Tx('Menna Elwan · CV', 'منة علوان · السيرة الذاتية');
}

const stats = <Stat>[
  Stat('4', Tx('years of Flutter & Dart*', 'سنوات Flutter وDart*')),
  Stat('2', Tx('apps on the stores', 'تطبيقان على المتاجر')),
  Stat('1,500+', Tx('customers sharing them', 'عميل يستخدمهما')),
  Stat('3', Tx('open-source pull requests', 'طلبات دمج مفتوحة المصدر')),
];

const summary = Tx(
  'Software engineer with four years of Flutter and Dart, building cross-platform apps for iOS and Android. At XPER I built the Offline Mode module and published two apps to Google Play and the App Store for the same 1,500+ customers. I also contribute to open-source Flutter projects.',
  'مهندسة برمجيات بخبرة أربع سنوات في Flutter وDart، أبني تطبيقات متعددة المنصات لنظامي iOS وAndroid. في XPER بنيت وحدة العمل دون اتصال، ونشرت تطبيقين على Google Play وApp Store لنفس العملاء وعددهم أكثر من 1,500. وأساهم في مشاريع Flutter مفتوحة المصدر.',
);

const currentRoles = <CurrentRole>[
  CurrentRole(
    Tx('UXPERIA · contract', 'UXPERIA · عقد'),
    Tx('Since Dec 2026', 'منذ ديسمبر 2026'),
    Tx('Mobile Development Team Lead', 'قائدة فريق تطوير الموبايل'),
    Tx(
      'Leading mobile development in Flutter: technical direction, delivery planning and code quality.',
      'أقود تطوير الموبايل بـ Flutter: التوجّه التقني وتخطيط التسليم وجودة الكود.',
    ),
  ),
  CurrentRole(
    Tx('B Developer · 3 months', 'B Developer · ثلاثة أشهر'),
    Tx('Since Dec 2026', 'منذ ديسمبر 2026'),
    Tx('Mobile App Developer Intern', 'متدربة تطوير تطبيقات موبايل'),
    Tx(
      'Building Flutter features on a medical product as part of a team.',
      'أبني خصائص بـ Flutter في منتج طبي ضمن فريق.',
    ),
  ),
  CurrentRole(
    Tx('XPER · ERP'),
    Tx('Since Jan 2026', 'منذ يناير 2026'),
    Tx('Flutter Developer', 'مطوّرة Flutter'),
    Tx(
      'Gold ERP, offline mode and CRM modules on feature-first Clean Architecture.',
      'وحدات Gold ERP والعمل دون اتصال وCRM على Clean Architecture حسب الميزة.',
    ),
  ),
];

const organisations = <String>[
  'XPER',
  'UXPERIA',
  'B Developer',
  'Elevate',
  'NTI',
  'Dragons',
  'Cellula',
  'DEPI',
  'Almentor',
];

const principles = <Principle>[
  Principle(
    Tx('Decide where state lives.', 'أحدد أين تعيش الحالة.'),
    Tx(
      'Feature-first Clean Architecture, so a new feature is a folder, not a decision.',
      'Clean Architecture حسب الميزة، فتصبح الميزة الجديدة مجلدًا لا قرارًا.',
    ),
  ),
  Principle(
    Tx('Give every failure a known state.', 'لكل فشل حالة معروفة.'),
    Tx(
      'Offline, expired token or failed payment, the app knows what happens next.',
      'انقطاع الاتصال أو انتهاء الرمز أو فشل الدفع: التطبيق يعرف ما التالي.',
    ),
  ),
  Principle(
    Tx('Keep it that way with tests.', 'وأحافظ على ذلك بالاختبارات.'),
    Tx(
      'Unit and widget tests with bloc_test and mockito.',
      'اختبارات وحدات وواجهات بـ bloc_test وmockito.',
    ),
  ),
];

const stickyNotes = <StickyNote>[
  StickyNote(
    Tx('Offline?', 'من غير نت؟'),
    Tx(
      'Saved locally, queued, then replayed. Each operation carries a UUID.',
      'تتحفظ محليًا في طابور ثم تُعاد، ولكل عملية UUID.',
    ),
  ),
  StickyNote(
    Tx('Big data grids?', 'جداول ضخمة؟'),
    Tx(
      'Editable PlutoGrid: inline editing, keyboard focus and RTL.',
      'PlutoGrid قابلة للتعديل: تحرير مباشر وتنقّل بالكيبورد وRTL.',
    ),
  ),
  StickyNote(
    Tx('Token expired?', 'الرمز انتهى؟'),
    Tx(
      'Every request waits on one refresh, then replays.',
      'كل الطلبات تنتظر تحديثًا واحدًا ثم تُعاد.',
    ),
  ),
  StickyNote(
    Tx('Licence not approved?', 'رخصة غير معتمدة؟'),
    Tx(
      'The router keeps the doctor on the pending screen.',
      'المُوجِّه يُبقي الطبيبة على شاشة الانتظار.',
    ),
  ),
  StickyNote(
    Tx('7th nationwide!', 'السابعة على الجمهورية!'),
    Tx(
      'DEPI, mobile development track, 2024.',
      'مبادرة رواد مصر الرقمية، مسار الموبايل، 2024.',
    ),
  ),
  StickyNote(
    Tx('I teach too', 'وبدرّس كمان'),
    Tx(
      'Python fundamentals, live online, at Almentor.',
      'أساسيات Python في جلسات مباشرة على Almentor.',
    ),
  ),
];

const filters = <ProjectFilter>[
  ProjectFilter(null, Tx('All', 'الكل')),
  ProjectFilter(ProjectKind.professional, Tx('Professional', 'مهني')),
  ProjectFilter(ProjectKind.freelance, Tx('Freelance', 'عمل حر')),
  ProjectFilter(ProjectKind.training, Tx('Training', 'تدريب')),
  ProjectFilter(ProjectKind.team, Tx('Team project', 'مشروع فريق')),
];

const projects = <Project>[
  Project(
    title: Tx('XPER ERP client apps', 'تطبيقات عملاء XPER ERP'),
    meta: Tx('Professional · 2026 · ERP', 'مهني · 2026 · ERP'),
    initial: 'X',
    image: 'xper',
    kinds: {ProjectKind.professional},
    description: Tx(
      'Gold ERP for gold and jewelry trading, Offline Mode with sync on reconnection, and CRM Customers. Two linked apps: Xper Stock (Google Play) for inventory counts by record or barcode, and Xper Data (App Store) for transactions, invoices and notes.',
      'Gold ERP لتجارة الذهب والمجوهرات، ووضع العمل دون اتصال مع المزامنة، وعملاء CRM. تطبيقان مترابطان: Xper Stock على Google Play لجرد المخزون بالسجل أو الباركود، وXper Data على App Store للمعاملات والفواتير والملاحظات.',
    ),
    myPart: Tx(
      'Built editable PlutoGrid data grids, integrated Paymob payments with transaction-state tracking and error recovery, and Firebase Auth and Cloud Messaging.',
      'بنيت جداول PlutoGrid قابلة للتعديل، ودمجت مدفوعات Paymob مع تتبّع حالة المعاملة والتعافي من الأخطاء، وFirebase Auth وCloud Messaging.',
    ),
    challenge: Tx(
      'Operations had to keep working without a connection and never be applied twice. They persist locally, queue, and replay with retry, each carrying a UUID.',
      'يجب أن تستمر العمليات دون اتصال وألا تُنفَّذ مرتين. تُحفظ محليًا في طابور وتُعاد مع المحاولة، ولكلٍّ منها UUID.',
    ),
    stack: [
      'Flutter',
      'GetX',
      'Clean Architecture',
      'Sembast',
      'PlutoGrid',
      'Paymob',
    ],
  ),
  Project(
    title: Tx(
      'Hen Lehen · telemedicine for women',
      'هُنَّ لَهُنَّ · طب عن بُعد للنساء',
    ),
    meta: Tx(
      'Freelance · 2025–2026 · Two apps',
      'عمل حر · 2025–2026 · تطبيقان',
    ),
    initial: 'H',
    image: 'hen',
    kinds: {ProjectKind.freelance},
    description: Tx(
      'A patient app for booking and consultations and a doctor app for appointments and schedules, in Arabic and English. Delivered to the client and later sold as a product on Kafeel.',
      'تطبيق للمريضات للحجز والاستشارات وآخر للطبيبات للمواعيد والجداول، بالعربية والإنجليزية. سُلِّم للعميل ثم بِيع كمنتج على منصة كفيل.',
    ),
    myPart: Tx(
      'Built both apps end to end against the client’s .NET service layer.',
      'بنيت التطبيقين من البداية إلى النهاية على طبقة خدمات .NET الخاصة بالعميل.',
    ),
    challenge: Tx(
      'A doctor whose licence isn’t reviewed must never reach the dashboard. The rule lives in the router, so there is no path around it.',
      'الطبيبة التي لم تُراجَع رخصتها لا تصل إلى اللوحة أبدًا. القاعدة في المُوجِّه فلا طريق للالتفاف.',
    ),
    stack: [
      'Flutter',
      'BLoC',
      'Clean Architecture',
      'go_router',
      '.NET backend',
      'RTL',
    ],
  ),
  Project(
    title: Tx('Flower App'),
    meta: Tx(
      'Training · Elevate · Customer app',
      'تدريب · Elevate · تطبيق العميل',
    ),
    initial: 'F',
    image: 'flower',
    kinds: {ProjectKind.training, ProjectKind.team},
    description: Tx(
      'A customer client on a .NET microservices backend: OTP auth, paginated catalogue, cart and checkout, Stripe payments, map-based addresses and order tracking, in Arabic and English with RTL.',
      'تطبيق العميل على خدمات مصغّرة بـ .NET: دخول بـ OTP وكتالوج مقسّم وسلة ودفع بـ Stripe وعناوين على الخريطة وتتبّع الطلب، بالعربية والإنجليزية مع RTL.',
    ),
    myPart: Tx(
      'Began as a team project in Elevate’s programme where I worked on the Flutter client. I now maintain it independently.',
      'بدأ كمشروع فريق ضمن برنامج Elevate وعملت فيه على تطبيق Flutter، وأصونه الآن بمفردي.',
    ),
    challenge: Tx(
      'When a token expires, every request fails at once. Concurrent requests wait on a single refresh, then replay.',
      'حين ينتهي الرمز تفشل كل الطلبات معًا، فتنتظر تحديثًا واحدًا ثم تُعاد.',
    ),
    stack: [
      'Flutter',
      'BLoC / Cubit',
      'Retrofit',
      'get_it',
      'Stripe',
      'go_router',
    ],
    repository: 'https://github.com/menna3lwan/Flower-App',
  ),
  Project(
    title: Tx('Tracking App'),
    meta: Tx(
      'Training · Elevate · Driver app',
      'تدريب · Elevate · تطبيق السائق',
    ),
    initial: 'T',
    image: 'tracking',
    kinds: {ProjectKind.training, ProjectKind.team},
    description: Tx(
      'Driver-side delivery app: live location tracking, distance calculation, order status, and secure token storage with auto-refresh.',
      'تطبيق التوصيل من جهة السائق: تتبّع حي للموقع وحساب المسافة وحالة الطلب وتخزين آمن للرموز مع تحديث تلقائي.',
    ),
    myPart: Tx(
      'Began as a team project; I maintain it independently.',
      'بدأ كمشروع فريق وأصونه بمفردي.',
    ),
    challenge: Tx(
      'A driver’s position and order status have to stay current while they move.',
      'يجب أن يظل موقع السائق وحالة الطلب محدّثين أثناء الحركة.',
    ),
    stack: ['Flutter', 'BLoC / Cubit', 'Dio + Retrofit', 'freezed', 'Maps'],
    repository: 'https://github.com/menna3lwan/Tracking_app',
  ),
  Project(
    title: Tx('MentorX'),
    meta: Tx('Team project · Learning platform', 'مشروع فريق · منصة تعليمية'),
    initial: 'M',
    image: 'mentorx',
    kinds: {ProjectKind.team},
    description: Tx(
      'Student app with 20+ screens on the EduCore REST API, with AI-driven learning-path insights.',
      'تطبيق للطالب بأكثر من 20 شاشة على EduCore REST API، مع رؤى لمسار التعلم مدعومة بالذكاء الاصطناعي.',
    ),
    myPart: Tx(
      'Contributing member of a team: the shared localisation layer, the notification-service boundary, and parent authentication and financial repositories.',
      'عضوة مساهمة في فريق: طبقة الترجمة المشتركة، وحدود خدمة الإشعارات، ومستودعات المصادقة والماليات لولي الأمر.',
    ),
    challenge: Tx(
      'Two apps sharing one codebase without stepping on each other.',
      'تطبيقان يتشاركان قاعدة كود واحدة دون تعارض.',
    ),
    stack: ['Flutter', 'Melos', 'BLoC / Cubit', 'Dio'],
    repository: 'https://github.com/menna3lwan/mentor-x-app',
  ),
  Project(
    title: Tx('Online Exams', 'الامتحانات الإلكترونية'),
    meta: Tx('Training · Elevate · Solo', 'تدريب · Elevate · فردي'),
    initial: 'E',
    image: 'exams',
    kinds: {ProjectKind.training},
    description: Tx(
      'Sign in, choose a subject, sit a timed exam and review the result.',
      'سجّل الدخول، اختر المادة، أدِّ امتحانًا بوقت محدد ثم راجع النتيجة.',
    ),
    myPart: Tx(
      'Sole Flutter developer. Elevate provided the API and designs; the app is my work.',
      'مطوّرة Flutter الوحيدة. وفّرت Elevate الـ API والتصاميم، والتطبيق من عملي.',
    ),
    challenge: Tx(
      'A timed session with question navigation, several question types and answer review.',
      'جلسة بوقت محدد مع تنقّل بين الأسئلة وأنواع متعددة ومراجعة الإجابات.',
    ),
    stack: ['Flutter', 'BLoC / Cubit', 'Clean Architecture', 'Dio'],
    repository: 'https://github.com/menna3lwan/exam_app',
  ),
];

const journey = <Experience>[
  Experience(
    Tx('Dec 2026 – Present', 'ديسمبر 2026 – الآن'),
    Tx('Mobile Development Team Lead', 'قائدة فريق تطوير الموبايل'),
    Tx('UXPERIA · contract', 'UXPERIA · عقد'),
    [
      Tx(
        'Technical direction, delivery planning and code quality for Flutter mobile development.',
        'التوجّه التقني وتخطيط التسليم وجودة الكود لتطوير الموبايل بـ Flutter.',
      ),
    ],
  ),
  Experience(
    Tx('Dec 2026 – Present', 'ديسمبر 2026 – الآن'),
    Tx('Mobile App Developer Intern', 'متدربة تطوير تطبيقات موبايل'),
    Tx(
      'B Developer · 3-month, project-based',
      'B Developer · ثلاثة أشهر على مشروع',
    ),
    [
      Tx(
        'Flutter features on a medical product, in a collaborative team.',
        'خصائص Flutter في منتج طبي ضمن فريق.',
      ),
    ],
  ),
  Experience(
    Tx('Jan 2026 – Present', 'يناير 2026 – الآن'),
    Tx('Flutter Developer', 'مطوّرة Flutter'),
    Tx('XPER (ERP)'),
    [
      Tx(
        'Gold ERP, Offline Mode and CRM Customers modules on feature-first Clean Architecture.',
        'وحدات Gold ERP والعمل دون اتصال وعملاء CRM على Clean Architecture.',
      ),
      Tx(
        'Editable PlutoGrid grids, Paymob payments, Firebase Auth and Cloud Messaging with unit-tested logic.',
        'جداول PlutoGrid قابلة للتعديل ومدفوعات Paymob وFirebase Auth وCloud Messaging مع اختبارات للمنطق.',
      ),
      Tx(
        'Published Xper Stock (Google Play) for inventory counts by record or barcode, and Xper Data (App Store) for transactions, invoices and notes.',
        'نشر Xper Stock على Google Play لجرد المخزون بالسجل أو الباركود، وXper Data على App Store للمعاملات والفواتير والملاحظات.',
      ),
    ],
  ),
  Experience(
    Tx('Jun 2026 – Dec 2026', 'يونيو 2026 – ديسمبر 2026'),
    Tx('Advanced Flutter Development Intern', 'متدربة تطوير Flutter متقدم'),
    Tx('Elevate'),
    [
      Tx(
        'Flower App and Tracking App on Clean Architecture and BLoC / Cubit.',
        'تطبيقا Flower وTracking على Clean Architecture وBLoC / Cubit.',
      ),
      Tx(
        'Studied software architecture, system design, Agile and DevOps.',
        'دراسة هندسة البرمجيات وتصميم الأنظمة وAgile وDevOps.',
      ),
    ],
  ),
  Experience(
    Tx('2025 – 2026'),
    Tx('Freelance Flutter Developer', 'مطوّرة Flutter حرة'),
    Tx('Hen Lehen'),
    [
      Tx(
        'Two-app telemedicine platform delivered end to end: a patient app for booking and consultations and a doctor app for appointments and schedules, on a .NET service layer, Arabic / English with RTL. Later sold as a product on Kafeel.',
        'منصة طب عن بُعد بتطبيقين سُلِّمت كاملة: تطبيق للمريضات للحجز والاستشارات وآخر للطبيبات للمواعيد والجداول، على طبقة خدمات .NET، بالعربية والإنجليزية مع RTL. بِيعت لاحقًا كمنتج على منصة كفيل.',
      ),
    ],
  ),
  Experience(
    Tx('Dec 2025 – Feb 2026', 'ديسمبر 2025 – فبراير 2026'),
    Tx('Mobile Developer Intern', 'متدربة تطوير موبايل'),
    Tx('NTI'),
    [
      Tx(
        'Flutter features through pull requests, code review, branching and unit tests.',
        'خصائص Flutter عبر pull requests ومراجعة الكود والفروع واختبارات الوحدات.',
      ),
      Tx(
        'Movies app: the Home feed and Search.',
        'تطبيق الأفلام: الصفحة الرئيسية والبحث.',
      ),
    ],
  ),
  Experience(
    Tx('Aug 2025 – Feb 2026', 'أغسطس 2025 – فبراير 2026'),
    Tx('Software Development Intern', 'متدربة تطوير برمجيات'),
    Tx('Dragons · remote', 'Dragons · عن بُعد'),
    [
      Tx(
        'In-app chatbot integrating Google Gemini into the company’s Flutter clients.',
        'مساعد محادثة داخل التطبيق بدمج Google Gemini في تطبيقات الشركة.',
      ),
    ],
  ),
  Experience(
    Tx('Jul 2025 – Aug 2025', 'يوليو 2025 – أغسطس 2025'),
    Tx('Flutter Developer Intern', 'متدربة تطوير Flutter'),
    Tx('Cellula Technologies'),
    [
      Tx(
        'Two AI-integrated apps, weather and Gemini recipes. Received a recommendation letter.',
        'تطبيقان بالذكاء الاصطناعي للطقس ووصفات Gemini، مع خطاب توصية.',
      ),
    ],
  ),
  Experience(
    Tx('Feb 2025 – Apr 2025', 'فبراير 2025 – أبريل 2025'),
    Tx('Software Development Trainee', 'متدربة تطوير برمجيات'),
    Tx('Fuzetek'),
    [
      Tx(
        'Software life cycle, testing fundamentals, problem solving in Python and C++.',
        'دورة حياة البرمجيات وأساسيات الاختبار وحل المشكلات بـ Python وC++.',
      ),
    ],
  ),
  Experience(
    Tx('2024'),
    Tx('Freelance Software Developer', 'مطوّرة برمجيات حرة'),
    Tx('Gym Management System', 'نظام إدارة صالة رياضية'),
    [
      Tx(
        'Java Swing desktop app for coaches: login, members and payment tracking on MySQL.',
        'تطبيق سطح مكتب بـ Java Swing للمدربين: دخول وأعضاء ومتابعة المدفوعات على MySQL.',
      ),
    ],
  ),
  Experience(
    Tx('Jun 2024 – Dec 2024', 'يونيو 2024 – ديسمبر 2024'),
    Tx('Mobile Development Trainee', 'متدربة تطوير موبايل'),
    Tx(
      'Digital Egypt Pioneers Initiative (DEPI)',
      'مبادرة رواد مصر الرقمية (DEPI)',
    ),
    [
      Tx(
        '7th nationwide in the Mobile Development track.',
        'المركز السابع على الجمهورية في مسار تطوير الموبايل.',
      ),
      Tx(
        'Built the Shop module of the team’s fashion e-commerce graduation project.',
        'بنيت وحدة المتجر في مشروع تخرج الفريق للتجارة الإلكترونية.',
      ),
    ],
  ),
  Experience(
    Tx('Feb 2024 – Dec 2024', 'فبراير 2024 – ديسمبر 2024'),
    Tx('Coding Instructor', 'مدرّبة برمجة'),
    Tx('Almentor'),
    [
      Tx(
        'Programming fundamentals in Python, live online.',
        'أساسيات البرمجة بـ Python في جلسات مباشرة.',
      ),
    ],
  ),
  Experience(
    Tx('Aug 2024 – Sep 2024', 'أغسطس 2024 – سبتمبر 2024'),
    Tx('Flutter Developer Intern', 'متدربة تطوير Flutter'),
    Tx('Mindset'),
    [
      Tx(
        'UI and state management with Provider.',
        'الواجهات وإدارة الحالة بـ Provider.',
      ),
    ],
  ),
];

const pullRequests = <PullRequest>[
  PullRequest(
    'flutter_secure_storage',
    1316,
    Tx(
      'Windows read failures are no longer treated as an empty store.',
      'فشل القراءة على Windows لم يعد يُعامل كمخزن فارغ.',
    ),
    'https://github.com/juliansteenbakker/flutter_secure_storage/pull/1316',
  ),
  PullRequest(
    'pluto_grid',
    1165,
    Tx(
      'Configuration and text-direction changes now notify listeners.',
      'تغييرات الإعدادات واتجاه النص تُخطر المستمعين الآن.',
    ),
    'https://github.com/bosskmk/pluto_grid/pull/1165',
  ),
  PullRequest(
    'saber',
    1912,
    Tx(
      'Clamps horizontal panning when the canvas is zoomed in.',
      'تقييد السحب الأفقي عند تكبير مساحة الرسم.',
    ),
    'https://github.com/saber-notes/saber/pull/1912',
  ),
];

const skillGroups = <SkillGroup>[
  SkillGroup(
    Tx('Flutter & architecture', 'Flutter والمعمارية'),
    Tx(
      'Flutter, Dart, BLoC / Cubit, Riverpod, Provider, GetX, Clean Architecture, MVVM, MVI, Repository, Dependency Injection (get_it / injectable), OOP, SOLID',
    ),
    SkillIcon.architecture,
  ),
  SkillGroup(
    Tx('Data & backend', 'البيانات والخلفية'),
    Tx(
      'REST (Dio / Retrofit), WebSockets, Firebase (Auth, Firestore, FCM), OneSignal, Supabase, .NET service layers, Paymob, Stripe',
    ),
    SkillIcon.data,
  ),
  SkillGroup(
    Tx('Testing & quality', 'الاختبار والجودة'),
    Tx(
      'bloc_test, mockito, unit and widget testing, ISTQB fundamentals, Sentry, Flutter DevTools',
      'bloc_test وmockito واختبارات الوحدات والواجهات وأساسيات ISTQB وSentry وFlutter DevTools',
    ),
    SkillIcon.quality,
  ),
  SkillGroup(
    Tx('Delivery & tooling', 'التسليم والأدوات'),
    Tx(
      'Git, GitHub, Azure, Postman, Proxyman, Fastlane, Codemagic, Docker, Melos, PlutoGrid, Android SDK, Figma, Android Studio, VS Code',
    ),
    SkillIcon.tooling,
  ),
  SkillGroup(
    Tx('AI & Python', 'الذكاء الاصطناعي وPython'),
    Tx('FastAPI, LangChain / LangGraph'),
    SkillIcon.ai,
  ),
  SkillGroup(
    Tx('Databases', 'قواعد البيانات'),
    Tx('SQL Server, PostgreSQL'),
    SkillIcon.databases,
  ),
  SkillGroup(
    Tx('Languages', 'لغات البرمجة'),
    Tx('Dart, Java, Kotlin, Python, C++, C'),
    SkillIcon.languages,
  ),
  SkillGroup(
    Tx('CS foundations', 'أساسيات علوم الحاسب'),
    Tx(
      'Data structures and algorithms, system design, Agile SDLC',
      'هياكل البيانات والخوارزميات وتصميم الأنظمة وAgile SDLC',
    ),
    SkillIcon.foundations,
  ),
];

const aboutTitle = Tx(
  'The part users never see',
  'الجزء الذي لا يراه المستخدم',
);
const aboutParagraphs = <Tx>[
  Tx(
    'I’m a software developer who builds mobile products in Flutter. What I care about most is where state lives, how every failure resolves to a known state, and the tests that keep it that way.',
    'مطوّرة برمجيات أبني منتجات موبايل بـ Flutter. أكثر ما يهمني: أين تعيش الحالة، وكيف ينتهي كل فشل إلى حالة معروفة، والاختبارات التي تُبقيه كذلك.',
  ),
  Tx(
    'I also taught programming fundamentals in Python, which made me better at explaining technical decisions.',
    'ودرّست أساسيات البرمجة بـ Python، فصرت أقدر على شرح القرارات التقنية.',
  ),
];

const credentials = <Credential>[
  Credential(
    Tx('Education', 'التعليم'),
    Tx(
      'B.Sc. Computer Science & Artificial Intelligence',
      'بكالوريوس علوم الحاسب والذكاء الاصطناعي',
    ),
    Tx('Benha University · Aug 2022 – 2026', 'جامعة بنها · أغسطس 2022 – 2026'),
  ),
  Credential(
    Tx('Achievement', 'إنجاز'),
    Tx('7th place nationwide', 'المركز السابع على الجمهورية'),
    Tx(
      'Mobile Development track, Digital Egypt Pioneers Initiative (DEPI), Dec 2024',
      'مسار تطوير الموبايل، مبادرة رواد مصر الرقمية (DEPI)، ديسمبر 2024',
    ),
  ),
  Credential(
    Tx('Competitive programming', 'البرمجة التنافسية'),
    Tx('ECPC participant', 'مشاركة في ECPC'),
    Tx('2023'),
  ),
];

abstract final class Links {
  static const email = 'menna3lwan@gmail.com';
  static const github = 'https://github.com/menna3lwan';
  static const linkedIn = 'https://linkedin.com/in/menna-elwan';
  static const cvPdf = 'assets/assets/files/Menna-Elwan-CV.pdf';
}
