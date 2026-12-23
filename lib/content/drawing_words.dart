// Arabic for the words inside the drawings, which assets/drawings.json has in
// English. Code, numbers and names of tools stay as they are.

/// [english] as an Arabic visitor reads it in a drawing.
String inArabic(String english) =>
    _arabic[english] ??
    // The rows of a long list.
    switch (english.split(' ')) {
      ['row', final number] => 'صف $number',
      ['after', final number] => 'بعد $number',
      _ => english,
    };

const _arabic = <String, String>{
  // The plug.
  'Online': 'متصل',
  'Offline': 'غير متصل',
  'Server': 'الخادم',
  'invoice': 'فاتورة',
  'return': 'مرتجع',
  'payment': 'دفعة',
  'straight to the server': 'إلى الخادم مباشرة',
  'oops. no network': 'انقطعت الشبكة!',
  'still selling': 'البيع مستمر',
  'saved on the device': 'محفوظة على الجهاز',
  'in order, one by one': 'بالترتيب، واحدة واحدة',
  'sent twice, applied once': 'أُرسل مرتين، ونُفِّذ مرة',

  // An interrupted payment.
  'started': 'بدأت',
  'pending': 'انتظار',
  'paid': 'دُفعت',
  'EGP': 'ج.م',
  'it stopped here, so it resumes here': 'توقفت هنا، فتُستأنف من هنا',

  // The router and the license.
  'router': 'المُوجِّه',
  'home': 'الرئيسية',
  'License': 'الرخصة',
  'APPROVED': 'معتمدة',
  'no way around it': 'لا طريق للالتفاف',
  'now she\'s in': 'الآن تدخل',

  // One token refresh.
  'App': 'تطبيق',
  'orders': 'الطلبات',
  'cart': 'السلة',
  'profile': 'الحساب',
  'refresh': 'تحديث',
  'they wait': 'تنتظر',
  'one refresh,': 'تحديث واحد،',
  'three replays': 'وثلاث إعادات',

  // A lost reply.
  'pay 500': 'ادفع 500',
  'key 7f3a': 'مفتاح 7f3a',
  '0 charges': 'لا خصم',
  '1 charge': 'خصم واحد',
  'the reply got lost': 'ضاع الرد',
  'I know this key': 'أعرف هذا المفتاح',
  'asked twice,': 'طُلب مرتين،',
  'charged once': 'وخُصم مرة',

  // Two edits.
  'Invoice': 'الفاتورة',
  'price': 'السعر',
  'quantity': 'الكمية',
  'Mona': 'منى',
  'Omar': 'عمر',
  'price 480': 'السعر 480',
  'quantity 3': 'الكمية 3',
  'from v1': 'من v1',
  'from v2': 'من v2',
  'v1 is old, look at v2 first': 'v1 قديمة، انظر إلى v2 أولًا',
  'nobody\'s work got lost': 'لم يضِع عمل أحد',

  // Two searches.
  'rose': 'وردة',
  'tulip': 'توليب',
  'too late,': 'تأخرت',
  'number one': 'يا رقم واحد',

  // An outage.
  'Prices': 'الأسعار',
  'just now': 'الآن',
  '2 min ago': 'قبل دقيقتين',
  'service down': 'الخدمة متوقفة',
  'back': 'عادت',
  '1 s': '1 ث',
  '2 s': '2 ث',
  '4 s': '4 ث',
  'each wait is longer': 'كل انتظار أطول',
  'the screen never went blank': 'لم تَخلُ الشاشة أبدًا',

  // A bad release.
  'errors': 'الأخطاء',
  'release': 'الإصدار',
  'still broken for everyone': 'ما زال معطلًا للجميع',
  'new checkout': 'الدفع الجديد',
  'now there\'s time to look': 'الآن هناك وقت للبحث',

  // A new column.
  'Sara': 'سارة',
  'app': 'تطبيق',
  'add': 'أضف',
  'write both': 'اكتب في الاثنين',
  'copy': 'انسخ',
  'read new': 'اقرأ الجديد',
  'drop': 'احذف',
  'the app': 'التطبيق',
  'never': 'لم',
  'stopped': 'يتوقف',

  // A long list.
  'a million': 'مليون',
  'in the table': 'في الجدول',
  'four on': 'أربعة على',
  'the screen': 'الشاشة',

  // One frame.
  'one frame': 'إطار واحد',
  'in the background': 'في الخلفية',
  'parse JSON': 'تحليل JSON',
  '"it must be this"': '«لا بد أنه هذا»',
  'it was this': 'كان هذا',
  'fits now': 'يكفيه الآن',

  // A bug that hides.
  'who has it': 'عند من تظهر؟',
  'what changed': 'ما الذي تغيّر؟',
  'what the log says': 'ماذا يقول السجل؟',
  'my clock': 'ساعتي',
  'test: past midnight': 'اختبار: بعد منتصف الليل',
  'before the fix': 'قبل الإصلاح',
  'after the fix': 'بعد الإصلاح',
  'it fails every time. good!': 'يفشل كل مرة. ممتاز!',
  'now it can\'t come back': 'لن يعود بعد الآن',

  // A leaked key.
  'a bot': 'بوت',
  'deleted, but copied': 'حُذف، لكنه نُسخ',
  'so change the lock': 'إذن نغيّر القفل',
  'the copy is useless': 'النسخة بلا فائدة',

  // A deadline.
  'launch': 'الإطلاق',
  'next': 'لاحقًا',
  'pay': 'الدفع',
  'track': 'التتبع',
  'gifts': 'الهدايا',
  'themes': 'الألوان',
  'everything, half done': 'كل شيء، وكله ناقص',
  'less, and finished': 'أقل، لكنه مكتمل',

  // Open source, before and after.
  'before': 'قبل',
  'after': 'بعد',
  'write': 'كتابة',
  'is it empty?': 'هل هو فارغ؟',
  'just locked': 'مقفول فقط',
  'all gone': 'ضاع الكل',
  'all safe': 'الكل سليم',
  'the cells missed it': 'الخلايا لم تعرف',
  'cells included': 'والخلايا معه',
  'where did it go?': 'أين ذهبت؟',
  'stays centered': 'تبقى في المنتصف',

  // The letter.
  'hi Menna,': 'أهلًا منة،',
  'I have an idea': 'عندي فكرة',
};
