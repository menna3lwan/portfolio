// Portfolio copy in English and Arabic. Source of facts: the CV dated
// December 2026 and the project notes agreed with Menna. For the collab: her
// LinkedIn post of 19 December 2026 and the README of JOBY.
import 'models.dart';

abstract final class Ui {
  static const loading = Tx('Loading', 'جارٍ التحميل');
  static const work = Tx('Work', 'المشاريع');
  static const collab = Tx('Collab', 'كولاب');
  static const cases = Tx('What if', 'ماذا لو');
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

  /// Line by line, with the words to highlight in brackets.
  static const headline = [
    Tx('[Limited] edition.', 'إصدار [محدود].'),
    Tx('[Unlimited] updates.', 'تحديثات [بلا حدود].'),
  ];
  static const edition = Tx('EDITION 1 OF 1', 'إصدار 1 من 1');
  static const seeWork = Tx('See my work', 'شاهد مشاريعي');
  static const readCv = Tx('Read my CV', 'اقرأ سيرتي الذاتية');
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
  static const casesKicker = Tx('stuck on my wall', 'على الحائط عندي');
  static const casesTitle = Tx('What happens when…', 'ماذا يحدث حين…');
  static const casesSub = Tx(
    'Twelve things every product runs into sooner or later. Tap one for the tempting fix, the one I’d pick, and what it costs.',
    'اثنا عشر موقفًا يمر بها كل منتج عاجلًا أو آجلًا. اضغط على ورقة لترى الحل المُغري، والحل الذي أختاره، وثمنه.',
  );
  static const casesHint = Tx(
    'tap to open, drag to move',
    'اضغط لتفتحها واسحبها لتحركها',
  );
  static const tidy = Tx('Tidy up', 'رتّبها');
  static const tempting = Tx('tempting', 'المُغري');
  static const pick = Tx('my pick', 'ما أختاره');
  static const price = Tx('the price', 'الثمن');
  static const pause = Tx('Pause', 'إيقاف مؤقت');
  static const play = Tx('Play', 'تشغيل');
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
  static const readCode = Tx(
    'Read the code on GitHub',
    'اقرأ الكود على GitHub',
  );
  static const noMatch = Tx(
    'No project matches that search.',
    'لا يوجد مشروع يطابق البحث.',
  );
  static const collabKicker = Tx('two names on this one', 'هذا المشروع باسمين');
  static const collabSub = Tx(
    'JOBY, with Ismail Magdy. A place for jobs I checked myself.',
    'JOBY مع إسماعيل مجدي: مكان لوظائف تأكدتُ منها بنفسي.',
  );
  static const collabStamp = Tx('COLLAB NO. 1', 'كولاب رقم 1');
  static const jobyLive = Tx('Live now', 'متاح الآن');
  static const jobyMeta = Tx(
    'December 2026 · Website and dashboard',
    'ديسمبر 2026 · موقع ولوحة تحكم',
  );
  static const jobyTitle = Tx(
    'JOBY · jobs checked by a person',
    'JOBY · وظائف يراجعها إنسان',
  );
  static const jobyStory = Tx(
    'Most jobs now go through someone you know, and that is unfair to a lot of people. I have those connections, so I put the jobs I can reach on one website that anyone can search. No account needed.',
    'أغلب الوظائف اليوم تمر عبر شخص تعرفه، وهذا يظلم كثيرين. عندي هذه المعارف، فجمعتُ الوظائف التي أصل إليها في موقع واحد يبحث فيه أي شخص دون حساب.',
  );
  static const jobyPhoto = Tx(
    'The JOBY website in a browser and on a phone: a search field and job categories.',
    'موقع JOBY في المتصفح وعلى الموبايل: خانة بحث ومجالات الوظائف.',
  );
  static const openJoby = Tx('Open JOBY', 'افتح JOBY');
  static const jobyCode = Tx('Read the code', 'اقرأ الكود');
  static const jobyPost = Tx('The story on LinkedIn', 'القصة على LinkedIn');
  static const whoDidWhat = Tx('who did what', 'من فعل ماذا');
  static const menna = Tx('Menna', 'منة');
  static const mennaPart = Tx(
    'The website, the dashboard, the API with its database, and the daily automation.',
    'الموقع، ولوحة التحكم، والـ API بقاعدة بياناته، والأتمتة اليومية.',
  );
  static const ismail = Tx('Ismail', 'إسماعيل');
  static const ismailPart = Tx(
    'JOBY, the mobile app. The idea for this collab started there.',
    'تطبيق JOBY للموبايل، ومنه بدأت فكرة الكولاب.',
  );
  static const deskNote = Tx(
    'your turn: is this job real?',
    'دورك: هل هذه الوظيفة حقيقية؟',
  );
  static const deskTitle = Tx(
    'Nothing goes live on its own',
    'لا شيء يُنشر من تلقاء نفسه',
  );
  static const deskText = Tx(
    'Every morning at 9 I get new jobs, and the last word is mine. Take my seat.',
    'كل يوم الساعة 9 تصلني وظائف جديدة، والقرار الأخير لي. اجلس مكاني.',
  );
  static const publish = Tx('Publish', 'انشرها');
  static const throwAway = Tx('Throw away', 'ارمِها');
  static const startAgain = Tx('Start again', 'من البداية');
  static const firstJob = Tx(
    'First one today. Real?',
    'أول واحدة اليوم. حقيقية؟',
  );
  static const realJob = Tx('REAL', 'حقيقية');
  static const allReal = Tx(
    'All real. See you tomorrow at 9.',
    'كلها حقيقية. نلتقي غدًا الساعة 9.',
  );
  static const partsNote = Tx('for the curious ones', 'لمن يحب التفاصيل');
  static const partsTitle = Tx(
    'Four parts working together',
    'أربعة أجزاء تعمل معًا',
  );
  static const xpKicker = Tx('one step at a time', 'خطوة بخطوة');
  static const xpTitle = Tx('The whole journey', 'الرحلة كاملة');
  static const xpSub = Tx(
    'Work, freelance, internships, training and teaching. Tap a row for details.',
    'عمل وعمل حر وتدريب وتدريس. اضغط على أي صف للتفاصيل.',
  );
  static const ossKicker = Tx('giving back', 'ردّ الجميل');
  static const ossSub = Tx(
    'Three fixes I sent upstream. All three pull requests are still open.',
    'ثلاثة إصلاحات أرسلتها إلى مشاريعها الأصلية. طلبات الدمج الثلاثة ما زالت مفتوحة.',
  );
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
  static const writeToMe = Tx('Write me a letter', 'اكتب لي رسالة');
  static const copy = Tx('Copy', 'نسخ');
  static const copied = Tx('Email copied', 'تم نسخ البريد');
  static const zoomIn = Tx('Zoom in', 'تكبير');
  static const fitWidth = Tx('Fit width', 'ملاءمة العرض');
  static const downloadPdf = Tx('Download PDF', 'تحميل PDF');
  static const cvTitle = Tx('Menna Elwan · CV', 'منة علوان · السيرة الذاتية');
}

const stats = <Stat>[
  Stat('4', Tx('years of Flutter & Dart', 'سنوات Flutter وDart')),
  Stat('2', Tx('apps on the stores', 'تطبيقان على المتاجر')),
  Stat('1,500+', Tx('customers sharing them', 'عميل يستخدمهما')),
  Stat('3', Tx('open-source pull requests', 'طلبات دمج مفتوحة المصدر')),
];

const summary = Tx(
  'I’m a software engineer with four years of Flutter and Dart: two in training and internships, two in professional work. At XPER I built the Offline Mode of an ERP and published two linked apps that share 1,500+ customers: [Xper Stock](${Links.xperStock}) on Google Play and [Xper Data](${Links.xperData}) on the App Store.',
  'مهندسة برمجيات بخبرة أربع سنوات في Flutter وDart: سنتان في التدريب وسنتان في العمل المهني. في XPER بنيت وضع العمل دون اتصال لنظام ERP، ونشرت تطبيقين مترابطين يستخدمهما أكثر من 1,500 عميل: [Xper Stock](${Links.xperStock}) على Google Play و[Xper Data](${Links.xperData}) على App Store.',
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
      'Operations had to keep working without a connection and never be applied twice. They persist locally, queue, and replay with retry, each carrying a UUID. Payments get cut off too, so the state of every Paymob transaction is tracked and the app knows where an interrupted one stopped.',
      'يجب أن تستمر العمليات دون اتصال وألا تُنفَّذ مرتين. تُحفظ محليًا في طابور وتُعاد مع تكرار المحاولة، ولكلٍّ منها UUID. والمدفوعات تنقطع أيضًا، لذلك تُتتبَّع حالة كل معاملة Paymob ويعرف التطبيق أين توقفت المعاملة المنقطعة.',
    ),
    scene: Scene(
      'payment',
      Tx(
        'A payment is cut off after pending. The app reads that state, resumes from it and reaches paid.',
        'تنقطع عملية دفع بعد حالة الانتظار. يقرأ التطبيق تلك الحالة ويستأنف منها حتى يتم الدفع.',
      ),
    ),
    stack: [
      'Flutter',
      'GetX',
      'Clean Architecture',
      'Sembast',
      'PlutoGrid',
      'Paymob',
    ],
    links: [
      (
        Tx('Xper Stock on Google Play', 'Xper Stock على Google Play'),
        Links.xperStock,
      ),
      (
        Tx('Xper Data on the App Store', 'Xper Data على App Store'),
        Links.xperData,
      ),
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
      'A doctor stays on the pending screen until the license is approved. That rule lives in the router, so no route leads around it.',
      'تبقى الطبيبة على شاشة الانتظار حتى تُعتمد رخصتها. القاعدة في المُوجِّه نفسه، فلا طريق للالتفاف حولها.',
    ),
    scene: Scene(
      'guard',
      Tx(
        'The router sends a doctor to the pending screen twice. Once her license is approved, the same route lets her in.',
        'يرسل المُوجِّه الطبيبة إلى شاشة الانتظار مرتين. وحين تُعتمد رخصتها يُدخلها المسار نفسه.',
      ),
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
      'The customer’s side of a flower delivery service: OTP sign-in, paginated catalog, cart and checkout, Stripe payments, map-based addresses and order tracking on a .NET microservices backend, in Arabic and English with RTL.',
      'جهة العميل في خدمة توصيل زهور: دخول بـ OTP وكتالوج مقسّم وسلة ودفع بـ Stripe وعناوين على الخريطة وتتبّع الطلب، على خدمات مصغّرة بـ .NET، بالعربية والإنجليزية مع RTL.',
    ),
    myPart: Tx(
      'Began as a team project in Elevate’s programme where I worked on the Flutter client. I now maintain it independently.',
      'بدأ كمشروع فريق ضمن برنامج Elevate وعملت فيه على تطبيق Flutter، وأصونه الآن بمفردي.',
    ),
    challenge: Tx(
      'When the login token expires, one refresh runs while the other requests wait, then they all replay with the new token: [TokenRefreshCoordinator](${Links.flowerApp}/blob/main/lib/core/network/token_refresh_coordinator.dart) and [its tests](${Links.flowerApp}/blob/main/test/core/network/token_refresh_coordinator_test.dart).',
      'حين ينتهي رمز الدخول يعمل تحديث واحد وتنتظر بقية الطلبات، ثم تُعاد كلها بالرمز الجديد: [TokenRefreshCoordinator](${Links.flowerApp}/blob/main/lib/core/network/token_refresh_coordinator.dart) و[اختباراته](${Links.flowerApp}/blob/main/test/core/network/token_refresh_coordinator_test.dart).',
    ),
    scene: Scene(
      'refresh',
      Tx(
        'Three requests are refused, one refreshes the token while the others wait, then all three are sent again and succeed.',
        'تُرفض ثلاثة طلبات، فيحدّث واحد منها الرمز وينتظر الآخران، ثم تُرسل الثلاثة من جديد وتنجح.',
      ),
    ),
    stack: [
      'Flutter',
      'BLoC / Cubit',
      'Retrofit',
      'get_it',
      'Stripe',
      'go_router',
    ],
    links: [(Ui.readCode, Links.flowerApp)],
    note: Tx(
      'start here if you want to read code',
      'ابدأ من هنا إن أردت قراءة الكود',
    ),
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
      'The driver’s side of the same flower delivery service: live location tracking, distance calculation, order status, and secure token storage with auto-refresh.',
      'جهة السائق في خدمة توصيل الزهور نفسها: تتبّع حي للموقع وحساب المسافة وحالة الطلب، وتخزين آمن للرموز مع تحديث تلقائي.',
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
    links: [(Ui.readCode, '${Links.github}/Tracking_app')],
  ),
  Project(
    title: Tx('MentorX'),
    meta: Tx('Team project · Learning platform', 'مشروع فريق · منصة تعليمية'),
    initial: 'M',
    image: 'mentorx',
    kinds: {ProjectKind.team},
    description: Tx(
      'A pair of learning apps, for students and for parents, in one Melos workspace. The student app has 20+ screens on the EduCore REST API, with AI-driven learning-path insights.',
      'تطبيقان للتعلم، واحد للطلاب وآخر لأولياء الأمور، في مساحة عمل Melos واحدة. تطبيق الطالب بأكثر من 20 شاشة على EduCore REST API، مع رؤى لمسار التعلم مدعومة بالذكاء الاصطناعي.',
    ),
    myPart: Tx(
      'Contributing member of a team: the shared localization layer, the notification-service boundary, and parent authentication and financial repositories.',
      'عضوة مساهمة في فريق: طبقة الترجمة المشتركة، وحدود خدمة الإشعارات، ومستودعات المصادقة والماليات لولي الأمر.',
    ),
    challenge: Tx(
      'Two apps sharing one codebase without stepping on each other.',
      'تطبيقان يتشاركان قاعدة كود واحدة دون تعارض.',
    ),
    stack: ['Flutter', 'Melos', 'BLoC / Cubit', 'Dio'],
    links: [(Ui.readCode, '${Links.github}/mentor-x-app')],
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
    links: [(Ui.readCode, '${Links.github}/exam_app')],
  ),
];

/// The job that JOBY has before the visitor starts.
const firstOnline = Tx('Accountant', 'محاسب/ة');

const jobNotes = <JobNote>[
  JobNote(
    real: true,
    title: Tx('Flutter Developer', 'مطوّر/ة Flutter'),
    place: Tx('Cairo · on site', 'القاهرة · من المكتب'),
    sign: Tx('the company confirmed it', 'الشركة أكدتها'),
    onPublish: Tx('It’s live!', 'نُشرت!'),
    onThrow: Tx('Wait, that one is real.', 'لحظة، هذه حقيقية.'),
  ),
  JobNote(
    real: false,
    title: Tx('Work from home!!!', 'شغل من البيت!!!'),
    place: Tx('Huge salary, no skills', 'مرتب خيالي بلا خبرة'),
    sign: Tx('pay a small fee first', 'ادفع رسومًا أولًا'),
    onPublish: Tx(
      'No way. Real jobs don’t ask you to pay.',
      'مستحيل. الوظيفة الحقيقية لا تطلب الدفع.',
    ),
    onThrow: Tx(
      'Right. Real jobs don’t ask you to pay.',
      'صح. الوظيفة الحقيقية لا تطلب الدفع.',
    ),
  ),
  JobNote(
    real: false,
    title: Tx('Data Analyst', 'محلل/ة بيانات'),
    place: Tx('Remote', 'عن بُعد'),
    sign: Tx('closed yesterday', 'أُغلق التقديم أمس'),
    onPublish: Tx('Too late, it closed yesterday.', 'فات الأوان، أُغلقت أمس.'),
    onThrow: Tx('Good eye. It closed yesterday.', 'عين خبيرة. أُغلقت أمس.'),
  ),
  JobNote(
    real: true,
    title: Tx('UI Designer', 'مصمم/ة واجهات'),
    place: Tx('Alexandria · hybrid', 'الإسكندرية · هجين'),
    sign: Tx('the Apply link works', 'رابط التقديم يعمل'),
    onPublish: Tx('It’s live!', 'نُشرت!'),
    onThrow: Tx('Wait, that one is real.', 'لحظة، هذه حقيقية.'),
  ),
];

const jobyParts = <SystemPart>[
  SystemPart(
    'site',
    Tx('Website', 'الموقع'),
    ['Next.js'],
    Tx(
      'So search engines can read it, and a shared link shows the job itself. In Arabic and English.',
      'لتقرأه محركات البحث، ويعرض الرابط الوظيفة نفسها عند مشاركته. بالعربية والإنجليزية.',
    ),
  ),
  SystemPart(
    'chart',
    Tx('Dashboard', 'لوحة التحكم'),
    ['Flutter Web'],
    Tx(
      'How many people saw each job and how many pressed Apply. Feedback lands here, and every change is logged.',
      'كم شخصًا رأى كل وظيفة وكم ضغط على التقديم. تصلني هنا الآراء، ويُسجَّل كل تغيير.',
    ),
  ),
  SystemPart(
    'database',
    Tx('API and database', 'الـ API وقاعدة البيانات'),
    ['Cloudflare Workers', 'D1'],
    Tx(
      'The only door to the data. The rules live here, so nothing gets around them.',
      'الباب الوحيد إلى البيانات. القواعد كلها هنا، فلا شيء يلتف حولها.',
    ),
  ),
  SystemPart(
    'alarm',
    Tx('Automation', 'الأتمتة'),
    ['Gemini', 'Claude'],
    Tx(
      'Collects jobs every day, skips the ones already there, and leaves the rest to me as drafts.',
      'تجمع الوظائف كل يوم، وتتخطى الموجود منها، وتترك لي الباقي كمسودات.',
    ),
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
    repository: 'flutter_secure_storage',
    number: 1316,
    title: Tx(
      'One locked file could erase every saved value',
      'ملف مقفول واحد كان يمكن أن يمحو كل القيم المحفوظة',
    ),
    summary: Tx(
      'On Windows, a storage file that failed to read, because it was locked for example, was treated as empty, and the next write erased every other saved value. With the fix, only a missing file counts as empty.',
      'على Windows كان ملف التخزين الذي تتعذر قراءته، لأنه مقفول مثلًا، يُعامل كأنه فارغ، فتمحو الكتابة التالية كل القيم الأخرى المحفوظة. مع الإصلاح لا يُعد فارغًا إلا الملف غير الموجود.',
    ),
    scene: Scene(
      'storage',
      Tx(
        'Before: a locked file looks empty, so one write erases it. After: the write stops and the saved values stay.',
        'قبل: يبدو الملف المقفول فارغًا فتمحوه كتابة واحدة. بعد: تتوقف الكتابة وتبقى القيم المحفوظة.',
      ),
    ),
    url:
        'https://github.com/juliansteenbakker/flutter_secure_storage/pull/1316',
  ),
  PullRequest(
    repository: 'pluto_grid',
    number: 1165,
    title: Tx(
      'The grid changed direction and its cells didn’t',
      'غيّر الجدول اتجاهه ولم تغيّره خلاياه',
    ),
    summary: Tx(
      'Changing the text direction or the configuration updated the grid but never told its cells, so they kept the old look until something else redrew them. The fix notifies them, and waits for the end of the frame when the change comes during a build.',
      'كان تغيير اتجاه النص أو الإعدادات يُحدّث الجدول دون أن يُخطر خلاياه، فتبقى على شكلها القديم حتى يعيد شيء آخر رسمها. الإصلاح يُخطرها، وينتظر نهاية الإطار إن جاء التغيير أثناء build.',
    ),
    scene: Scene(
      'grid',
      Tx(
        'A grid switches from English to Arabic. Before: its cells keep their old look. After: they turn around with it.',
        'جدول ينتقل من الإنجليزية إلى العربية. قبل: تحتفظ خلاياه بشكلها القديم. بعد: تنقلب معه.',
      ),
    ),
    url: 'https://github.com/bosskmk/pluto_grid/pull/1165',
  ),
  PullRequest(
    repository: 'saber',
    number: 1912,
    title: Tx(
      'Zooming in pushed the page away',
      'كان التكبير يدفع الصفحة بعيدًا',
    ),
    summary: Tx(
      'The gap beside a page kept growing as you zoomed in, up to about ten times. The fix clamps horizontal panning to the page’s own width, so the page stays centered.',
      'كانت المسافة بجوار الصفحة تتسع كلما زاد التكبير، حتى نحو عشرة أضعاف. الإصلاح يحصر السحب الأفقي في عرض الصفحة نفسها، فتبقى في المنتصف.',
    ),
    scene: Scene(
      'zoom',
      Tx(
        'Before: zooming in pushes the page to the side. After: it stays centered.',
        'قبل: يدفع التكبير الصفحة إلى الجانب. بعد: تبقى في المنتصف.',
      ),
    ),
    url: 'https://github.com/saber-notes/saber/pull/1912',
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
  static const xperStock =
      'https://play.google.com/store/apps/details?id=com.dataheros.jard';
  static const xperData = 'https://apps.apple.com/app/id6754386308';
  static const flowerApp = '$github/Flower-App';
  static const joby = Tx(
    'https://joby-web.joby-webmenna-jobyworkersdev.workers.dev/',
    'https://joby-web.joby-webmenna-jobyworkersdev.workers.dev/ar',
  );

  /// My part of JOBY is on this branch.
  static const jobyCode =
      'https://github.com/Ismail-Magdy/joby/tree/feat/deployment';
  static const jobyPost =
      'https://www.linkedin.com/posts/menna-elwan_flutter-nextjs-cloudflare-share-7539824357527814144-zQpj/';
  static const ismail = 'https://www.linkedin.com/in/ismailmagdy021/';
}
