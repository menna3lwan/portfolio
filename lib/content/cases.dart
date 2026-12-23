// The question wall, in English and Arabic. The English text is the one in the
// README of github.com/menna3lwan, so change both together.
import 'models.dart';
import 'portfolio_content.dart';

/// Pinned to a commit, because some links point at lines.
const _flowerApp =
    '${Links.flowerApp}/blob/954e87ccc474391df95cd061baf9697e27486ace';

const cases = <Case>[
  Case(
    question: Tx('the network\ndrops?', 'تنقطع\nالشبكة؟'),
    doodle: 'plug',
    name: Tx('Offline first'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Show an error. It’s honest, and the shop stops selling.',
              'رسالة خطأ. تصرّف صادق، لكن المتجر يتوقف عن البيع.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'The invoice is saved on the device and joins a queue. When the connection returns, the queue replays with retries, and every operation carries a UUID so it is never applied twice. This is the Offline Mode I built at XPER.',
              'تُحفظ الفاتورة على الجهاز وتنضم إلى طابور. وحين يعود الاتصال يُعاد إرسال الطابور مع تكرار المحاولة، ومع كل عملية UUID فلا تُنفَّذ مرتين. هذا هو وضع العمل دون اتصال الذي بنيته في XPER.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Two phones that are offline can sell the same last item, so the business has to say who wins before the code can.',
              'قد يبيع هاتفان غير متصلين القطعة الأخيرة نفسها، فعلى أصحاب العمل أن يقرروا لمن تكون قبل أن يقرر الكود.',
            ),
          ),
        ],
        [
          Scene(
            'plug-1',
            Tx(
              'Plugged in: invoices, returns and payments go straight to the server.',
              'الاتصال قائم: الفواتير والمرتجعات والدفعات تصل إلى الخادم مباشرة.',
            ),
            next: Tx('pull the plug', 'افصل القابس'),
          ),
          Scene(
            'plug-2',
            Tx(
              'The app says it is offline, and the invoice that was on its way comes back to wait.',
              'يعلن التطبيق أنه غير متصل، وتعود الفاتورة التي كانت في الطريق لتنتظر.',
            ),
            next: Tx('sell something anyway', 'بِع شيئًا رغم ذلك'),
          ),
          Scene(
            'plug-3',
            Tx(
              'A return and a payment join the invoice in a queue saved on the device.',
              'ينضم مرتجع ودفعة إلى الفاتورة في طابور محفوظ على الجهاز.',
            ),
            next: Tx('plug it back in', 'أعد توصيله'),
          ),
          Scene(
            'plug-4',
            Tx(
              'The queue replays in order. A return that is sent twice is applied once.',
              'يُعاد إرسال الطابور بالترتيب. والمرتجع الذي أُرسل مرتين يُنفَّذ مرة واحدة.',
            ),
            next: Tx('once more', 'مرة أخرى'),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('the reply\nnever arrives?', 'لا يصل\nالرد؟'),
    doodle: 'plane',
    name: Tx('Idempotency'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Send it again. If only the reply got lost, the customer pays twice.',
              'نرسل الطلب مرة أخرى. وإن كان الرد وحده هو الذي ضاع، دفع العميل مرتين.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'One key per payment, sent with every attempt. A server that has already seen the key returns the first result instead of charging again. [This test in Flower App]($_flowerApp/test/features/cart/presentation/view_model/checkout_view_model_test.dart#L357) checks that a retried order keeps its key.',
              'مفتاح واحد لكل عملية دفع، يُرسل مع كل محاولة. والخادم الذي رأى المفتاح من قبل يعيد النتيجة الأولى بدل أن يخصم مرة ثانية. [هذا الاختبار في Flower App]($_flowerApp/test/features/cart/presentation/view_model/checkout_view_model_test.dart#L357) يتأكد أن الطلب المُعاد يحتفظ بمفتاحه.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'The server has to remember its keys, and someone has to decide for how long.',
              'على الخادم أن يتذكر مفاتيحه، وعلى أحدهم أن يقرر إلى متى.',
            ),
          ),
        ],
        [
          Scene(
            'reply',
            Tx(
              'A payment reaches the server but the reply is lost. The app asks again with the same key and is charged once.',
              'تصل عملية الدفع إلى الخادم لكن الرد يضيع. يسأل التطبيق مرة أخرى بالمفتاح نفسه فيُخصم المبلغ مرة واحدة.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('two people edit\none record?', 'يعدّل اثنان\nالسجل نفسه؟'),
    doodle: 'pencils',
    name: Tx('Optimistic locking'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Let the last save win. The first person’s work disappears and nobody is told.',
              'نترك آخر حفظ يفوز. فيختفي عمل الشخص الأول ولا يعلم أحد.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Every save says which version it started from. If that version is old, the server refuses and shows what changed in the meantime.',
              'كل حفظ يذكر النسخة التي بدأ منها. فإن كانت قديمة رفض الخادم وعرض ما تغيّر في هذه الأثناء.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Now and then a person has to merge two edits. A lock would avoid that, until its owner goes to lunch.',
              'من حين إلى آخر سيدمج شخص تعديلين بنفسه. القفل يمنع ذلك، إلى أن يخرج صاحبه إلى الغداء.',
            ),
          ),
        ],
        [
          Scene(
            'edit',
            Tx(
              'Mona saves an invoice first. Omar is refused because his copy is old, so he looks at the new version and saves again. Both changes stay.',
              'تحفظ منى الفاتورة أولًا. ويُرفض حفظ عمر لأن نسخته قديمة، فينظر في النسخة الجديدة ويحفظ مرة أخرى. ويبقى التعديلان.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('an old answer\narrives last?', 'يصل رد قديم\nفي النهاية؟'),
    doodle: 'clock',
    name: Tx('Race conditions'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Show whatever arrives. Search for a rose, then for a tulip, and a slow network can leave you looking at roses.',
              'نعرض أي رد يصل. ابحث عن وردة ثم عن توليب، وقد تتركك شبكة بطيئة أمام الوردة.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Every request takes a number, and only the newest one may touch the screen. Flower App’s cart works this way, and [its tests]($_flowerApp/test/features/cart/presentation/view_model/cart_view_model_test.dart#L515) deliver the old answers late on purpose.',
              'كل طلب يأخذ رقمًا، والأحدث وحده يغيّر الشاشة. هكذا تعمل سلة Flower App، و[اختباراتها]($_flowerApp/test/features/cart/presentation/view_model/cart_view_model_test.dart#L515) تؤخّر الردود القديمة عمدًا.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'The old request still spends battery and data, so cancel it as well wherever you can.',
              'الطلب القديم ما زال يستهلك البطارية والبيانات، فألغِه أيضًا حيثما أمكن.',
            ),
          ),
        ],
        [
          Scene(
            'late',
            Tx(
              'The answer about tulips arrives first and is shown. The older answer about roses arrives late and is turned away.',
              'يصل رد التوليب أولًا ويُعرض. ثم يصل رد الوردة الأقدم متأخرًا فيُرفض.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('a service\ngoes down?', 'تتوقف\nخدمة؟'),
    doodle: 'server',
    name: Tx('Graceful degradation'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Retry right away. When every phone does that at once, the service can’t get back up.',
              'نعيد المحاولة فورًا. وحين تفعل كل الهواتف ذلك معًا، لا تستطيع الخدمة أن تنهض.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Retry with patience. Each wait is longer than the last and slightly random, and after a few failures the app stops asking for a while. The screen keeps the data it has and says how old it is, like [the driver’s location in Flower App]($_flowerApp/lib/features/order/presentation/order_tracking/view/widgets/staleness_badge.dart#L54-L64).',
              'نعيد المحاولة بصبر. كل انتظار أطول من سابقه وفيه شيء من العشوائية، وبعد بضعة إخفاقات يكفّ التطبيق عن السؤال لفترة. وتُبقي الشاشة ما لديها من بيانات وتذكر عمرها، مثل [موقع السائق في Flower App]($_flowerApp/lib/features/order/presentation/order_tracking/view/widgets/staleness_badge.dart#L54-L64).',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Someone will act on an old number, so paying, and anything else that can’t be undone, waits for a fresh one.',
              'سيتصرف أحدهم بناءً على رقم قديم، لذلك ينتظر الدفع، وكل ما لا رجعة فيه، رقمًا حديثًا.',
            ),
          ),
        ],
        [
          Scene(
            'outage',
            Tx(
              'The app tries again after one, two and four seconds. Its screen keeps the last prices and says how old they are until a try succeeds.',
              'يعيد التطبيق المحاولة بعد ثانية ثم ثانيتين ثم أربع. وتُبقي الشاشة آخر الأسعار وتذكر عمرها حتى تنجح محاولة.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    // The last working day of the week is Thursday in Egypt.
    question: Tx('a release breaks\non a Friday?', 'يفشل إصدار\nيوم الخميس؟'),
    doodle: 'friday',
    name: Tx('Incident response'),
    situation: Tx(
      'Errors jump right after a release, and it’s Friday afternoon. What comes first?',
      'تقفز الأخطاء بعد إصدار جديد مباشرة، والوقت عصر الخميس. ما أول خطوة؟',
    ),
    answers: [
      Answer(
        button: Tx('find the bug', 'ابحث عن الخطأ'),
        [
          (
            null,
            Tx(
              'It’s the natural move, and everyone using the app waits while you look. Try the other one.',
              'هذا أول ما يخطر على البال، لكن كل من يستخدم التطبيق ينتظر وأنت تبحث. جرّب الخيار الآخر.',
            ),
          ),
        ],
        [
          Scene(
            'friday-bug',
            Tx(
              'Errors stay high the whole time somebody looks for the bug.',
              'تظل الأخطاء مرتفعة طوال وقت البحث عن السبب.',
            ),
          ),
        ],
      ),
      Answer(
        button: Tx('switch it off', 'أوقف الميزة'),
        [
          (
            Aspect.pick,
            Tx(
              'This one. An installed app can’t be rolled back, but a feature can be switched off. Stop the damage, then look for the cause with a clear head. The fix ships with the test that would have caught it.',
              'هذا الخيار. لا يمكن سحب تطبيق من هواتف الناس، لكن يمكن إيقاف ميزة فيه. نوقف الضرر، ثم نبحث عن السبب بذهن صافٍ. ويصدر الإصلاح ومعه الاختبار الذي كان سيكشف الخطأ.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'The switch has to be there before Friday. Risky features ship behind one and open to a few people first, and someone has to clean up the old switches.',
              'يجب أن يكون مفتاح الإيقاف موجودًا قبل الخميس. فالميزات الخطرة تصدر خلف مفتاح وتُفتح لعدد قليل أولًا، وعلى أحدهم أن يزيل المفاتيح القديمة.',
            ),
          ),
        ],
        [
          Scene(
            'friday-switch',
            Tx(
              'The new feature is switched off, errors fall at once, and the search for the cause starts calmly.',
              'تُوقف الميزة الجديدة فتهبط الأخطاء فورًا، ويبدأ البحث عن السبب بهدوء.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('the database\nhas to change?', 'تتغيّر\nقاعدة البيانات؟'),
    doodle: 'columns',
    name: Tx('Expand and contract'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Rename the column in one step. During a release the old and the new code run side by side, so one of them breaks.',
              'نغيّر اسم العمود في خطوة واحدة. لكن الكود القديم والجديد يعملان معًا أثناء الإصدار، فيتعطل أحدهما.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Five small steps: add the new column, write to both, copy the old rows, read from the new one, drop the old one. Every step but the last can be undone.',
              'خمس خطوات صغيرة: نضيف العمود الجديد، ثم نكتب في الاثنين، ثم ننسخ الصفوف القديمة، ثم نقرأ من الجديد، ثم نحذف القديم. وكل خطوة عدا الأخيرة يمكن التراجع عنها.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Days instead of a minute, and for a while the same fact lives in two places.',
              'أيام بدل دقيقة، ولفترة تعيش المعلومة نفسها في مكانين.',
            ),
          ),
        ],
        [
          Scene(
            'column',
            Tx(
              'A column called name becomes full_name in five steps, and the app never stops reading.',
              'عمود اسمه name يصبح full_name في خمس خطوات، ولا يتوقف التطبيق عن القراءة أبدًا.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx(
      'the list hits\na million rows?',
      'تصل القائمة\nإلى مليون صف؟',
    ),
    doodle: 'rows',
    name: Tx('Keyset pagination'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Page numbers. To reach page 5,000 the database walks past every row before it, and rows repeat when new ones arrive.',
              'أرقام الصفحات. لكي تصل قاعدة البيانات إلى الصفحة 5,000 تمر على كل صف قبلها، وتتكرر الصفوف كلما أُضيف جديد.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'The server sends the rows after the last one it gave, sorted by something the database has an index for, and the screen builds only the rows in view.',
              'يرسل الخادم الصفوف التي تلي آخر صف أعطاه، مرتبة بعمود له فهرس في قاعدة البيانات، ولا تبني الشاشة إلا الصفوف الظاهرة.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Nobody can jump straight to page 5,000. People who ask for that usually want a search box.',
              'لا يستطيع أحد القفز مباشرة إلى الصفحة 5,000. ومن يطلب ذلك يحتاج غالبًا إلى خانة بحث.',
            ),
          ),
        ],
        [
          Scene(
            'rows',
            Tx(
              'A list of a million rows is scrolled. Only the four rows on the screen are built, and the app asks for the rows after the last one it has.',
              'تمرير قائمة من مليون صف. لا تُبنى إلا الصفوف الأربعة الظاهرة على الشاشة، ويطلب التطبيق ما يلي آخر صف لديه.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('the app\ngets slow?', 'يصبح التطبيق\nبطيئًا؟'),
    doodle: 'snail',
    name: Tx('Profiling'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Fix the part everybody suspects. It’s rarely the one.',
              'نصلح الجزء الذي يشك فيه الجميع. ونادرًا ما يكون هو السبب.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Measure first, in a profile build, on a cheap phone, with real data. At 60 frames a second a frame has 16 milliseconds. Find what spends them, fix that one thing and measure again.',
              'القياس أولًا، في نسخة profile، على هاتف رخيص، وببيانات حقيقية. عند 60 إطارًا في الثانية لا يملك الإطار إلا 16 ملّي ثانية. نعرف ما الذي يستهلكها، ونصلحه وحده، ثم نقيس من جديد.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Half a day passes before anything looks faster. And the new number needs a test, or it creeps back.',
              'يمر نصف يوم قبل أن يبدو أي شيء أسرع. والرقم الجديد يحتاج إلى اختبار يحرسه، وإلا عاد البطء تدريجيًا.',
            ),
          ),
        ],
        [
          Scene(
            'slow',
            Tx(
              'Everybody suspects the build step, but parsing JSON takes most of the frame. Once it moves to the background, the frame fits in 16 milliseconds.',
              'يشك الجميع في خطوة build، لكن تحليل JSON يستهلك معظم الإطار. وحين ينتقل إلى الخلفية يكتمل الإطار في 16 ملّي ثانية.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('nobody can\nrepeat the bug?', 'لا يستطيع أحد\nتكرار الخطأ؟'),
    doodle: 'bug',
    name: Tx('Root cause analysis'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Add a null check where it crashed and close the ticket. The wrong value still comes from somewhere.',
              'نضيف null check حيث توقف التطبيق ونغلق البلاغ. لكن القيمة الخاطئة ما زالت تأتي من مكان ما.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Collect first: who has it, which version, what changed, what the log says just before. Then a test that fails every time, on a clock it controls ([like these]($_flowerApp/test/features/order/presentation/order_tracking/view/widgets/staleness_badge_test.dart)), and only then the fix.',
              'نجمع الأدلة أولًا: من تظهر عنده المشكلة، وفي أي إصدار، وما الذي تغيّر، وماذا يقول السجل قبلها مباشرة. ثم اختبار يفشل في كل مرة، على ساعة يتحكم فيها ([مثل هذه]($_flowerApp/test/features/order/presentation/order_tracking/view/widgets/staleness_badge_test.dart))، وبعده فقط يأتي الإصلاح.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'It’s slower than a guess, and the logs have to be there before the bug is.',
              'أبطأ من التخمين، ويجب أن تكون السجلات موجودة قبل أن يظهر الخطأ.',
            ),
          ),
        ],
        [
          Scene(
            'hunt',
            Tx(
              'Three clues lead to a test with its own clock. It fails every time before the fix and passes after it.',
              'ثلاثة أدلة تقود إلى اختبار له ساعته الخاصة. يفشل كل مرة قبل الإصلاح وينجح بعده.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('a secret\nleaks?', 'يتسرّب\nمفتاح سري؟'),
    doodle: 'key',
    name: Tx('Key rotation'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Delete the commit. Bots read public commits within minutes, so someone may already have a copy.',
              'نحذف الـ commit. لكن البوتات تقرأ كل commit عام خلال دقائق، وقد تكون لدى أحدهم نسخة بالفعل.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Replace the key first. Then read the logs to see if the old one was used, and clean the history last. A key inside an app was never a secret, so the new one stays on the server.',
              'تبديل المفتاح أولًا. ثم نقرأ السجلات لنعرف هل استُخدم القديم، وتنظيف التاريخ يأتي أخيرًا. والمفتاح الموجود داخل تطبيق لم يكن سرًا أصلًا، فالجديد يبقى على الخادم.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Whatever still uses the old key stops at once, so practice the swap before you need it.',
              'كل ما يزال يستخدم المفتاح القديم سيتوقف فورًا، فتدرّب على التبديل قبل أن تحتاج إليه.',
            ),
          ),
        ],
        [
          Scene(
            'secret',
            Tx(
              'A bot copies a key from a commit. Deleting the commit changes nothing. Changing the lock makes the copy useless.',
              'ينسخ بوت مفتاحًا من commit. حذف الـ commit لا يغيّر شيئًا، أما تغيير القفل فيجعل النسخة بلا فائدة.',
            ),
          ),
        ],
      ),
    ],
  ),
  Case(
    question: Tx('the deadline\nwon’t move?', 'لا يتأجل\nموعد التسليم؟'),
    doodle: 'flag',
    name: Tx('Cutting scope'),
    answers: [
      Answer(
        [
          (
            Aspect.tempting,
            Tx(
              'Squeeze everything in and skip the tests. That work comes back the week after launch, and it costs more.',
              'نحشر كل شيء ونتخطى الاختبارات. فيعود ذلك العمل بعد الإطلاق بأسبوع، وبتكلفة أعلى.',
            ),
          ),
          (
            Aspect.pick,
            Tx(
              'Slices that are each useful alone, the most valuable one finished first, and a written agreement on what waits.',
              'أجزاء كل منها مفيد وحده، والأعلى قيمة يكتمل أولًا، واتفاق مكتوب على ما سينتظر.',
            ),
          ),
          (
            Aspect.price,
            Tx(
              'Someone hears no before the launch instead of after it.',
              'يسمع أحدهم كلمة «لا» قبل الإطلاق بدل أن يسمعها بعده.',
            ),
          ),
        ],
        [
          Scene(
            'scope',
            Tx(
              'Five pieces of work do not fit before the launch. Three are finished in time and two wait for the next release.',
              'خمسة أجزاء من العمل لا تتسع قبل الإطلاق. ثلاثة تكتمل في موعدها واثنان ينتظران الإصدار التالي.',
            ),
          ),
        ],
      ),
    ],
  ),
];
