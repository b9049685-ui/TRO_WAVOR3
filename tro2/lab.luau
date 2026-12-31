--[[
LUNE ROBLOX LAB / v10.0.0 / single-file offline Luau emulator and static logic recovery lab
ملف واحد: البيئة + الفحص + التسجيل + الاختبارات + دليل الاستخدام.

التشغيل (الملف يبقى TXT):
  lune run - --help < lune-roblox-lab.txt
  lune run - --selftest < lune-roblox-lab.txt
  lune run - --inventory < lune-roblox-lab.txt
  lune run - --scan target.lua --decode --json scan.json < lune-roblox-lab.txt
  lune run - --scan-dir ./samples --decode --no-capture-source --json evidence.json < lune-roblox-lab.txt
  lune run - --scan target.lua --deobfuscate --emit recovered.luau --json recovery.json < lune-roblox-lab.txt
  lune run - --deobfuscate target.lua --emit recovered.luau < lune-roblox-lab.txt
  lune run - --run target.lua --trace --json report.json < lune-roblox-lab.txt
  lune run - --run target.lua --timeout 5 --duration 0.25 < lune-roblox-lab.txt
  lune run - --reflection Part < lune-roblox-lab.txt
PowerShell:
  Get-Content -Raw .\lune-roblox-lab.txt | lune run - --selftest
  Get-Content -Raw .\lune-roblox-lab.txt | lune run - --run .\target.lua --trace
إذا غيّرت اسم الملف أو شغّلته من مجلد آخر: أضف --self /path/to/lune-roblox-lab.txt
إذا لم يكن lune في PATH: أضف --lune /path/to/lune

الأوامر والخيارات:
  --help                         هذا الدليل
  --version                      إصدار المشروع وإصدار Lune
  --selftest                     اختبارات مدمجة لا تحتاج ملفات خارجية
  --inventory                    قائمة دقيقة لما هو أصلي/محاكاة/محدود/غير مدعوم
  --reference                    مقارنة البيئات الـ19 في الأرشيف والميزات المستفادة منها
  --reflection [Class]           أسماء الأصناف أو خصائص صنف من قاعدة Lune
  --scan FILE                    فحص ثابت + فحص بناء الجملة؛ لا ينفّذ السكربت
  --scan-dir DIR                 فحص ملفات .lua/.luau/.txt في مجلد واحد (غير تكراري) بلا تنفيذ
  --exclude NAME                 استبعاد اسم ملف من --scan-dir؛ يمكن تكرار الخيار
  --run FILE                     تنفيذ محلي في عملية منفصلة مع حد زمني افتراضي
  --direct                       تنفيذ داخل العملية الحالية؛ بلا Watchdog خارجي
  --timeout SECONDS              حد العملية (افتراضي 5، الحد الأعلى 60)
  --duration SECONDS             انتظار المهام بعد رجوع السكربت (افتراضي 0.25)
  --json FILE                    حفظ تقرير JSON كامل؛ لا يكتب إلا للمسار الذي تحدده
  --journal DIR                  سجل JSONL دائم في مجلد جديد؛ يكتب كل حدث فورًا افتراضيًا
  --journal-batch N              عدد الأحداث في كل ملف JSONL (افتراضي 1؛ 1 يعني كتابة فورية)
  --trace                        طباعة سجل الأحداث التفصيلي
  --silent                       إخفاء مخرجات الهدف من الطرفية؛ يبقى التسجيل كاملًا
  --audit                        تدقيق الوصول للكائنات والاستدعاءات (مفعّل افتراضيًا)
  --audit-dedup                  تسجيل كل الاستدعاءات، مع مرجع لقيم النص الكبيرة المتكررة وحدث value.string واحد للقيمة (افتراضي)
  --audit-full                   تكرار قيم النص الكبيرة في كل حدث؛ أبطأ لكنه يطابق التسجيل القديم
  --native                       تعطيل بروكسي التدقيق والعودة إلى كائنات Lune الأصلية
  --namecall                     تفعيل توافق اسم الاستدعاء لجميع استدعاءات colon الممكنة؛ يعيد اسم method داخل __namecall لـnewproxy
  --no-namecall                  تعطيل توافق اسم الاستدعاء؛ افتراضيًا تلقائي عند وجود newproxy/getnamecallmethod/__namecall
  --anti-tamper                  وضع توافق اختياري لفحوص معروفة؛ هوية محاكاة عامة قابلة للتخصيص عبر --profile، ولا يضمن تجاوز كل حماية
  --profile FILE                 ملف JSON لهوية Roblox محلية (IDs/اسم اللاعب/الإصدار/منصة/هوية المنفّذ) بلا شبكة؛ مثال: {"placeId":123,"userId":42,"username":"Tester","viewportWidth":800,"viewportHeight":600,"fps":60,"executorName":"Lab","platform":"Windows"}
  --api [Class]                  فهرس Roblox من الأرشيف مع حالة الدعم؛ لا يعني تنفيذ كل دالة
  --rebuild FILE                 إخراج أثر مُعاد بناؤه ومعلّق، مع المصادر الملتقطة؛ يقرأ السجل الكامل عند وجود --journal مع حد ذاكرة؛ ليس فكّ تشفير أصلي
  --capture-source               تضمين المصدر الكامل في التقرير (مفعّل افتراضيًا)
  --no-capture-source            تعطيل حفظ نص المصدر
  --instrument                   تسجيل دخول وخروج ونتائج الدوال المحلية (افتراضيًا؛ المصدر الأصلي محفوظ)
  --no-instrument                تعطيل حقن تسجيل الدوال
  --decode                       فكّ ثابت لـ base64/base32/hex/ASCII85/percent/escapes/string.char والضغط المعروف؛ بلا تنفيذ
  --deobfuscate [FILE]           استخراج منطق ثابت وLuau مقروء؛ مع --scan/--scan-dir أو كأمر مستقل؛ يفعّل --decode بلا تنفيذ
  --repair-headers               إصلاح اختياري للرؤوس المعروفة التالفة، مع حفظ الأصل وتقرير كل تعديل
  --no-repair-headers            فحص/تشغيل المصدر الأصلي حرفيًا بلا إصلاح الرؤوس (الافتراضي)
  --emit PATH                    حفظ المصدر المستعاد (ملف .lua/.luau أو مجلد)؛ يفعّل --deobfuscate؛ لا يكتب مصدرًا لم يتغير أو لم ينجح فحصه
  --logic-max-tokens N           حد التوكنات للرفع/الطي/التنسيق (افتراضي 200000)؛ استخراج القواميس يبقى متاحًا فوقه عند سلامة المصدر
  --decode-depth N               عمق فكّ متكرر (افتراضي 16؛ المدى 1–16)
  --decode-bytes N               حد حجم literal للفك؛ 0 بلا حد افتراضيًا
  --decode-nodes N               حد عقد التحويل لكل ملف (افتراضي 64؛ 1–4096)
  --decode-total-bytes N          حد مجموع نواتج التحويل لكل ملف (افتراضي 16MiB؛ 1–64MiB)
  --decode-output-bytes N         حد ناتج تحويل واحد (افتراضي 4MiB؛ 1–64MiB)
  --xor-key HEX                  مفتاح XOR متكرر معلوم (1–256 بايت) مع --decode؛ لا يثبت أن النص مفكوك
  --place FILE                   تحميل .rbxl/.rbxlx محلي بدل DataModel فارغ
  --modules DIR                  تحميل .lua/.luau/.txt إلى ReplicatedStorage.Modules
  --http-fixtures FILE           ملف JSON للردود المحلية؛ لا توجد طلبات شبكة فعلية
  --server                       محاكاة RunService.IsServer بدل العميل
  --max-events N                 حد ذاكرة الأحداث؛ 0 بلا حد (افتراضي). السجل الدائم يسجّل كل الأحداث حتى مع حد الذاكرة. بلا journal/trace، الاستدعاءات العادية بعد الحد تُعدّ وتُرسل ملخّصات تقدم كل 256 حدثًا، مع إبقاء المخرجات والتحميل الديناميكي والأخطاء و256 ملاحظة خاصة كحد أقصى (HTTP/Remote/الحماية).
  --max-calls N                  حد استدعاءات التدقيق؛ يوقف التنفيذ عند حد صريح؛ 0 بلا حد (افتراضي)
  --max-source N                 حد المصدر بالبايت؛ 0 بلا حد (افتراضي)
  --max-dynamic N                حد التحميل الديناميكي؛ 0 بلا حد (افتراضي)
  --max-depth N                  حد تداخل require؛ 0 بلا حد (افتراضي)
  --max-instances N              حد الكائنات المتتبعة؛ 0 بلا حد (افتراضي)
  --max-connections N            حد اتصالات الإشارات؛ 0 بلا حد (افتراضي)
  --max-waiters N                حد منتظري الإشارات؛ 0 بلا حد (افتراضي)
  --max-value N                  حد النص داخل كل قيمة مسجّلة؛ 0 بلا حد (افتراضي)
  --max-value-depth N            حد عمق القيم المسجّلة؛ 0 بلا حد (افتراضي)
  --max-scan N                   حد كل قائمة في الفحص الثابت؛ 0 بلا حد (افتراضي)
  --self FILE                    مسار هذا الملف عند استخدام عملية المراقبة
  --lune FILE                    مسار تنفيذي Lune عند استخدام عملية المراقبة

مثال ملف fixtures (لا يرسل أي طلب إلى الإنترنت):
  {"GET https://example.invalid/demo": {"status": 200, "body": "return 42", "headers": {}}}

حدود صريحة:
- لا يتصل بـ Roblox أو Delta ولا يحقن في عملية لعبة. identifyexecutor يعرض اسم المشروع افتراضيًا؛ مع --anti-tamper يستخدم هوية محاكاة عامة (Executor/1.0) ما لم تحدد --profile. هذه ليست هوية منفّذ حقيقي.
- لا يمكن ضمان تشغيل كل سكربت، أو كل دالة Roblox/Delta، أو عدم كشف البيئة، أو خلوّها من ثغرات.
- لا يوجد API محرك/GC/ذاكرة/خيوط/هوكس حقيقي من Delta؛ الدوال غير المتاحة تُسجّل وتفشل بوضوح.
- التدقيق الافتراضي يسجّل الكائنات والخصائص والاستدعاءات والنتائج والمخرجات والتحميل الديناميكي والريموتات بكل الوسائط والنتائج، مع دخول وخروج ونتائج الدوال المحلية الآمنة للحقن. لا يستطيع اعتراض استدعاءات داخلية أصلية في Lune أو محرك Roblox غير الموجود. حدود التسجيل والقيم والفحص أصبحت 0 (بلا حد) افتراضيًا؛ أي حد صريح يُبلّغ عنه. --native يوقف بروكسي التدقيق وقد يعطّل بدائل الخصائص التي يفتقدها Lune. --max-calls يوقف التنفيذ عند الحد الصريح؛ بدون حد يسجّل كل الاستدعاءات المكشوفة.
- Destroying وChildAdded/Removed وDescendantAdded/Removing وAncestryChanged تُطلق محليًا عند التغيير عبر البروكسي؛ بعض الأحداث الأصلية الأخرى لا تُطلق تلقائيًا. --anti-tamper يغيّر فحوصًا معروفة صراحةً عند الطلب؛ لا يمنع كشف البيئة أو يضمن تجاوز أي حماية غير معروفة. في هذا الوضع تُحفظ هوية دوال string الأصلية عدا lower (لتبقى hooks المختبرة)، ويُعرض typeof(vector) كـ Vector3 للتوافق فقط؛ لا يُزعم وجود محرك Roblox أو حماية غير قابلة للكشف.
- الشبكة وملفات النظام والعمليات غير مكشوفة للسكربت. الملفات الافتراضية في الذاكرة فقط.
- Watchdog يوقف الحلقات اللانهائية في عملية منفصلة؛ لا يحدّ الذاكرة. استخدم VM/Container للسكربتات غير الموثوقة.
- --scan لا ينفّذ المصدر؛ --decode يفكّ base64/base32/hex/ASCII85/percent/escapes/string.char والضغط المعروف (Zstd/Gzip/Zlib/LZ4) ويحلّل تداخلًا حتى 16 طبقة افتراضيًا، ولا ينفّذها. يُميّز التقرير بين evidence ثابتة (claim/heuristic/observed) وpipeline للتحويلات وartifacts مع SHA-256 وحدود واضحة. Zstd يتحقق من حدود الإطار والحجم قبل الفك؛ LZ4 القياسي محدود بالذاكرة، وchecksums غير متحققة؛ Brotli بلا توقيع سحري موثوق ويُسجّل كمرجع/غير مدعوم ثابتًا عند غياب حجم آمن. --xor-key يطبّق XOR متكررًا بمفتاح معلوم فقط ولا يثبت أن الناتج نص أصلي. AES-CBC/CTR/GCM يعمل بالمفاتيح وIV/nonce المعروفة فقط؛ GCM يتحقق من tag ويقبل AAD وraw/encoding صريحة. لا يوجد كسر لتشفير مجهول أو ضمان لفكّ VM خاص. مولّد الأرقام في crypt محاكاة غير تشفيرية.
- يتطلب Lune 0.11.2 أو أحدث. 0.10.4 غير مدعوم بسبب اختلافات أحداث/خصائص Lune.
- حدود الريموت محلية: طابور موثوق حتى 1000 رسالة/1MiB تقديريًا، وإسقاط غير الموثوق فوق 1000 بايت تقديريًا أو دون مستقبل؛ لا توجد محاكاة لمعدّل الشبكة أو فقدان الحزم الحقيقي. Path2D يستخدم هندسة Bézier و128 عينة لكل مقطع، ولا يضمن قيم الإصدار المرجعي كلها. UTF-8 NFC/NFD يستخدم بيانات Unicode 15.1، وgraphemes يدعم القواعد الشائعة وليس كل خصائص Unicode.

الإصدار 4 يزيل حدود التسجيل والقيم والفحص الافتراضية، ويضيف سجلًا دائمًا JSONL، وتسجيل دخول وخروج ونتائج الدوال المحلية (بما فيها الأنواع العامة)، ووسائط/نتائج الريموتات كاملة، وإنشاء/استنساخ/تدمير الكائنات، وChild/Descendant/Destroying، ومزامنة Position/CFrame، وUnreliableRemoteEvent، وAES-CBC/CTR/GCM بالمفاتيح المعروفة، وفكّ طبقات ترميز ثابتة حتى 16، وتمثيلًا كاملًا للبيانات العميقة والدورية دون تجاوز عمق JSON. يبقى الفهرس المؤرشف 903 صنفًا و3150 دالة و1067 حدثًا و18 callback؛ الفحص الثابت يحتفظ بكل الاستدعاءات والخطوط افتراضيًا. استخدم --selftest للتحقق من العدد الحالي.
الإصدار 5 يضيف Random PCG32 XSH-RR مع نسخ الحالة، وهوية إشارات وEnum متوافقة مع debug في وضع --anti-tamper، وPath2DControlPoint وPath2D محليين، وUTF-8 NFC/NFD، وطابورًا للريموت الموثوق وانتظار RemoteFunction حتى يعيَّن الـcallback. فُحص estp_lune.txt ثابتًا فقط؛ لا يُنفَّذ كود الشبكة/التنفيذ أو اختراق البيئة الموجود فيه. حساب Path2D محلي تقريبي (128 عينة لكل مقطع)؛ لا يُضمن تطابق كل قيم الإصدار المرجعي. --rebuild يبقي المصدر والحدث أدلة معلّقة، وليس فكّ تشفير أو إعادة تشغيل تلقائية.
الإصدار 6 يضيف فحصًا عامًا للحماية والتشفير: تعليقات/ادعاءات، أسماء مستعارة، مؤشرات VM/dispatcher، جداول ثابتة وقواميس مفهرسة، عمليات bit/string/buffer، ضغط معروف، وpipeline مع حدود/حالة/هاشات لكل تحويل. يضيف --scan-dir للفحص الجماعي غير التكراري، وتحليلًا ثابتًا محدودًا للمصادر الديناميكية عند التنفيذ الصريح، وأدلة runtime مفصّلة للتشفير/فحوص الحماية. لا يختص بأي ملف أو مُشوّه؛ الأدلة لا تثبت اسم البائع أو نجاح الحماية أو فكّها.
الإصدار 7 يضيف استخراجًا ثابتًا للمنطق: رفع dispatcher خطّي ذي انتقال واحد لكل حالة مع الحفاظ على نطاق الحالات والحلقات المتداخلة، وطيّ تعبيرات/سلاسل/bit/string ثابتة، واستخراج قواميس مفهرسة وعمليات عكس نطاقات مع استبدال استدعاءات getters عندما تكون القيم معروفة ولا يوجد تعديل غير محلول. يربط الطبقات المفكوكة بمصدر Luau صالح عند وجود loadstring/load مرتبط، ويُصدر ملف Luau عبر --emit. يميّز التقرير بين recovered/decoded/normalized/partial/no-recovery، الثقة، التحويلات، والاعتماديات runtime غير المنفّذة. لا يضمن فكّ VM أو التشفير المجهول أو أن المصدر المُفكوك هو الأصل الكامل.
الإصدار 8 يضيف توافق اسم الاستدعاء العام لـ newproxy/__namecall عبر إعادة كتابة آمنة للاستدعاءات المؤهلة، ومرجعًا للقيم النصية الكبيرة المتكررة، وتقدّمًا محدودًا عند تجاوز حد الذاكرة مع مسار سريع للدوال الأصلية يحافظ على عدد النتائج. FindService يعالج NUL المضمّن كتوافق محلي صريح ومُسجّل، وMarketplaceService:GetProductInfo يحاكي تأخيرًا محليًا 10ms؛ DataStoreIncrementOptions/DataStoreSetOptions يدعمان metadata محليًا، والأخطاء غير النصية تُحفظ كقيمة منظمة. لا توجد شبكة أو جدولة HTTP حقيقية.
الإصدار 9 يضيف إصلاح الرؤوس المعروفة اختياريًا (--repair-headers)، وتحسينات للفكّ الثابت والتوافق، وحالة وسوم محلية احتياطية لـ CollectionService عند فشل واجهة Lune الأصلية؛ يُسجّل حدث collection.tag.fallback ولا يُغيّر الوسوم الأصلية الناجحة. لا تُنفَّذ طلبات الشبكة فعليًا.
المدعوم: Luau وأنواع Roblox الأصلية، Instance/Services/Signals، RunService/Tween/Workspace، ModuleScript/loadstring، ملفات افتراضية، HTTP fixtures محلي، base64/hex/hash/HMAC/LZ4/Zstd/Gzip/Brotli/Zlib وAES-CBC/CTR/GCM بالمفاتيح المعروفة، Drawing headless، كاميرا/إدخال/لمس، صوت/تحريك وحالة Animator، مسار AABB بسيط، LogService/ContextActionService، فحص ثابت وتقرير JSON. لا توجد شبكة أو عرض أو صوت أو فيزياء محرك حقيقية، ولا فكّ تشفير مجهول.

ملخص تحليل الأرشيف (ثابت فقط؛ لم يُنفَّذ أي مصدر منه):
- الملف: T_W_All_Environments_PlainTXT_25MB.txt؛ 24,651,495 بايت، 111 علامة ملف، و19 اسمًا مسجلًا. الأمر --reference يعرض العلاقة والميزة المستفادة من كل اسم.
- Lune/Revea/6VDumper/T_W (6vms)/UnveilR/25ms تتشارك main.luau؛ Aspect-Native وPengue يتشاركان aspect_native.luau؛ Old-45ms نسخة مطابقة لـ45ms وفق الأرشيف. هذه ليست 19 محركات مستقلة.
- اعتمدت ميزات مثل تتبّع المصادر والاستدعاءات، وتحديد الخدمات/الكائنات/الروابط، وقيود التسجيل، وإشارات الاتصال، والأسماء المستعارة للإدخال والضغط والكونسول؛ أُبقيت الميزات غير الممكنة كحدود صريحة بدل نسخها كوظائف وهمية.
- من Mimic/Mimic2 استُفيد من بنية الإشارات والمصادر؛ من Aspect/FlameCoder من الكاميرا والإدخال والأسماء المستعارة؛ ومن Kolenv/Polyester/45ms/Old-Larry/Larry-v2/Zala من الفحص والتكرار والمؤشرات والسجل المحدود.
- Oxygen (oxygen.env.txt) مادة داعمة قوية وليست اسمًا مسجلًا إضافيًا: استُفيد منها في بروكسي الكائنات، وسجل الوصول، والهوية المحلية، والوقت، وفهرس API، وإعادة بناء الأثر، وفحوص Anti-Tamper المعروفة. لا يُنسخ سلوكها في إخفاء الأخطاء أو اختلاق نتائج غير معلنة.
- Dex وقواعد API/enum مواد داعمة. أسماء Luraph/Ironbrew مؤشرات فقط؛ لا يوجد فكّ تشفير عشوائي أو ضمان مطابقة لـDelta/Roblox. فهرس API يميّز الأسماء المعروفة عن التنفيذ الفعلي.

مراجع رسمية (للتوثيق فقط؛ لا تُحمّل أثناء التشغيل):
  https://lune-org.github.io/docs/getting-started/2-command-line-usage/
  https://lune-org.github.io/docs/api-reference/luau/
  https://lune-org.github.io/docs/api-reference/roblox/
  https://lune-org.github.io/docs/getting-started/4-security/
  https://luau.org/sandbox
  https://create.roblox.com/docs/reference/engine/globals/RobloxGlobals
  https://create.roblox.com/docs/reference/engine/datatypes/RBXScriptSignal
  https://create.roblox.com/docs/reference/engine/classes/RunService
  https://docs.sunc.su/
]]

local VERSION = "10.0.0"
local fs = require("@lune/fs")
local process = require("@lune/process")
local luau = require("@lune/luau")
local roblox = require("@lune/roblox")
local serde = require("@lune/serde")
local hostTask = require("@lune/task")
local datetime = require("@lune/datetime")

local native = {
    type = type, typeof = typeof, tostring = tostring, tonumber = tonumber,
    getfenv = getfenv, setfenv = setfenv, getmetatable = getmetatable,
    setmetatable = setmetatable, rawget = rawget, rawset = rawset, rawequal = rawequal,
    pcall = pcall, xpcall = xpcall, error = error, assert = assert, select = select,
    pairs = pairs, ipairs = ipairs, next = next, unpack = unpack, print = print,
    warn = warn, debug = debug, newproxy = newproxy, collectgarbage = collectgarbage,
    gcinfo = gcinfo, clock = os.clock, time = os.time, date = os.date,
}
local WIRE = "@@LUNE_LAB@@ "
local v10 = { focused = {}, vmPatterns = {}, traceName = "__LUNE_LAB_VM_TRACE_10F2A__" }
local activeContext = nil
local contextByInstance = setmetatable({}, { __mode = "k" })
local typeTags = setmetatable({}, { __mode = "k" })
local signalStates = setmetatable({}, { __mode = "k" })
local connectionStates = setmetatable({}, { __mode = "k" })
local drawingStates = setmetatable({}, { __mode = "k" })
local randomStates = setmetatable({}, { __mode = "k" })
local knownEnvs = setmetatable({}, { __mode = "k" })
local instanceProxies = setmetatable({}, { __mode = "k" })
local proxyInstances = setmetatable({}, { __mode = "k" })
local auditWrappers = setmetatable({}, { __mode = "k" })
local nativeWrappers = setmetatable({}, { __mode = "k" })
enumMaps = { proxies = setmetatable({}, { __mode = "k" }), values = setmetatable({}, { __mode = "k" }) }
nativeFunctionNames = setmetatable({}, { __mode = "k" })
local objectIds = setmetatable({}, { __mode = "k" })
local nextObjectId = 0
local TRACE_GLOBAL = "__LUNE_LAB_INTERNAL_TRACE_4F2A__"
local TRACE_RETURN = "__LUNE_LAB_INTERNAL_RETURN_4F2A__"
local v8 = { namecallGlobal = "__LUNE_LAB_INTERNAL_NAMECALL_4F2A__", namecallReceiver = "__LUNE_LAB_INTERNAL_RECEIVER_4F2A__", functionDescriptors = setmetatable({}, { __mode = "k" }), auditIdentities = setmetatable({}, { __mode = "k" }), compactKinds = { ["global.call"] = true, ["global.return"] = true, ["api.call"] = true, ["api.return"] = true, ["instance.call"] = true, ["instance.return"] = true, ["instance.read"] = true, ["instance.lookup"] = true, ["instance.lookup.result"] = true }, fastSingle = {}, fastZero = {} }
            for _, name in ipairs({ "string.sub", "string.char", "string.len", "string.lower", "string.upper", "string.reverse", "string.rep", "math.abs", "math.floor", "math.ceil", "math.round", "math.sign", "math.clamp", "math.sqrt", "math.pow", "math.log", "math.exp", "math.sin", "math.cos", "math.tan", "math.asin", "math.acos", "math.atan", "math.atan2", "math.rad", "math.deg", "math.min", "math.max", "math.fmod", "math.random", "math.noise", "bit32.band", "bit32.bor", "bit32.bxor", "bit32.bnot", "bit32.lshift", "bit32.rshift", "bit32.arshift", "bit32.lrotate", "bit32.rrotate", "bit32.extract", "bit32.replace", "bit32.countlz", "bit32.countrz", "bit32.byteswap", "bit.band", "bit.bor", "bit.bxor", "bit.bnot", "bit.lshift", "bit.rshift", "bit.arshift", "bit.rol", "bit.ror", "bit.lrotate", "bit.rrotate", "bit.extract", "bit.replace", "bit.countlz", "bit.countrz", "bit.byteswap", "table.concat", "table.create", "table.pack", "table.clone", "table.freeze", "table.isfrozen", "table.find", "table.move", "buffer.create", "buffer.fromstring", "buffer.tostring", "buffer.len", "buffer.readu8", "buffer.readi8", "buffer.readu16", "buffer.readi16", "buffer.readu32", "buffer.readi32", "buffer.readf32", "buffer.readf64", "tonumber", "type", "tostring" }) do v8.fastSingle[name] = true end
            for _, name in ipairs({ "buffer.writeu8", "buffer.writei8", "buffer.writeu16", "buffer.writei16", "buffer.writeu32", "buffer.writei32", "buffer.writef32", "buffer.writef64", "buffer.copy", "buffer.fill", "table.insert", "table.sort", "table.clear" }) do v8.fastZero[name] = true end
local implementationsInstalled = false
local emulatedMethods, emulatedProperties = {}, {}
local emulatedMethodFunctions, emulatedPropertyGetters, emulatedPropertySetters, propertyClassChains = {}, {}, {}, {}
local exposeValue, base64Encode, contextOf, propertyImplementation, methodImplementation, labelInstance, sha256
local ANTI_TAMPER, antiMessage

local function utf8Safe(text)
    if native.type(text) ~= "string" then return native.tostring(text) end
    local ok, length = native.pcall(utf8.len, text)
    if ok and length ~= nil then return text end
    local out = {}
    for i = 1, #text do local b = string.byte(text, i); table.insert(out, b >= 128 and "?" or string.sub(text, i, i)) end
    return table.concat(out)
end

local function clip(text, limit)
    text = utf8Safe(native.tostring(text))
    if limit and limit > 0 and #text > limit then
        local prefix = string.sub(text, 1, limit)
        for _ = 1, 4 do local ok, length = native.pcall(utf8.len, prefix); if ok and length ~= nil then break end; prefix = string.sub(prefix, 1, -2) end
        return prefix .. "... [truncated]"
    end
    return text
end

local function safeString(value, limit)
    local ok, text = native.pcall(native.tostring, value)
    if not ok then return "<unprintable>" end
    return clip(text, limit)
end

v8.errorValue = function(value)
    if native.type(value) ~= "userdata" then return value end
    local message = safeString(value); return string.match(message, "^[^\r\n]+") or message
end

local function cleanTerminal(value)
    value = safeString(value)
    return (string.gsub(value, "[%z\1-\8\11\12\14-\31\127]", "?"))
end

local function objectId(value)
    if not objectIds[value] then nextObjectId += 1; objectIds[value] = nextObjectId end
    return objectIds[value]
end

local function utf8Valid(text)
    if native.type(text) ~= "string" then return false end
    if not string.find(text, "[\128-\255]") then return true end
    local ok, length = native.pcall(utf8.len, text); return ok and length ~= nil
end

v8.stringMetadata = function(ctx, value)
    if not ctx then return { valid = utf8Valid(value), sha256 = sha256(value) } end
    ctx.stringMetadata = ctx.stringMetadata or {}; ctx.stringMetadataOrder = ctx.stringMetadataOrder or {}
    local entry = ctx.stringMetadata[value]
    if not entry then
        entry = { valid = utf8Valid(value), sha256 = sha256(value) }; ctx.stringMetadata[value] = entry; table.insert(ctx.stringMetadataOrder, value)
        if #ctx.stringMetadataOrder > 256 then local old = table.remove(ctx.stringMetadataOrder, 1); ctx.stringMetadata[old] = nil end
    end
    return entry
end

local function stringLimit(ctx, value)
    local limit = ctx and ctx.options and ctx.options.maxValue or 0
    if limit > 0 and #value > limit then
        local prefix = string.sub(value, 1, limit)
        for _ = 1, 4 do local ok, length = native.pcall(utf8.len, prefix); if ok and length ~= nil then break end; prefix = string.sub(prefix, 1, -2) end
        return prefix, true
    end
    return value, false
end

local function packedValues(packed, start)
    local values = {}; start = start or 1
    for i = start, packed.n do local value = packed[i]; if value == nil then value = { type = "nil" } end; values[#values + 1] = value end
    return values
end

local function functionDescriptor(fn)
    local cached = v8.functionDescriptors[fn]; if cached then return cached end
    local info = { type = "function", id = objectId(fn) }
    local ok, source, line, name = native.pcall(native.debug.info, fn, "sln")
    if ok then info.source = source; info.line = line; info.name = name end
    v8.functionDescriptors[fn] = info
    return info
end

local function copyTable(value, deep)
    local out = {}
    for k, v in native.pairs(value) do
        if deep and native.type(v) == "table" then out[k] = copyTable(v, true) else out[k] = v end
    end
    return out
end

local function freezeCopy(value)
    return table.freeze(copyTable(value))
end

local function sortedKeys(value)
    local keys = {}
    for key in native.pairs(value) do if native.type(key) == "string" then table.insert(keys, key) end end
    table.sort(keys)
    return keys
end

sha256 = function(value) return serde.hash("sha256", value) end
local function now() return native.clock() end
local function ms(value) return math.floor((value or 0) * 1000 + 0.5) end

local function typeOf(value)
    local tag = typeTags[value]
    if tag then return tag end
    return native.typeof(value)
end

local function pathJoin(a, b)
    if a == "" or a == "." then return b end
    if string.sub(a, -1) == "/" then return a .. b end
    return a .. "/" .. b
end

local function virtualPath(path)
    if native.type(path) ~= "string" or #path == 0 or #path > 240 then error("invalid virtual path", 2) end
    if string.find(path, "[\0-\31\127]") or string.find(path, "^[/\\]") or string.find(path, "^[A-Za-z]:") then
        error("absolute/control paths are blocked", 2)
    end
    path = string.gsub(path, "\\", "/")
    local parts = {}
    for part in string.gmatch(path, "[^/]+") do
        if part == ".." then error("path traversal is blocked", 2) end
        if part ~= "." and part ~= "" then table.insert(parts, part) end
    end
    if #parts == 0 then return "" end
    return table.concat(parts, "/")
end

local function parentPath(path)
    local i = string.match(path, "^(.*)/[^/]+$")
    return i or ""
end

local function basename(path)
    return string.match(path, "([^/\\]+)$") or path
end

local safeValue
local function scalarValue(value, depth, maxDepth, limit, ctx)
    local t = native.type(value)
    if value == nil or t == "boolean" or t == "number" then
        if t == "number" and (value ~= value or value == math.huge or value == -math.huge) then return { type = "number", value = safeString(value) } end
        return value
    end
    if t == "string" then
        local metadata = #value >= 64 and v8.stringMetadata(ctx, value) or nil
        local valid = metadata and metadata.valid or (not metadata and utf8Valid(value))
        if not valid then
            local truncated = limit > 0 and #value > limit; local bytes = truncated and string.sub(value, 1, limit) or value
            return { type = "binary", encoding = "base64", bytes = #value, sha256 = metadata and metadata.sha256 or sha256(value), base64 = base64Encode(bytes), truncated = truncated }
        end
        if limit > 0 and #value > limit then local prefix = stringLimit({ options = { maxValue = limit } }, value); return { type = "string", bytes = #value, sha256 = metadata and metadata.sha256 or sha256(value), text = prefix, truncated = true } end
        return value
    end
    if t == "function" then return functionDescriptor(value) end
    if t == "thread" then return { type = "thread", id = objectId(value), status = coroutine.status(value) } end
    if proxyInstances[value] then value = proxyInstances[value] end
    if native.typeof(value) == "Instance" then
        local runtime = contextOf(value); local cached = runtime and runtime.instanceInfo and runtime.instanceInfo[value]
        if cached then
            local ok, name = native.pcall(function() return value.Name end); if ok then cached.name = name end
            local fullOK, full = native.pcall(function() return value:GetFullName() end); if fullOK then cached.path = full end
            return { type = "Instance", id = cached.id, class = cached.class, name = cached.name, path = cached.path, nativeId = cached.nativeId }
        end
        local ok, full = native.pcall(function() return value:GetFullName() end); local classOK, class = native.pcall(function() return value.ClassName end); local nameOK, name = native.pcall(function() return value.Name end)
        return { type = "Instance", class = classOK and class or "Instance", name = nameOK and name or nil, path = ok and full or name }
    end
    local kind = typeOf(value); local out = { type = kind, value = safeString(value) }
    if kind == "EnumItem" then local ok, name = native.pcall(function() return value.Name end); local ok2, enum = native.pcall(function() return value.EnumType end); local ok3, number = native.pcall(function() return value.Value end); if ok then out.name = name end; if ok2 then out.enum = safeString(enum) end; if ok3 then out.number = number end end
    if kind == "Vector2" or kind == "Vector3" or kind == "Vector2int16" or kind == "Vector3int16" then out.x = value.X; out.y = value.Y; if kind == "Vector3" or kind == "Vector3int16" then out.z = value.Z end end
    if kind == "Color3" then out.r = value.R; out.g = value.G; out.b = value.B end
    if kind == "UDim" then out.scale = value.Scale; out.offset = value.Offset end
    if kind == "UDim2" then out.x = { scale = value.X.Scale, offset = value.X.Offset }; out.y = { scale = value.Y.Scale, offset = value.Y.Offset } end
    if kind == "CFrame" then local p = value.Position; out.position = { x = p.X, y = p.Y, z = p.Z }; out.components = { value:GetComponents() } end
    if kind == "Ray" then out.origin = safeValue(value.Origin, depth + 1, {}, maxDepth, limit, ctx); out.direction = safeValue(value.Direction, depth + 1, {}, maxDepth, limit, ctx) end
    return out
end

local function cyclicTables(root, maxDepth)
    local state, cycles, stack = {}, {}, { { value = root, depth = 0 } }
    while #stack > 0 do
        local task = table.remove(stack); local value = task.value
        if task.exit then state[value] = 2
        elseif native.type(value) == "table" and (maxDepth == 0 or task.depth <= maxDepth) then
            if state[value] == 1 then cycles[value] = true
            elseif state[value] ~= 2 then
                state[value] = 1; table.insert(stack, { value = value, exit = true })
                for k, v in native.next, value do
                    if native.type(k) == "table" then table.insert(stack, { value = k, depth = task.depth + 1 }) end
                    if native.type(v) == "table" then table.insert(stack, { value = v, depth = task.depth + 1 }) end
                end
            end
        end
    end
    return cycles
end

local function tableGraph(root, depth, maxDepth, limit, ctx)
    local ids, queue, nodes = {}, {}, {}; local head = 1
    local function ref(value, at)
        if maxDepth > 0 and at > maxDepth then return { type = "depth-limit", depth = at } end
        if native.type(value) ~= "table" then return scalarValue(value, at, maxDepth, limit, ctx) end
        local id = ids[value]
        if not id then id = objectId(value); ids[value] = id; table.insert(queue, { value = value, id = id, depth = at }) end
        return { type = "ref", id = id }
    end
    local rootRef = ref(root, depth)
    while head <= #queue do
        local task = queue[head]; head += 1; local entries = {}
        for k, v in native.next, task.value do table.insert(entries, { key = ref(k, task.depth + 1), value = ref(v, task.depth + 1) }) end
        table.insert(nodes, { id = task.id, entries = entries })
    end
    return { type = "table-graph", root = rootRef.id, nodes = nodes }
end

safeValue = function(value, depth, seen, maxDepth, limit, ctx)
    depth = depth or 0; seen = seen or {}; maxDepth = maxDepth or 0; limit = limit or 0
    if maxDepth > 0 and depth > maxDepth then return { type = "depth-limit", depth = depth } end
    if native.type(value) ~= "table" then return scalarValue(value, depth, maxDepth, limit, ctx) end
    if seen[value] then return { type = "cycle", ref = objectId(value) } end
    local cycles = cyclicTables(value, maxDepth > 0 and maxDepth - depth or 0)
    local root = {}; local stack = { { value = value, depth = depth, parent = root, key = "value" } }
    while #stack > 0 do
        local task = table.remove(stack); local current = task.value
        if task.exit then seen[current] = nil
        elseif maxDepth > 0 and task.depth > maxDepth then task.parent[task.key] = { type = "depth-limit", depth = task.depth }
        elseif native.type(current) ~= "table" then task.parent[task.key] = scalarValue(current, task.depth, maxDepth, limit, ctx)
        elseif seen[current] then task.parent[task.key] = { type = "cycle", ref = objectId(current) }
        elseif cycles[current] or task.depth - depth >= 32 then task.parent[task.key] = tableGraph(current, task.depth, maxDepth, limit, ctx)
        else
            seen[current] = true; table.insert(stack, { value = current, exit = true })
            local array, count, maximum, hasString, hasNonString = true, 0, 0, false, false
            for k in native.next, current do count += 1; if native.type(k) ~= "number" or k < 1 or k % 1 ~= 0 then array = false else maximum = math.max(maximum, k) end; if native.type(k) == "string" then hasString = true else hasNonString = true end end
            if count == 0 then task.parent[task.key] = {}; seen[current] = nil; table.remove(stack)
            elseif array and maximum == count then
                local out = {}; task.parent[task.key] = out
                for i = count, 1, -1 do table.insert(stack, { value = current[i], depth = task.depth + 1, parent = out, key = i }) end
            elseif hasString and hasNonString and native.rawget(current, "__entries") ~= nil then
                local entries = {}; task.parent[task.key] = { type = "table", entries = entries }
                for k, v in native.next, current do local entry = {}; table.insert(entries, entry); table.insert(stack, { value = v, depth = task.depth + 1, parent = entry, key = "value" }); table.insert(stack, { value = k, depth = task.depth + 1, parent = entry, key = "key" }) end
            else
                local out, entries = {}, {}; task.parent[task.key] = out
                for k, v in native.next, current do
                    if native.type(k) == "string" then table.insert(stack, { value = v, depth = task.depth + 1, parent = out, key = k })
                    else local entry = {}; table.insert(entries, entry); table.insert(stack, { value = v, depth = task.depth + 1, parent = entry, key = "value" }); table.insert(stack, { value = k, depth = task.depth + 1, parent = entry, key = "key" }) end
                end
                if #entries > 0 then if not hasString then out.type = "table"; out.entries = entries else out["__entries"] = entries end end
            end
        end
    end
    return root.value
end

local function eventValue(ctx, value)
    local ok, out = native.pcall(function() return safeValue(value, 0, {}, ctx and ctx.options and ctx.options.maxValueDepth or 0, ctx and ctx.options and ctx.options.maxValue or 0, ctx) end)
    if ok then return out end
    return { type = "serialization-error", valueType = native.type(value), error = safeString(out) }
end

local function readHost(path, limit)
    if native.type(path) ~= "string" or path == "" then error("missing file path", 2) end
    if not fs.isFile(path) then error("file not found: " .. path, 2) end
    local data = fs.readFile(path)
    if limit and limit > 0 and #data > limit then error("file exceeds size limit: " .. path, 2) end
    return data
end

local function writeHost(path, data)
    if native.type(path) ~= "string" or path == "" then error("missing output path", 2) end
    if fs.isDir(path) then error("output path is a directory", 2) end
    fs.writeFile(path, data)
end

local function journalPath(path, name)
    return pathJoin(path, name)
end

local function initializeJournal(options)
    if not options.journal then return end
    if options.journal == "." or options.journal == "/" or options.journal == "" then error("journal must be a dedicated directory", 2) end
    if fs.isFile(options.journal) then error("journal path is a file", 2) end
    if not fs.isDir(options.journal) then fs.writeDir(options.journal) end
    local entries = fs.readDir(options.journal)
    if not options.worker then
        for _, name in ipairs(entries) do if string.match(name, "^%d%d%d%d%d%d%d%d%.jsonl$") or name == "manifest.json" or name == "parent.jsonl" then error("journal directory already contains a prior run; choose a fresh directory", 2) end end
    end
end

local function flushJournal(ctx, wait)
    if not ctx.journalBuffer then return end
    if ctx.journalWriting then if wait then while ctx.journalWriting do hostTask.wait(0.001) end else return end end
    if #ctx.journalBuffer == 0 or ctx.journalError then return end
    ctx.journalWriting = true
    local offset = 0
    while offset < #ctx.journalBuffer do
        local batch = math.min(#ctx.journalBuffer - offset, ctx.options.journalBatch or 1); local lines = {}
        for i = 1, batch do lines[i] = ctx.journalBuffer[offset + i] end
        local chunk = (ctx.journalChunk or 0) + 1
        local name = string.format("%08d.jsonl", chunk)
        local ok, err = native.pcall(fs.writeFile, journalPath(ctx.options.journal, name), table.concat(lines, "\n") .. "\n")
        if not ok then ctx.journalError = safeString(err); native.warn("Lune Roblox Lab: journal write failed: " .. ctx.journalError); break end
        ctx.journalChunk = chunk; offset += batch
    end
    if offset > 0 then
        local remaining = #ctx.journalBuffer - offset
        if remaining > 0 then local nextBuffer = {}; for i = offset + 1, offset + remaining do nextBuffer[#nextBuffer + 1] = ctx.journalBuffer[i] end; ctx.journalBuffer = nextBuffer else ctx.journalBuffer = {} end
    end
    ctx.journalWriting = false
end

local function journalEvent(ctx, event, raw)
    if not ctx.options.journal then return end
    ctx.journalBuffer = ctx.journalBuffer or {}; table.insert(ctx.journalBuffer, raw or serde.encode("json", event))
    if #ctx.journalBuffer >= (ctx.options.journalBatch or 1) or event.kind == "runtime.done" or event.kind == "runtime.error" or event.kind == "watchdog.timeout" then
        if ctx.journalAsync then if not ctx.journalWriting then hostTask.spawn(function() flushJournal(ctx) end) end else flushJournal(ctx) end
    end
end

v8.compact = function(ctx, kind)
    return ctx.limitEvent == true and not ctx.options.journal and not ctx.options.journalWire and not ctx.options.trace and v8.compactKinds[kind] == true
end

v8.special = function(kind)
    return kind == "http.request" or kind == "http.blocked" or kind == "http.response" or kind == "http.queue" or kind == "service.name.normalized" or kind == "marketplace.product" or kind == "datastore.metadata" or kind == "anti_tamper.message" or kind == "anti_tamper.suppressed" or kind == "anti_tamper.probe" or kind == "unsupported" or kind == "security.limit" or kind == "instance.missing" or kind == "instance.error" or kind == "instance.write.error" or kind == "namecall.failed" or kind == "namecall.instrumentation" or kind == "compile.dynamic.failed" or kind == "global.error" or kind == "call.failure" or kind == "error.trace" or kind == "logic.output.source" or kind == "logic.follow.error" or kind == "logic.follow.return" or kind == "logic.source" or kind == "vm.trace" or kind == "vm.constants" or kind == "vm.instrumentation" or kind == "vm.instrumentation.failed" or kind == "source.header-repair" or kind == "ui.inventory" or kind == "ui.probe" or kind == "ui.probe.error" or kind == "ui.probe.limit" or string.sub(kind, 1, 7) == "remote."
end

v8.recent = function(ctx)
    local recent = ctx.recentCalls or {}; if #recent < 12 then return recent end
    local out = {}; for i = 1, 12 do out[i] = recent[((ctx.recentIndex or 0) + i - 1) % 12 + 1] end; return out
end

v8.progress = function(ctx)
    if not ctx.worker or not ctx.limitEvent or ctx.options.journalWire or ctx.options.trace then return end
    if ctx.totalEvents - (ctx.lastProgress or 0) < 256 then return end
    ctx.lastProgress = ctx.totalEvents
    local data = { totalEvents = ctx.totalEvents, dropped = ctx.dropped, calls = ctx.auditCalls or 0, recent = v8.recent(ctx), counts = ctx.auditCounts or {} }
    native.print(WIRE .. serde.encode("json", { id = ctx.totalEvents, kind = "observer.progress", data = data }))
end

v10.focusedGlobal = function(name)
    local prefix = string.match(name or "", "^([^%.]+)%." )
    return prefix == "string" or prefix == "math" or prefix == "bit32" or prefix == "table" or prefix == "buffer" or prefix == "utf8" or prefix == "vector" or prefix == "bit" or name == "type" or name == "typeof" or name == "tostring" or name == "tonumber" or name == "select" or name == "rawget" or name == "rawset" or name == "rawequal" or name == "pairs" or name == "ipairs" or name == "next" or name == "unpack" or name == "getmetatable" or name == "setmetatable" or name == "pcall" or name == "xpcall"
end

v10.focusedEvent = function(ctx, kind, data)
    if not ctx.options.journalMode or ctx.options.journalMode ~= "focused" then return false end
    if kind == "global.call" or kind == "global.return" or kind == "global.error" then
        if kind == "global.error" then return false end
        local name = data and data.name or ""
        if name == "getfenv" then
            ctx.focusedGlobals = ctx.focusedGlobals or {}; local count = (ctx.focusedGlobals[name] or 0) + 1; ctx.focusedGlobals[name] = count
            return count > 8
        end
        return v10.focusedGlobal(name)
    end
    if kind == "anti_tamper.probe" then
        local name = data and data.name or "unknown"; ctx.focusedProbes = ctx.focusedProbes or {}; local count = (ctx.focusedProbes[name] or 0) + 1; ctx.focusedProbes[name] = count
        return count > 8 and count % 256 ~= 0
    end
    if kind == "script.call" or kind == "script.return" then
        local name = data and data.name or ""
        if string.find(name, "anonymous@", 1, true) or string.match(name, "^%a%a?%d*$") then
            ctx.focusedScript = ctx.focusedScript or {}; local key = kind .. ":" .. name
            ctx.focusedScript[key] = (ctx.focusedScript[key] or 0) + 1
            return ctx.focusedScript[key] > 8
        end
    end
    return false
end

local function emit(ctx, kind, data, serialized)
    if not ctx then return end
    ctx.totalEvents += 1
    if v10.focusedEvent(ctx, kind, data) then ctx.dropped += 1; ctx.focusedSkipped = (ctx.focusedSkipped or 0) + 1; v8.progress(ctx); return end
    if v8.compact(ctx, kind) then ctx.dropped += 1; v8.progress(ctx); return end
    local origin, originLine = ctx.currentOrigin, nil
    if ctx.threadScripts then
        local thread = coroutine.running(); local script = thread and ctx.threadScripts[thread]
        if script then origin = labelInstance(script) end
    end
    if ctx.functionMeta and #ctx.functions > 1 and ((kind ~= "global.call" and kind ~= "global.return") or ctx.dynamicLoads > 0) then
        for level = 2, 6 do
            local ok, fn = native.pcall(native.debug.info, level, "f")
            if ok and native.type(fn) == "function" and ctx.functionMeta[fn] then
                local meta = ctx.functionMeta[fn]
                origin = meta.name or (meta.script and labelInstance(meta.script)) or origin
                local lineOK, line = native.pcall(native.debug.info, level, "l"); if lineOK and native.type(line) == "number" then originLine = line end
                break
            end
        end
    end
    local event = { id = ctx.totalEvents, t = ms(now() - ctx.started), kind = kind, data = serialized and data or eventValue(ctx, data or {}), origin = origin, line = originLine }
    if kind == "runtime.error" or kind == "watchdog.timeout" or kind == "worker.exit" then table.insert(ctx.terminalEvents, event) end
    if kind == "output" then table.insert(ctx.observedOutputs, event) end
    if kind == "compile.dynamic" then ctx.observedDynamic += 1; table.insert(ctx.observedDynamicEvents, event) end
    if v8.special(kind) then if #ctx.observedSpecial < 256 then table.insert(ctx.observedSpecial, event) else ctx.observedSpecialLimited = true end end
    if (kind == "compile.root" or kind == "compile.dynamic") and data and data.source and data.source.text then
        event.data.source = event.data.source or {}; event.data.source.text = data.source.text
    end
    if kind == "runtime.done" then
        local cap = ctx.options.maxEvents or 0; local retained = #ctx.events
        if cap > 0 and retained >= cap then
            if retained > 0 and ctx.events[retained].kind ~= "log.limit" then ctx.dropped += 1 end
        else retained += 1 end
        if data then data.totalEvents = ctx.totalEvents; data.dropped = ctx.dropped; data.eventCount = retained; if cap > 0 and #ctx.events >= cap then data.logLimit = true; data.maxEvents = cap end end
        event.data = eventValue(ctx, data or {})
    end
    journalEvent(ctx, event)
    local cap = ctx.options.maxEvents or 0
    if cap > 0 and #ctx.events >= cap then
        if kind == "runtime.done" then
            if #ctx.events > 0 then ctx.events[#ctx.events] = event else table.insert(ctx.events, event) end
            event.data.dropped = ctx.dropped; event.data.eventCount = #ctx.events; event.data.logLimit = true; event.data.maxEvents = cap
            if ctx.worker then native.print(WIRE .. serde.encode("json", event)) end
            if ctx.options.trace and not ctx.worker then native.print("[trace] " .. serde.encode("json", event)) end
            return
        end
        ctx.dropped += 1
        if ctx.worker then native.print(WIRE .. serde.encode("json", event)) end
        if not ctx.limitEvent then
            ctx.limitEvent = true
            if #ctx.events > 0 and ctx.events[#ctx.events].kind ~= "log.limit" then ctx.dropped += 1 end
            local notice = { id = ctx.totalEvents, t = event.t, kind = "log.limit", data = { max = cap, dropped = ctx.dropped, journal = ctx.options.journal ~= nil } }
            if #ctx.events > 0 then ctx.events[#ctx.events] = notice else table.insert(ctx.events, notice) end
            if ctx.worker then native.print(WIRE .. serde.encode("json", notice)) end
        end
        return
    end
    table.insert(ctx.events, event)
    if ctx.worker then native.print(WIRE .. serde.encode("json", event)) end
    if ctx.options.trace and not ctx.worker then native.print("[trace] " .. serde.encode("json", event)) end
end

v8.globalValue = function(ctx, value)
    local t = native.type(value)
    if value == nil then return { type = "nil" } end
    if t == "string" and #value >= 128 and ctx.options.auditMode ~= "full" then
        ctx.stringRefs = ctx.stringRefs or {}; ctx.stringRefOrder = ctx.stringRefOrder or {}
        local entry = ctx.stringRefs[value]
        if not entry then
            local metadata = v8.stringMetadata(ctx, value); ctx.stringRefCount = (ctx.stringRefCount or 0) + 1
            entry = { id = ctx.stringRefCount, bytes = #value, sha256 = metadata.sha256 }
            ctx.stringRefs[value] = entry; table.insert(ctx.stringRefOrder, value)
            if #ctx.stringRefOrder > 256 then local old = table.remove(ctx.stringRefOrder, 1); ctx.stringRefs[old] = nil end
            emit(ctx, "value.string", { id = entry.id, bytes = entry.bytes, sha256 = entry.sha256, value = scalarValue(value, 0, 0, ctx.options.maxValue or 0, ctx) }, true)
        end
        return { type = "string-ref", id = entry.id, bytes = entry.bytes, sha256 = entry.sha256 }
    end
    if t == "string" or t == "number" or t == "boolean" or t == "function" then return scalarValue(value, 0, 0, ctx.options.maxValue or 0, ctx) end
    return eventValue(ctx, value)
end

v8.emitGlobal = function(ctx, kind, name, packed, start)
    if v8.compact(ctx, kind) then emit(ctx, kind); return end
    if ctx.options.journalMode == "focused" and (kind == "global.call" or kind == "global.return") and v10.focusedGlobal(name) then emit(ctx, kind, { name = name }, true); return end
    local values = {}; start = start or 1
    for i = start, packed.n do values[#values + 1] = v8.globalValue(ctx, packed[i]) end
    if kind == "global.call" then emit(ctx, kind, { name = name, args = values, argsCount = packed.n }, true)
    else emit(ctx, kind, { name = name, values = values, returnCount = packed.n - start + 1 }, true) end
end

local function unsupported(ctx, name, reason)
    emit(ctx, "unsupported", { name = name, reason = reason or "not available in an offline Lune environment" })
    if ctx then ctx.unsupported[name] = (ctx.unsupported[name] or 0) + 1 end
    error("Unsupported in Lune Roblox Lab: " .. name .. " (" .. (reason or "not available offline") .. ")", 2)
end

contextOf = function(instance)
    if proxyInstances[instance] then instance = proxyInstances[instance] end
    if native.type(instance) == "userdata" and native.typeof(instance) == "Instance" then
        local seen, current = {}, instance
        while current and not seen[current] do
            if contextByInstance[current] then return contextByInstance[current] end
            seen[current] = true
            local ok, parent = native.pcall(function() return current.Parent end)
            if not ok then break end
            current = parent
        end
    end
    return activeContext
end

local function trackInstance(ctx, instance)
    if proxyInstances[instance] then instance = proxyInstances[instance] end
    if not ctx or native.typeof(instance) ~= "Instance" then return instance end
    if contextByInstance[instance] == ctx then return instance end
    if ctx.options.maxInstances and ctx.options.maxInstances > 0 and #ctx.instances >= ctx.options.maxInstances then emit(ctx, "security.limit", { kind = "instances", max = ctx.options.maxInstances }); error("instance limit reached (" .. tostring(ctx.options.maxInstances) .. ")", 2) end
    contextByInstance[instance] = ctx
    if ctx.cache then ctx.cache[instance] = true end
    table.insert(ctx.instances, instance)
    local classOK, class = native.pcall(function() return instance.ClassName end); local nameOK, name = native.pcall(function() return instance.Name end); local fullOK, full = native.pcall(function() return instance:GetFullName() end); local idOK, nativeId = native.pcall(function() return instance:GetDebugId() end)
    ctx.instanceInfo = ctx.instanceInfo or {}; ctx.nextInstanceId = (ctx.nextInstanceId or 0) + 1
    ctx.instanceInfo[instance] = { id = ctx.nextInstanceId, class = classOK and class or "Instance", name = nameOK and name or nil, path = fullOK and full or name, nativeId = idOK and nativeId or nil }
    return instance
end

labelInstance = function(instance)
    if proxyInstances[instance] then instance = proxyInstances[instance] end
    if native.typeof(instance) ~= "Instance" then return safeString(instance) end
    local ctx = contextOf(instance); local cached = ctx and ctx.instanceInfo and ctx.instanceInfo[instance]
    local ok, full = native.pcall(function() return instance:GetFullName() end)
    if ok and full then if cached then cached.path = full end; return full end
    if cached and cached.path then return cached.path end
    local nameOK, name = native.pcall(function() return instance.Name end); return nameOK and name or "<destroyed Instance>"
end

local function sourceInfo(source, capture)
    local info = { bytes = #source, sha256 = sha256(source) }
    if capture then
        if utf8Valid(source) then info.text = source; info.encoding = "utf8"
        else info.text = utf8Safe(source); info.originalEncoding = "binary"; info.encoding = "base64"; info.base64 = base64Encode(source) end
    end
    return info
end

-- Static analysis: tokenization avoids treating comments/strings as code.
local WATCH = {
    loadstring = { category = "dynamic", severity = "high", status = "emulated" },
    load = { category = "dynamic", severity = "medium", status = "emulated" },
    require = { category = "module", severity = "info", status = "emulated" },
    getfenv = { category = "environment", severity = "medium", status = "limited" },
    setfenv = { category = "environment", severity = "medium", status = "limited" },
    getgenv = { category = "environment", severity = "info", status = "emulated" },
    getrenv = { category = "environment", severity = "info", status = "limited" },
    getreg = { category = "environment", severity = "medium", status = "limited" },
    getgc = { category = "introspection", severity = "medium", status = "limited" },
    filtergc = { category = "introspection", severity = "medium", status = "limited" },
    getrawmetatable = { category = "anti_tamper_indicator", severity = "medium", status = "limited" },
    setrawmetatable = { category = "anti_tamper_indicator", severity = "high", status = "limited" },
    hookfunction = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    hookmetamethod = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    restorefunction = { category = "introspection", severity = "medium", status = "unsupported" },
    newcclosure = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    clonefunction = { category = "introspection", severity = "medium", status = "limited" },
    checkcaller = { category = "anti_tamper_indicator", severity = "medium", status = "simulated" },
    iscclosure = { category = "anti_tamper_indicator", severity = "medium", status = "native" },
    islclosure = { category = "anti_tamper_indicator", severity = "medium", status = "native" },
    isexecutorclosure = { category = "anti_tamper_indicator", severity = "medium", status = "limited" },
    identifyexecutor = { category = "anti_tamper_indicator", severity = "medium", status = "emulated" },
    getexecutorname = { category = "anti_tamper_indicator", severity = "medium", status = "emulated" },
    getthreadidentity = { category = "anti_tamper_indicator", severity = "medium", status = "simulated" },
    setthreadidentity = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    getscriptclosure = { category = "introspection", severity = "medium", status = "limited" },
    getscriptbytecode = { category = "introspection", severity = "medium", status = "limited" },
    getcallingscript = { category = "introspection", severity = "medium", status = "limited" },
    getscriptfromthread = { category = "introspection", severity = "medium", status = "limited" },
    getsenv = { category = "introspection", severity = "medium", status = "limited" },
    getinstances = { category = "introspection", severity = "info", status = "limited" },
    getnilinstances = { category = "introspection", severity = "info", status = "limited" },
    getscripts = { category = "introspection", severity = "info", status = "limited" },
    getrunningscripts = { category = "introspection", severity = "info", status = "limited" },
    getloadedmodules = { category = "introspection", severity = "info", status = "limited" },
    getconnections = { category = "introspection", severity = "medium", status = "limited" },
    firesignal = { category = "events", severity = "medium", status = "limited" },
    fireclickdetector = { category = "events", severity = "medium", status = "limited" },
    fireproximityprompt = { category = "events", severity = "medium", status = "limited" },
    gethiddenproperty = { category = "anti_tamper_indicator", severity = "medium", status = "limited" },
    sethiddenproperty = { category = "anti_tamper_indicator", severity = "high", status = "limited" },
    setscriptable = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    getnamecallmethod = { category = "anti_tamper_indicator", severity = "medium", status = "unsupported" },
    setnamecallmethod = { category = "anti_tamper_indicator", severity = "high", status = "unsupported" },
    getconstants = { category = "introspection", severity = "medium", status = "unsupported" },
    setconstant = { category = "introspection", severity = "high", status = "unsupported" },
    getupvalue = { category = "introspection", severity = "medium", status = "unsupported" },
    setupvalue = { category = "introspection", severity = "high", status = "unsupported" },
    getupvalues = { category = "introspection", severity = "medium", status = "unsupported" },
    getproto = { category = "introspection", severity = "medium", status = "unsupported" },
    getprotos = { category = "introspection", severity = "medium", status = "unsupported" },
    getstack = { category = "introspection", severity = "medium", status = "unsupported" },
    setstack = { category = "introspection", severity = "high", status = "unsupported" },
    getactors = { category = "introspection", severity = "medium", status = "unsupported" },
    gethui = { category = "ui", severity = "info", status = "emulated" },
    gethiddenui = { category = "ui", severity = "info", status = "emulated" },
    Drawing = { category = "ui", severity = "info", status = "headless" },
    cleardrawcache = { category = "ui", severity = "info", status = "headless" },
    getrenderproperty = { category = "ui", severity = "info", status = "headless" },
    setrenderproperty = { category = "ui", severity = "info", status = "headless" },
    request = { category = "network", severity = "high", status = "offline" },
    http_request = { category = "network", severity = "high", status = "offline" },
    HttpGet = { category = "network", severity = "high", status = "offline" },
    HttpGetAsync = { category = "network", severity = "high", status = "offline" },
    HttpPost = { category = "network", severity = "high", status = "offline" },
    HttpPostAsync = { category = "network", severity = "high", status = "offline" },
    GetAsync = { category = "network_or_storage", severity = "medium", status = "offline" },
    PostAsync = { category = "network_or_storage", severity = "medium", status = "offline" },
    RequestAsync = { category = "network", severity = "high", status = "offline" },
    readfile = { category = "filesystem", severity = "medium", status = "virtual" },
    writefile = { category = "filesystem", severity = "medium", status = "virtual" },
    appendfile = { category = "filesystem", severity = "medium", status = "virtual" },
    loadfile = { category = "filesystem", severity = "medium", status = "virtual" },
    dofile = { category = "filesystem", severity = "medium", status = "virtual" },
    isfile = { category = "filesystem", severity = "info", status = "virtual" },
    isfolder = { category = "filesystem", severity = "info", status = "virtual" },
    makefolder = { category = "filesystem", severity = "info", status = "virtual" },
    delfile = { category = "filesystem", severity = "medium", status = "virtual" },
    delfolder = { category = "filesystem", severity = "medium", status = "virtual" },
    listfiles = { category = "filesystem", severity = "info", status = "virtual" },
    getcustomasset = { category = "filesystem", severity = "medium", status = "virtual" },
    setclipboard = { category = "clipboard", severity = "medium", status = "virtual" },
    queue_on_teleport = { category = "teleport", severity = "medium", status = "limited" },
    Teleport = { category = "teleport", severity = "medium", status = "unsupported" },
    FireServer = { category = "remote", severity = "medium", status = "local_loopback" },
    InvokeServer = { category = "remote", severity = "medium", status = "local_loopback" },
    FireClient = { category = "remote", severity = "medium", status = "local_loopback" },
    FireAllClients = { category = "remote", severity = "medium", status = "local_loopback" },
    setfflag = { category = "engine", severity = "high", status = "unsupported" },
    getfflag = { category = "engine", severity = "medium", status = "unsupported" },
    isnetworkowner = { category = "engine", severity = "medium", status = "unsupported" },
    setfpscap = { category = "engine", severity = "info", status = "simulated" },
    getfpscap = { category = "engine", severity = "info", status = "simulated" },
    isrbxactive = { category = "engine", severity = "info", status = "offline" },
    isgameactive = { category = "engine", severity = "info", status = "offline" },
    base64encode = { category = "encoding", severity = "info", status = "emulated" },
    base64decode = { category = "encoding", severity = "info", status = "emulated" },
    lz4compress = { category = "encoding", severity = "info", status = "native" },
    lz4decompress = { category = "encoding", severity = "info", status = "native" },
    crypt = { category = "encoding", severity = "info", status = "partial" },
}

local function watchGroup(names, category, severity, status)
    for _, name in ipairs(names) do if not WATCH[name] then WATCH[name] = { category = category, severity = severity, status = status } end end
end
watchGroup({ "decompile", "dumpstring", "getfunctionhash", "getscripthash", "getscriptfunction", "getscriptcaller", "getmodules", "getregistry", "getmenv", "gettenv", "getscriptfromthread", "getscriptsthatrun" }, "introspection", "medium", "limited")
watchGroup({ "getcallbackvalue", "getcbvalue", "getsignalarguments", "disableconnection", "enableconnection", "isconnectionenabled", "firetouchinterest" }, "events", "medium", "limited")
watchGroup({ "iswindowactive", "isgameactive", "isrbxactive", "getfpscap", "get_fps_cap", "setfpscap", "set_fps_cap", "gethwid", "get_hwid", "getobjects", "saveinstance", "WebSocket" }, "engine", "medium", "offline")
watchGroup({ "cache", "protectgui", "gethiddenui", "gethui", "getrenderproperty", "setrenderproperty", "cleardrawcache" }, "ui", "info", "headless")
watchGroup({ "mouse1click", "mouse1press", "mouse1release", "mouse2click", "mouse2press", "mouse2release", "mousemoveabs", "mousemoverel", "mousescroll", "keypress", "keyrelease", "keytap", "keyclick" }, "input", "medium", "simulated")
watchGroup({ "rconsolecreate", "rconsoledestroy", "rconsoleclear", "rconsoleprint", "rconsolewarn", "rconsoleinfo", "rconsoleerr", "rconsoleinput", "consolecreate", "consoleclear", "consoleprint", "consolewarn", "consoleinfo", "consoleerror", "consoleinput", "consolesettitle" }, "console", "info", "headless")
watchGroup({ "queueonteleport", "clear_teleport_queue", "clearteleportqueue", "getclipboard", "setclipboard", "toclipboard", "getcustomasset", "getsynasset", "deletefile", "deletefolder", "delfile", "delfolder", "base64_encode", "base64_decode", "lz4compress", "lz4decompress", "zstdcompress", "zstddecompress" }, "executor", "info", "emulated")
watchGroup({ "isfluxusclosure", "isfluxusfunction", "issynapsefunction", "isdeltafunction", "is_our_closure", "isourclosure", "is_executor_closure", "is_c_closure", "is_l_closure", "is_parallel", "isparallel", "getthreadcontext", "get_thread_context", "get_thread_identity", "getidentity", "getcontext" }, "anti_tamper_indicator", "medium", "limited")
watchGroup({ "setidentity", "setthreadcontext", "set_thread_identity", "set_thread_context", "setcontext", "getactors", "get_actors", "getcurrentactor", "get_current_actor", "getthreadactor", "getactorfromthread", "getdeletedactors", "get_deleted_actors", "getfflag", "setfflag", "replicatesignal", "restorefunction", "setscriptable", "getnamecallmethod", "setnamecallmethod", "newcclosure", "newlclosure", "gethwid", "get_hwid", "messagebox", "messageboxasync", "run_on_actor", "getscriptthread", "gethiddenpropertylist" }, "engine", "high", "unsupported")
WATCH.gethwid.status = "simulated"; WATCH.get_hwid.status = "simulated"; WATCH.WebSocket.status = "unsupported"; WATCH.saveinstance.status = "unsupported"; for _, name in ipairs({ "setthreadidentity", "setidentity", "setthreadcontext", "set_thread_identity", "set_thread_context", "setcontext" }) do if WATCH[name] then WATCH[name].status = "simulated" end end
for _, name in ipairs({ "getactors", "get_actors", "getcurrentactor", "get_current_actor", "getthreadactor", "getactorfromthread", "get_thread_actor", "get_actor_from_thread", "getdeletedactors", "get_deleted_actors", "getnamecallmethod", "setnamecallmethod", "hookfunction", "hookmetamethod", "restorefunction", "newcclosure", "newlclosure", "gethiddenpropertylist", "getscriptthread" }) do if WATCH[name] then WATCH[name].status = "limited" end end
for _, name in ipairs({ "getfflag", "setfflag", "isnetworkowner" }) do if WATCH[name] then WATCH[name].status = "simulated" end end
watchGroup({ "InvokeClient", "OnServerEvent", "OnClientEvent", "OnServerInvoke", "OnClientInvoke", "UnreliableRemoteEvent" }, "remote", "medium", "local_loopback")
watchGroup({ "encrypt", "decrypt", "xor", "generatekey", "generatebytes", "urlencode", "urldecode" }, "encoding", "medium", "emulated")

local function bracketOpen(source, pos)
    if string.byte(source, pos) ~= 91 then return nil end
    local i = pos + 1
    while string.byte(source, i) == 61 do i += 1 end
    if string.byte(source, i) == 91 then return i + 1, i - pos - 1 end
    return nil
end

local function longClose(source, pos, equals)
    local pattern = "]" .. string.rep("=", equals) .. "]"
    local a, b = string.find(source, pattern, pos, true)
    return a, b
end

local function lex(source, comments)
    local emptyTokenExtra = table.freeze({})
    local tokens, pos, line = {}, 1, 1
    local function add(kind, text, at, extra, atOffset)
        local offset = atOffset or (extra and extra.offset) or pos; extra = extra or emptyTokenExtra
        table.insert(tokens, { kind = kind, text = text, line = at, offset = offset, endOffset = offset + #text, extra = extra })
    end
    while pos <= #source do
        local c = string.byte(source, pos)
        if c == 10 then line += 1; pos += 1
        elseif c == 13 or c == 9 or c == 32 then pos += 1
        elseif c == 45 and string.byte(source, pos + 1) == 45 then
            local at, beginning = line, pos
            local start, eq = bracketOpen(source, pos + 2)
            if start then
                local closeA, closeB = longClose(source, start, eq)
                local ending = closeA or (#source + 1)
                local block = string.sub(source, pos, ending - 1)
                local _, n = string.gsub(block, "\n", "\n")
                if comments then table.insert(comments, { text = string.sub(source, pos, math.min(ending - 1, pos + 511)), line = at, offset = beginning, endOffset = ending - 1, long = true }) end
                line += n
                pos = closeB and closeB + 1 or #source + 1
            else
                while pos <= #source and string.byte(source, pos) ~= 10 do pos += 1 end
                if comments then table.insert(comments, { text = string.sub(source, beginning, math.min(pos - 1, beginning + 511)), line = at, offset = beginning, endOffset = pos - 1, long = false }) end
            end
        elseif c == 34 or c == 39 or c == 96 then
            local quote, start, at, escapes = c, pos + 1, line, 0
            pos += 1
            while pos <= #source do
                local q = string.byte(source, pos)
                if q == 92 then
                    escapes += 1
                    pos += 1
                    if string.byte(source, pos) == 10 then line += 1 end
                    pos += 1
                elseif q == quote then break
                elseif q == 10 then line += 1; pos += 1
                else pos += 1 end
            end
            local text = string.sub(source, start, pos - 1)
            add("string", text, at, { escapes = escapes, quote = quote, interpolated = quote == 96 and string.find(text, "{", 1, true) ~= nil, offset = start - 1 })
            if string.byte(source, pos) == quote then pos += 1 end
        elseif c == 91 then
            local start, eq = bracketOpen(source, pos)
            if start then
                local closeA, closeB = longClose(source, start, eq)
                local ending = closeA or (#source + 1)
                local text = string.sub(source, start, ending - 1)
                local _, n = string.gsub(text, "\n", "\n")
                add("string", text, line, { long = true, escapes = 0, offset = pos })
                line += n
                pos = closeB and closeB + 1 or #source + 1
            else add("symbol", "[", line); pos += 1 end
        elseif (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or c == 95 then
            local start = pos
            pos += 1
            while pos <= #source do
                local d = string.byte(source, pos)
                if not ((d >= 65 and d <= 90) or (d >= 97 and d <= 122) or (d >= 48 and d <= 57) or d == 95) then break end
                pos += 1
            end
            add("id", string.sub(source, start, pos - 1), line, nil, start)
        elseif c >= 48 and c <= 57 then
            local start = pos
            local hex = c == 48 and (string.byte(source, pos + 1) == 120 or string.byte(source, pos + 1) == 88)
            local binary = c == 48 and (string.byte(source, pos + 1) == 98 or string.byte(source, pos + 1) == 66)
            pos += (hex or binary) and 2 or 1
            local function digit(d) if not d then return false end; if binary then return d == 48 or d == 49 end; if hex then return d >= 48 and d <= 57 or d >= 65 and d <= 70 or d >= 97 and d <= 102 end; return d >= 48 and d <= 57 end
            while pos <= #source do
                local d = string.byte(source, pos)
                if digit(d) or d == 95 then pos += 1
                elseif d == 46 and not binary and string.byte(source, pos + 1) ~= 46 then pos += 1
                else break end
            end
            local e = string.byte(source, pos)
            if not binary and (hex and (e == 112 or e == 80) or not hex and (e == 101 or e == 69)) then
                pos += 1; if string.byte(source, pos) == 43 or string.byte(source, pos) == 45 then pos += 1 end
                while pos <= #source do local d = string.byte(source, pos); if not (d >= 48 and d <= 57 or d == 95) then break end; pos += 1 end
            end
            add("number", string.sub(source, start, pos - 1), line, nil, start)
        else
            add("symbol", string.sub(source, pos, pos), line)
            pos += 1
        end
    end
    return tokens
end

local function base64Decode(text)
    if native.type(text) ~= "string" then error("base64decode expects a string", 2) end
    text = string.gsub(text, "%s", ""); text = string.gsub(text, "-", "+"); text = string.gsub(text, "_", "/")
    if #text % 4 == 1 then error("invalid base64 length", 2) end
    if #text % 4 ~= 0 then text = text .. string.rep("=", 4 - (#text % 4)) end
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for i = 1, #alphabet do lookup[string.sub(alphabet, i, i)] = i - 1 end
    local out, acc, bits, padding = {}, 0, 0, 0
    for i = 1, #text do
        local c = string.sub(text, i, i)
        if c == "=" then
            padding += 1
            if padding > 2 or i < #text - 1 then error("invalid base64 padding", 2) end
        else
            local v = lookup[c]
            if v == nil or padding > 0 then error("invalid base64 character", 2) end
            acc = bit32.bor(bit32.lshift(acc, 6), v)
            bits += 6
            if bits >= 8 then
                bits -= 8
                table.insert(out, string.char(bit32.band(bit32.rshift(acc, bits), 255)))
                acc = bit32.band(acc, bit32.lshift(1, bits) - 1)
            end
        end
    end
    if padding > 0 and bits ~= 0 and bits ~= 4 and bits ~= 2 then error("invalid base64 padding", 2) end
    return table.concat(out)
end

base64Encode = function(text)
    if native.type(text) ~= "string" then error("base64encode expects a string", 2) end
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local out = {}
    local function digit(n) return string.sub(alphabet, n + 1, n + 1) end
    for i = 1, #text, 3 do
        local a = string.byte(text, i) or 0
        local b = string.byte(text, i + 1) or 0
        local c = string.byte(text, i + 2) or 0
        local n = bit32.bor(bit32.lshift(a, 16), bit32.lshift(b, 8), c)
        table.insert(out, digit(bit32.band(bit32.rshift(n, 18), 63)))
        table.insert(out, digit(bit32.band(bit32.rshift(n, 12), 63)))
        table.insert(out, i + 1 <= #text and digit(bit32.band(bit32.rshift(n, 6), 63)) or "=")
        table.insert(out, i + 2 <= #text and digit(bit32.band(n, 63)) or "=")
    end
    return table.concat(out)
end

local function hexEncode(text)
    local out = {}
    for i = 1, #text do table.insert(out, string.format("%02x", string.byte(text, i))) end
    return table.concat(out)
end

local function hexDecode(text)
    if native.type(text) ~= "string" or #text % 2 ~= 0 or string.find(text, "[^0-9a-fA-F]") then error("invalid hex", 2) end
    local out = {}
    for i = 1, #text, 2 do table.insert(out, string.char(tonumber(string.sub(text, i, i + 1), 16))) end
    return table.concat(out)
end

local function printable(text)
    if #text == 0 then return false end
    local ok, length = native.pcall(utf8.len, text)
    if not ok or length == nil then return false end
    local count = 0
    for i = 1, #text do
        local b = string.byte(text, i)
        if b == 9 or b == 10 or b == 13 or (b >= 32 and b <= 126) or b >= 128 then count += 1 end
    end
    return count / #text >= 0.9
end

local function unescapeLiteral(text)
    local out, i = {}, 1
    while i <= #text do
        if string.byte(text, i) == 92 and i < #text then
            local c = string.sub(text, i + 1, i + 1)
            if c == "x" and string.match(string.sub(text, i + 2, i + 3), "^%x%x$") then table.insert(out, string.char(tonumber(string.sub(text, i + 2, i + 3), 16))); i += 4
            elseif c == "u" and string.sub(text, i + 2, i + 2) == "{" then
                local close = string.find(text, "}", i + 3, true); local digits = close and string.sub(text, i + 3, close - 1) or ""
                if close and string.match(digits, "^%x+$") then local n = tonumber(digits, 16); local ok, char = native.pcall(utf8.char, n); if ok then table.insert(out, char); i = close + 1 else table.insert(out, c); i += 2 end else table.insert(out, c); i += 2 end
            elseif string.match(c, "%d") then
                local digits = string.match(string.sub(text, i + 1, i + 3), "^%d%d?%d?"); local n = tonumber(digits); if n and n <= 255 then table.insert(out, string.char(n)); i += 1 + #digits else table.insert(out, c); i += 2 end
            else
                local escape = ({ n = "\n", r = "\r", t = "\t", a = "\a", b = "\b", f = "\f", v = "\v", ["\\"] = "\\", ["\""] = "\"", ["'"] = "'" })[c]
                table.insert(out, escape or c); i += 2
            end
        else table.insert(out, string.sub(text, i, i)); i += 1 end
    end
    return table.concat(out)
end

local function decodeLiteral(text, options)
    if #text < 8 or (options and options.decodeBytes and options.decodeBytes > 0 and #text > options.decodeBytes) then return nil end
    local normalized = string.gsub(text, "%s", "")
    if #normalized % 2 == 0 and not string.find(normalized, "[^0-9a-fA-F]") then
        local ok, value = native.pcall(hexDecode, normalized); if ok then return "hex", value, not printable(value) end
    end
    if #normalized >= 8 and #normalized % 4 ~= 1 and not string.find(normalized, "[^A-Za-z0-9+/_=-]") then
        local ok, value = native.pcall(base64Decode, normalized); if ok and (printable(value) or #normalized >= 16) then return "base64", value, not printable(value) end
    end
    if string.find(text, "%%[0-9a-fA-F][0-9a-fA-F]") then
        local value = string.gsub(text, "%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
        if value ~= text then return "percent", value, not printable(value) end
    end
    return nil
end

v8.applyInsertions = function(source, insertions)
    table.sort(insertions, function(a, b) if a.pos == b.pos then return (a.order or 0) < (b.order or 0) end; return a.pos < b.pos end)
    local out, at = {}, 1
    for _, entry in ipairs(insertions) do table.insert(out, string.sub(source, at, entry.pos - 1)); table.insert(out, entry.text); at = entry.pos end
    table.insert(out, string.sub(source, at)); return table.concat(out)
end

local function instrumentSource(source, name)
    if string.find(source, TRACE_GLOBAL, 1, true) or string.find(source, TRACE_RETURN, 1, true) then return source, 0, "reserved trace identifier exists in target" end
    local tokens = lex(source); local insertions, functions, stack, depths = {}, {}, {}, {}
    local function token(i) return tokens[i] and tokens[i].text end
    local function expressionIf(i)
        local previous = token(i - 1)
        return ({ ["="] = true, ["("] = true, ["["] = true, ["{"] = true, [","] = true, ["return"] = true, ["and"] = true, ["or"] = true, ["not"] = true, ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["%"] = true, ["^"] = true, ["."] = true, ["?"] = true, [":"] = true })[previous] == true
    end
    local function genericEnd(j)
        if token(j) ~= "<" then return j end
        local depth = 0
        while tokens[j] do
            if token(j) == "<" then depth += 1 elseif token(j) == ">" and token(j - 1) ~= "-" then depth -= 1; if depth == 0 then return j + 1 end end
            j += 1
        end
        return nil
    end
    local function assignmentName(i)
        if token(i - 1) ~= "=" or not tokens[i - 2] or tokens[i - 2].kind ~= "id" then return nil end
        local j = i - 2; local parts = { tokens[j].text }
        while j >= 3 and (token(j - 1) == "." or token(j - 1) == ":") and tokens[j - 2].kind == "id" do table.insert(parts, 1, token(j - 1)); table.insert(parts, 1, tokens[j - 2].text); j -= 2 end
        return table.concat(parts)
    end
    local bodyKeywords = { ["local"] = true, ["return"] = true, ["if"] = true, ["for"] = true, ["while"] = true, ["do"] = true, ["repeat"] = true, ["break"] = true, ["continue"] = true, ["end"] = true, ["function"] = true, ["else"] = true, ["elseif"] = true, ["until"] = true }
    local function signature(i)
        local t = tokens[i]; local j = i + 1; local fnName = assignmentName(i) or ("anonymous@" .. tostring(t.line)); local method = false
        if tokens[j] and tokens[j].kind == "id" then
            fnName = tokens[j].text; j += 1
            while tokens[j] and (token(j) == "." or token(j) == ":") and tokens[j + 1] and tokens[j + 1].kind == "id" do if token(j) == ":" then method = true end; fnName ..= token(j) .. tokens[j + 1].text; j += 2 end
        end
        if token(j) == "<" then j = genericEnd(j); if not j then return nil end end
        if token(j) ~= "(" then return nil end
        local paren, nested, params, expectParam, vararg = 1, 0, {}, true, false
        if method then table.insert(params, "self") end
        j += 1
        while tokens[j] and paren > 0 do
            local current = token(j)
            if current == "(" then paren += 1
            elseif current == ")" then paren -= 1; if paren == 0 then break end
            elseif current == "[" or current == "{" or current == "<" then nested += 1
            elseif (current == "]" or current == "}" or current == ">") and nested > 0 and token(j - 1) ~= "-" then nested -= 1
            elseif paren == 1 and nested == 0 and current == "," then expectParam = true
            elseif paren == 1 and nested == 0 and expectParam and tokens[j].kind == "id" then table.insert(params, current); expectParam = false
            elseif paren == 1 and nested == 0 and expectParam and current == "." and token(j + 1) == "." and token(j + 2) == "." then vararg = true; expectParam = false; j += 2 end
            j += 1
        end
        if paren ~= 0 or token(j) ~= ")" then return nil end
        local close = j; j += 1
        if token(j) == ":" or token(j) == "-" and token(j + 1) == ">" then
            if token(j) == ":" then j += 1 else j += 2 end
            local level, seenType, expectType, last = 0, false, true, nil
            while tokens[j] do
                local current = token(j); local previous = token(j - 1)
                if level == 0 and seenType and (bodyKeywords[current] or (tokens[j].kind == "id" and not expectType and previous ~= ".")) then break end
                if current == "(" or current == "[" or current == "{" or current == "<" then level += 1
                elseif (current == ")" or current == "]" or current == "}" or current == ">") and level > 0 and previous ~= "-" then level -= 1; if level == 0 then seenType = true; expectType = false end end
                if level == 0 and (current == "." or current == "|" or current == "&" or current == ">" and previous == "-") then expectType = true
                elseif tokens[j].kind == "id" or tokens[j].kind == "number" or tokens[j].kind == "string" then seenType = true; expectType = false end
                last = j; j += 1
            end
            if not seenType or not last then return nil end
            close = last
        end
        if vararg then table.insert(params, "...") end
        return { name = fnName, line = t.line, params = params, body = tokens[close].endOffset, returns = {} }
    end
    for i, t in ipairs(tokens) do
        depths[i] = #stack
        if t.kind ~= "id" then
            if t.text == "do" then end
        elseif t.text == "function" then
            local sig = signature(i); local block = { kind = "function", sig = sig }; table.insert(stack, block); if sig then table.insert(functions, sig); sig.block = block end
        elseif t.text == "if" and not expressionIf(i) then table.insert(stack, { kind = "if", waiting = true })
        elseif t.text == "for" or t.text == "while" then table.insert(stack, { kind = "loop", waiting = true })
        elseif t.text == "do" then local top = stack[#stack]; if top and top.kind == "loop" and top.waiting then top.waiting = false else table.insert(stack, { kind = "do" }) end
        elseif t.text == "then" then local top = stack[#stack]; if top and top.kind == "if" and top.waiting then top.waiting = false end
        elseif t.text == "repeat" then table.insert(stack, { kind = "repeat" })
        elseif t.text == "end" then local top = stack[#stack]; if top and top.kind ~= "repeat" then table.remove(stack); if top.kind == "function" and top.sig then top.sig.ending = i end end
        elseif t.text == "until" then local top = stack[#stack]; if top and top.kind == "repeat" then table.remove(stack) end
        elseif t.text == "return" then for n = #stack, 1, -1 do if stack[n].kind == "function" then if stack[n].sig then table.insert(stack[n].sig.returns, i) end; break end end
        end
    end
    local function returnEnd(i, base)
        local delimiters, exprIf = 0, 0
        for j = i + 1, #tokens do
            local current = token(j); local t = tokens[j]
            if t.kind == "id" and current == "if" and expressionIf(j) then exprIf += 1
            elseif t.kind == "id" and current == "elseif" and exprIf > 0 then
            elseif t.kind == "id" and current == "else" and exprIf > 0 then exprIf -= 1
            elseif delimiters == 0 and (current == ";" or current == "end" or current == "else" or current == "elseif" or current == "until") and depths[j] == base then return j end
            if current == "(" or current == "[" or current == "{" then delimiters += 1 elseif (current == ")" or current == "]" or current == "}") and delimiters > 0 then delimiters -= 1 end
        end
        return nil
    end
    local function add(pos, text, order) table.insert(insertions, { pos = pos, text = text, order = order or 0 }) end
    local count = 0
    for _, sig in ipairs(functions) do
        if sig.ending then
            count += 1; local quoted = string.format("%q", sig.name); local args = #sig.params > 0 and "," .. table.concat(sig.params, ",") or ""
            add(sig.body, " do " .. TRACE_GLOBAL .. "(" .. quoted .. "," .. tostring(sig.line) .. args .. "); ")
            add(tokens[sig.ending].offset, " end; " .. TRACE_RETURN .. "(" .. quoted .. "," .. tostring(sig.line) .. ",0," .. tostring(tokens[sig.ending].line) .. "); ", 2)
            for _, index in ipairs(sig.returns) do
                local ending = returnEnd(index, depths[index])
                if ending then
                    local prefix = " " .. TRACE_RETURN .. "(" .. quoted .. "," .. tostring(sig.line) .. ",1," .. tostring(tokens[index].line)
                    if ending == index + 1 then add(tokens[index].endOffset, prefix .. ")") else add(tokens[index].endOffset, prefix .. ","); add(tokens[ending].offset, ")", 1) end
                end
            end
        end
    end
    if #insertions > 0 then source = v8.applyInsertions(source, insertions) end
    return source, count, count == 0 and "no instrumentable function signatures" or nil
end

v10.instrumentVM = function(source, name)
    if string.find(source, v10.traceName, 1, true) then return source, 0, "reserved VM trace identifier exists in target" end
    local pattern = "while%s+true%s+do%s+local%s+([%a_][%w_]*)%s*=%s*([%a_][%w_]*)%s*%[%s*([%a_][%w_]*)%s*%]"
    local first = string.find(source, pattern); if not first then return source, 0, nil end
    local code, quote, comment, long, escaped, line, pos = {}, nil, false, nil, false, 1, 1
    local function equalsAt(at)
        local j = at; while string.byte(source, j) == 61 do j += 1 end
        if string.byte(source, j) == 91 then return j + 1, j - at end; return nil
    end
    while pos <= #source do
        local c, n = string.byte(source, pos), string.byte(source, pos + 1)
        if comment then if c == 10 then comment = false; line += 1 end; pos += 1
        elseif long then
            if c == 93 then local j = pos + 1; while string.byte(source, j) == 61 do j += 1 end; if j - pos - 1 == long and string.byte(source, j) == 93 then pos = j + 1; long = nil else pos += 1 end
            else if c == 10 then line += 1 end; pos += 1 end
        elseif quote then
            if escaped then escaped = false; if c == 10 then line += 1 end; pos += 1
            elseif c == 92 then escaped = true; pos += 1
            elseif c == quote then quote = nil; pos += 1
            else if c == 10 then line += 1 end; pos += 1 end
        elseif c == 45 and n == 45 then
            if n == 45 and string.byte(source, pos + 2) == 91 then local start, count = equalsAt(pos + 3); if start then long = count; pos = start else comment = true; pos += 2 end else comment = true; pos += 2 end
        elseif c == 34 or c == 39 or c == 96 then quote = c; pos += 1
        elseif c == 91 then local start, count = equalsAt(pos + 1); if start then long = count; pos = start else pos += 1 end
        else if c == 119 and string.sub(source, pos, pos + 4) == "while" then code[pos] = line end; if c == 10 then line += 1 end; pos += 1 end
    end
    local insertions, count, cursor = {}, 0, 1
    while cursor <= #source and count < 16 do
        local start, ending, instruction, array, pc = string.find(source, pattern, cursor)
        if not start then break end; cursor = ending + 1
        if code[start] then
            local prefix = ";"; local nextPos = ending + 1
            while string.byte(source, nextPos) == 32 or string.byte(source, nextPos) == 9 or string.byte(source, nextPos) == 13 or string.byte(source, nextPos) == 10 do nextPos += 1 end
            if string.byte(source, nextPos) == 59 then ending = nextPos; prefix = "" end
            local tag = (name or "target") .. "@" .. tostring(code[start]) .. ":" .. tostring(start); count += 1
            local owner = nil; local before = string.sub(source, math.max(1, start - 16000), start - 1)
            for candidate, field in string.gmatch(before, "local%s+" .. array .. "%s*=%s*([%a_][%w_]*)%s*%[%s*(%d+)%s*%]") do owner = candidate end
            local lG = string.find(source, "local%s+lG%s*=%s*0") and "lG" or "nil"
            local stack = string.find(source, "local%s+Pj,PZ,WT,Wm") and "PZ" or "nil"
            local top = stack ~= "nil" and "Wm" or "nil"; local pending1 = stack ~= "nil" and "WM" or "nil"; local pending2 = stack ~= "nil" and "WS" or "nil"; local pendingCount = stack ~= "nil" and "WD" or "nil"
            local packedKey, packedData, packedOffsets = nil, nil, nil
            for key, data, offsets in string.gmatch(source, "local%s+([%a_][%w_]*)%s*=%s*[\"']2097224669[\"']%s*;%s*local%s+[%a_][%w_]*%s*=%s*[%a_][%w_]*%s*%(%s*3%s*%)%s*;%s*local%s+([%a_][%w_]*)%s*=%s*[%a_][%w_]*%s*%[%s*1%s*%]%s*;%s*local%s+([%a_][%w_]*)%s*=%s*{%s*}") do packedKey, packedData, packedOffsets = key, data, offsets; break end
            local args = string.format("%q", tag) .. "," .. pc .. "," .. instruction .. "," .. array .. "," .. (owner or "nil") .. "," .. lG .. "," .. stack .. "," .. top .. "," .. pending1 .. "," .. pending2 .. "," .. pendingCount .. "," .. (packedData or "nil") .. "," .. (packedOffsets or "nil") .. "," .. (packedKey or "nil")
            table.insert(insertions, { pos = ending + 1, text = prefix .. v10.traceName .. "(" .. args .. ");" })
        end
    end
    if #insertions == 0 then return source, 0, nil end
    return v8.applyInsertions(source, insertions), #insertions, nil
end

v10.decodeVMConstant = function(value, seed, depth, packedData, packedOffsets, packedKey)
    depth = depth or 0; if depth > 8 then return nil end
    if native.type(value) ~= "table" then return value end
    if native.rawget(value, 1) == 0 and native.type(native.rawget(value, 2)) == "number" and (native.type(native.rawget(value, 3)) == "number" or native.type(native.rawget(value, 3)) == "string") and native.type(packedData) == "string" and native.type(packedOffsets) == "table" and native.type(packedKey) == "string" then
        local index = native.rawget(value, 2); local range = native.rawget(packedOffsets, index)
        if native.type(range) ~= "table" then return nil end; local start, length = native.rawget(range, 1), native.rawget(range, 2)
        if native.type(start) ~= "number" or native.type(length) ~= "number" or start < 1 or length < 0 or length > 4096 or start + length - 1 > #packedData then return nil end
        local key = packedKey .. ":" .. tostring(native.rawget(value, 3)); local out = {}
        for i = 1, length do out[i] = string.char(bit32.bxor(string.byte(packedData, start + i - 1), string.byte(key, ((i - 1) % #key) + 1))) end
        return table.concat(out)
    end
    if native.rawget(value, 1) ~= 97 or native.type(native.rawget(value, 2)) ~= "string" or native.type(native.rawget(value, 3)) ~= "number" or native.type(seed) ~= "number" then return nil end
    local data, g = native.rawget(value, 2), native.rawget(value, 3); if #data > 4096 then return nil end
    local key = string.format("%.0f", ((g * 7919) % 2147483629 + seed) % 2147483629); local out = {}
    for i = 1, #data do out[i] = string.char(bit32.bxor(string.byte(data, i), string.byte(key, ((i - 1) % #key) + 1))) end
    local clear, pos = table.concat(out), 1; local diagnostic = { marker = 97, seed = seed, key = key, tag = string.byte(clear, 1), bytes = #clear }
    local function byte() local b = string.byte(clear, pos); pos += 1; return b end
    local function var() local n, m = 0, 1; for _ = 1, 6 do local b = byte(); if not b then return nil end; n += (b % 128) * m; if b < 128 then return n end; m *= 128 end; return nil end
    local function take(n) diagnostic.length = n; if not n or n < 0 or n > #clear - pos + 1 then return nil end; local text = string.sub(clear, pos, pos + n - 1); pos += n; return text end
    local function read(level)
        if level > 8 then return nil end; local tag = byte(); if tag == 99 then return nil elseif tag == 24 then return false elseif tag == 171 then return true elseif tag == 71 then local text = take(var()); return text and tonumber(text) or nil elseif tag == 50 then return take(var()) elseif tag == 93 then local count = var(); if not count or count > 64 then return nil end; local list = {}; for i = 1, count do list[i] = read(level + 1) end; local maps = var(); if not maps or maps > 64 then return nil end; for _ = 1, maps do local key = read(level + 1); local item = read(level + 1); if key ~= nil then list[key] = item end end; return list end; return nil
    end
    local decoded = read(0); diagnostic.position = pos; diagnostic.resultType = native.type(decoded)
    if pos ~= #clear + 1 then return nil, diagnostic end
    if native.type(decoded) == "table" then
        local marker = native.rawget(decoded, 1); diagnostic.nestedMarker = (native.type(marker) == "number" or native.type(marker) == "string") and marker or nil; diagnostic.nestedSecondType = native.type(native.rawget(decoded, 2)); diagnostic.nestedThirdType = native.type(native.rawget(decoded, 3))
        local value, nested = v10.decodeVMConstant(decoded, seed, depth + 1, packedData, packedOffsets, packedKey); if value ~= nil then return value, nested or diagnostic end; return nil, nested or diagnostic
    end
    return decoded, diagnostic
end

v10.vmStackValue = function(value)
    local kind = native.type(value)
    if value == nil then return nil elseif kind == "string" then return clip(value, 256) elseif kind == "number" or kind == "boolean" then return value elseif kind == "function" then return functionDescriptor(value) or "function" else return kind end
end

v10.vmRecord = function(ctx, tag, pc, instruction, array, owner, seed, stack, top, pending1, pending2, pendingCount, packedData, packedOffsets, packedKey)
    if not ctx or native.type(pc) ~= "number" then return end
    ctx.vmArrayIds = ctx.vmArrayIds or setmetatable({}, { __mode = "k" }); local arrayId = nil
    if native.type(array) == "table" then arrayId = ctx.vmArrayIds[array]; if not arrayId then ctx.vmArrayNext = (ctx.vmArrayNext or 0) + 1; arrayId = ctx.vmArrayNext; ctx.vmArrayIds[array] = arrayId end end
    local owner16 = nil; if native.type(owner) == "table" then local value = native.rawget(owner, 16); if native.type(value) == "number" then owner16 = value end end
    local key = tag .. (arrayId and ("#" .. tostring(arrayId)) or "")
    ctx.vmStates = ctx.vmStates or {}; local state = ctx.vmStates[key]
    if not state then
        state = { tag = tag, arrayId = arrayId, ownerField16 = owner16, seed = seed, packedAvailable = native.type(packedData) == "string" and native.type(packedOffsets) == "table" and native.type(packedKey) == "string", steps = 0, unique = {}, uniqueCount = 0, minPc = pc, maxPc = pc, recent = {}, samples = 0, constants = {}, constantDiagnostics = {} }; ctx.vmStates[key] = state
        if native.type(owner) == "table" and native.type(seed) == "number" then
            local constants = native.rawget(owner, 10)
            if native.type(constants) == "table" then for i = 1, math.min(#constants, 1024) do
                local raw = native.rawget(constants, i); local value, diagnostic = v10.decodeVMConstant(raw, seed, 0, packedData, packedOffsets, packedKey)
                if native.type(value) == "string" and #value <= 512 and printable(value) or native.type(value) == "number" or native.type(value) == "boolean" then table.insert(state.constants, { index = i, value = value })
                elseif #state.constantDiagnostics < 3 and (diagnostic or native.type(raw) == "table") then
                    diagnostic = diagnostic or {}; diagnostic.index = i; diagnostic.seed = diagnostic.seed or seed; diagnostic.rawType = native.type(raw); diagnostic.rawMarker = native.type(raw) == "table" and native.rawget(raw, 1) or nil; diagnostic.rawSecondType = native.type(raw) == "table" and native.type(native.rawget(raw, 2)) or nil; diagnostic.rawSecondBytes = native.type(raw) == "table" and native.type(native.rawget(raw, 2)) == "string" and #native.rawget(raw, 2) or nil; diagnostic.rawThird = native.type(raw) == "table" and (native.type(native.rawget(raw, 3)) == "number" or native.type(native.rawget(raw, 3)) == "string") and native.rawget(raw, 3) or nil; diagnostic.printable = native.type(value) == "string" and printable(value) or false; if diagnostic.rawMarker == 97 and native.type(diagnostic.rawThird) == "number" and native.type(native.rawget(raw, 2)) == "string" then local key = string.format("%.0f", ((diagnostic.rawThird * 7919) % 2147483629 + seed) % 2147483629); diagnostic.key = key; diagnostic.firstByte = bit32.bxor(string.byte(native.rawget(raw, 2), 1), string.byte(key, 1)); diagnostic.secondByte = bit32.bxor(string.byte(native.rawget(raw, 2), 2), string.byte(key, 2)) end; table.insert(state.constantDiagnostics, diagnostic)
                end
            end end
            if #state.constants > 0 then emit(ctx, "vm.constants", { tag = tag, arrayId = arrayId, ownerField16 = owner16, count = #state.constants, constants = state.constants }) end
        end
    end
    state.steps += 1; state.minPc = math.min(state.minPc, pc); state.maxPc = math.max(state.maxPc, pc)
    if not state.unique[pc] and state.uniqueCount < 4096 then state.unique[pc] = true; state.uniqueCount += 1 end
    local item = { tag = tag, arrayId = arrayId, ownerField16 = owner16, pc = pc, step = state.steps }
    if native.type(stack) == "table" and native.type(top) == "number" then
        local values = {}; for i = math.max(1, top - 7), top do local value = native.rawget(stack, i); if i == top and pendingCount == 1 or i == top and pendingCount == 2 then value = pending1 elseif i == top - 1 and pendingCount == 2 then value = pending2 end; values[#values + 1] = v10.vmStackValue(value) or "nil" end
        item.stack = values; item.stackTop = top
    end
    if native.type(instruction) == "table" then
        item.op = native.rawget(instruction, 1); if native.type(item.op) == "string" then item.op = clip(item.op, 256) elseif native.type(item.op) ~= "number" then item.op = nil end
        local operands = {}; for i = 2, math.min(8, #instruction) do local value = native.rawget(instruction, i); if native.type(value) == "string" then operands[#operands + 1] = clip(value, 256) elseif native.type(value) == "number" or native.type(value) == "boolean" then operands[#operands + 1] = value elseif value == nil then operands[#operands + 1] = false else operands[#operands + 1] = native.type(value) end end; item.operands = operands
    elseif native.type(instruction) == "number" or native.type(instruction) == "string" then item.op = native.type(instruction) == "string" and clip(instruction, 256) or instruction end
    state.recent[#state.recent + 1] = item; if #state.recent > 96 then table.remove(state.recent, 1) end
    ctx.vmTrace = ctx.vmTrace or {}; ctx.vmTrace[#ctx.vmTrace + 1] = item; if #ctx.vmTrace > 96 then table.remove(ctx.vmTrace, 1) end
    if state.steps == 1 or state.steps % 256 == 0 then
        if state.samples < 32 then state.samples += 1; emit(ctx, "vm.trace", { tag = tag, arrayId = arrayId, ownerField16 = owner16, step = state.steps, pc = pc, op = item.op, operands = item.operands, stack = item.stack, stackTop = item.stackTop, sample = true }) end
    end
end

v8.instrumentNamecalls = function(source, mode)
    if mode == false or mode == "off" then return source, 0, nil end
    if mode ~= true and mode ~= "on" and not string.find(source, "newproxy", 1, true) and not string.find(source, "getnamecallmethod", 1, true) and not string.find(source, "__namecall", 1, true) then return source, 0, nil end
    if string.find(source, v8.namecallGlobal, 1, true) or string.find(source, v8.namecallReceiver, 1, true) then return source, 0, "reserved namecall identifier exists in target" end
    local tokens = lex(source); local pairs, stack = {}, {}
    for i, token in ipairs(tokens) do local text = token.text; if text == "(" or text == "[" or text == "{" then table.insert(stack, { text = text, index = i }) elseif text == ")" or text == "]" or text == "}" then local top = stack[#stack]; if top and ({ [")"] = "(", ["]"] = "[", ["}"] = "{" })[text] == top.text then table.remove(stack); pairs[top.index] = i; pairs[i] = top.index end end end
    local keywords = { ["and"] = true, ["or"] = true, ["not"] = true, ["if"] = true, ["then"] = true, ["else"] = true, ["elseif"] = true, ["for"] = true, ["in"] = true, ["while"] = true, ["do"] = true, ["end"] = true, ["function"] = true, ["local"] = true, ["return"] = true, ["break"] = true, ["continue"] = true, ["repeat"] = true, ["until"] = true, ["true"] = true, ["false"] = true, ["nil"] = true }
    local function token(i) return tokens[i] and tokens[i].text end
    local function receiver(i)
        local current = i
        while current >= 1 do
            local value = token(current)
            if tokens[current].kind == "id" and not keywords[value] then
                if token(current - 1) == "." then current -= 2 elseif token(current - 1) == ":" then current -= 2 else return current end
            elseif value == ")" or value == "]" then
                local opening = pairs[current]; if not opening then return nil end
                local previous = token(opening - 1)
                if previous == "." or previous == ":" then current = opening - 2
                elseif previous and (tokens[opening - 1].kind == "id" and not keywords[previous] or previous == ")" or previous == "]") then current = opening - 1
                else return opening end
            else return nil end
        end
        return nil
    end
    local insertions, count = {}, 0
    for i, t in ipairs(tokens) do
        if t.text == ":" and tokens[i + 1] and tokens[i + 1].kind == "id" and token(i + 2) == "(" and pairs[i + 2] then
            local start = receiver(i - 1); local ending = pairs[i + 2]
            if start and token(start - 1) ~= "function" then
                local vararg = false
                for j = i + 3, ending - 1 do if token(j) == "." and token(j + 1) == "." and token(j + 2) == "." then vararg = true; break end end
                if not vararg then
                    local span = ending - start
                    local quoted = string.format("%q", tokens[i + 1].text)
                    table.insert(insertions, { pos = tokens[start].offset, text = " " .. v8.namecallGlobal .. "(" .. quoted .. ",(", order = 1000000 - span })
                    table.insert(insertions, { pos = t.offset, text = "),function(" .. v8.namecallReceiver .. ") return " .. v8.namecallReceiver, order = 2 })
                    table.insert(insertions, { pos = tokens[ending].endOffset, text = " end)", order = 0 })
                    count += 1
                end
            end
        end
    end
    if count == 0 then return source, 0, nil end
    return v8.applyInsertions(source, insertions), count, nil
end

-- Generic static protection/data tooling. This block never evaluates target code.
local staticTools = (function()
    local M = {}
    local function clampInt(value, fallback, minimum, maximum)
        if native.type(value) ~= "number" or value ~= value or value <= 0 then return fallback end
        return math.floor(math.clamp(value, minimum, maximum))
    end
    function M.limits(options)
        return { depth = options.decodeDepth or 16, nodes = clampInt(options.decodeNodes, 64, 1, 4096), totalBytes = clampInt(options.decodeTotalBytes, 16 * 1024 * 1024, 1, 64 * 1024 * 1024), outputBytes = clampInt(options.decodeOutputBytes, 4 * 1024 * 1024, 1, 64 * 1024 * 1024), literalBytes = options.decodeBytes or 0 }
    end
    function M.reset(options)
        options._seenDecoded = {}; options._pipeline = {}; options._artifacts = {}; options._artifactHashes = {}; options._scanResults = {}; options._evidenceIndexes = {}; options._xorApplied = {}; options._logicValues = {}; options._decodeBudget = { bytes = 0, nodes = 0, limited = false }
    end
    function M.artifact(options, id, parent, kind, value, line, offset, depth, format)
        local hash = sha256(value); local existing = options._artifactHashes[hash]
        if existing then return existing, true end
        local binary = not printable(value)
        local item = { id = id, parent = parent, kind = kind, bytes = #value, sha256 = hash, line = line, offset = offset, depth = depth, binary = binary, preview = not binary and clip(value, 160) or nil, format = format }
        options._artifactHashes[hash] = item; table.insert(options._artifacts, item); return item, false
    end
    function M.edge(options, edge)
        if #options._pipeline >= M.limits(options).nodes * 4 then if options._decodeBudget then options._decodeBudget.limited = true end; return end
        edge.id = "edge-" .. tostring(#options._pipeline + 1); edge.executed = false; table.insert(options._pipeline, edge)
    end
    function M.evidence(result, options, kind, name, line, offset, detail, category, confidence, verification)
        local index = options._evidenceIndexes[result]
        if not index then index = {}; options._evidenceIndexes[result] = index end
        local key = kind .. ":" .. name; local entry = index[key]
        if entry then
            entry.occurrences += 1
            if #entry.locations < 8 then local duplicate = false; for _, loc in ipairs(entry.locations) do if loc.line == line and loc.offset == offset then duplicate = true; break end end; if not duplicate then table.insert(entry.locations, { line = line, offset = offset }) end end
            return entry
        end
        if options.maxScan and options.maxScan > 0 and #result.evidence >= options.maxScan then return nil end
        entry = { kind = kind, name = name, category = category or "other", confidence = confidence or "heuristic", verification = verification or "unverified", scope = "static", sourceHash = result.source.sha256, node = result.nodeId or "root", depth = result.depth or 0, line = line or 1, offset = offset or 1, detail = detail, occurrences = 1, locations = { { line = line or 1, offset = offset or 1 } } }
        index[key] = entry; table.insert(result.evidence, entry); return entry
    end
    function M.summarize(result)
        local categories, kinds, unknown = {}, {}, {}
        for _, entry in ipairs(result.evidence) do categories[entry.category] = (categories[entry.category] or 0) + 1; kinds[entry.kind] = (kinds[entry.kind] or 0) + 1; if entry.category == "unknown" then table.insert(unknown, entry.name) end end
        result.protection = { categories = categories, kinds = kinds, unknown = unknown, note = "static indicators and transformations only; not proof of vendor, algorithm, execution, or evasion" }
    end
    function M.mergeEvidence(root, options)
        for index = 2, #options._scanResults do
            local nested = options._scanResults[index]
            for _, entry in ipairs(nested.evidence) do
                if not options.maxScan or options.maxScan == 0 or #root.evidence < options.maxScan then
                    local copy = {}; for k, v in native.pairs(entry) do copy[k] = v end; table.insert(root.evidence, copy)
                end
            end
        end
    end
    local function le(text, position, size)
        local value = 0
        for i = 0, size - 1 do local b = string.byte(text, position + i); if not b then return nil end; if i > 5 and b > 0 then return math.huge end; value += b * (256 ^ i) end
        return value
    end
    local function pack32(value)
        local out = {}; for i = 0, 3 do out[i + 1] = string.char(math.floor(value / (256 ^ i)) % 256) end; return table.concat(out)
    end
    local function zstdInfo(text)
        local first = string.byte(text, 1); local standard = string.sub(text, 1, 4) == "\40\181\47\253"; local skippable = first and first >= 80 and first <= 95 and string.sub(text, 2, 4) == "\42\77\24"
        if #text < 6 or not (standard or skippable) then return nil end
        local pos, total, upper, frames, dictionary, checksum = 1, 0, 0, 0, nil, false
        local known, chunks = true, {}
        while pos <= #text do
            local magic = string.sub(text, pos, pos + 3)
            if magic == "\40\181\47\253" then
                local descriptor = string.byte(text, pos + 4); if not descriptor or bit32.band(descriptor, 8) ~= 0 then return { known = false, upper = nil, frames = frames } end
                local single = bit32.band(descriptor, 32) ~= 0; local fcsFlag = bit32.rshift(descriptor, 6); local dictFlag = bit32.band(descriptor, 3)
                local dictSize = ({ [0] = 0, [1] = 1, [2] = 2, [3] = 4 })[dictFlag]
                local at = pos + 5; if not single then at += 1 end
                if dictSize > 0 then dictionary = le(text, at, dictSize); if dictionary ~= 0 then return { known = false, upper = nil, frames = frames, dictionary = dictionary } end; at += dictSize end
                local fcsSize = fcsFlag == 0 and (single and 1 or 0) or fcsFlag == 1 and 2 or fcsFlag == 2 and 4 or 8
                local size = nil
                if fcsSize > 0 then size = le(text, at, fcsSize); if size == nil then return { known = false, upper = nil, frames = frames } end; if fcsFlag == 1 then size += 256 end; at += fcsSize end
                if at > #text then return { known = false, upper = nil, frames = frames } end
                local frameUpper, last = 0, false
                while at + 2 <= #text do
                    local header = le(text, at, 3); last = bit32.band(header, 1) ~= 0; local kind = bit32.band(bit32.rshift(header, 1), 3); local blockSize = bit32.rshift(header, 3)
                    if kind == 3 then return { known = false, upper = nil, frames = frames } end
                    if kind == 0 or kind == 1 then frameUpper += blockSize else frameUpper += 128 * 1024 end
                    local stored = kind == 1 and 1 or blockSize; at += 3 + stored
                    if at > #text + 1 then return { known = false, upper = nil, frames = frames } end
                    if last then break end
                end
                if not last then return { known = false, upper = nil, frames = frames } end
                if bit32.band(descriptor, 4) ~= 0 then checksum = true; at += 4 end
                if at > #text + 1 then return { known = false, upper = nil, frames = frames } end
                if size ~= nil then total += size; frameUpper = size else known = false end
                upper += frameUpper; frames += 1; table.insert(chunks, { start = pos, ending = at - 1 }); pos = at
            elseif string.byte(magic, 1) and string.byte(magic, 1) >= 80 and string.byte(magic, 1) <= 95 and string.sub(magic, 2, 4) == "\42\77\24" then
                local size = le(text, pos + 4, 4); if size == nil or pos + 8 + size > #text + 1 then return { known = false, upper = nil, frames = frames } end; pos += 8 + size
            else return { known = false, upper = nil, frames = frames, trailing = true } end
        end
        return { known = known, size = known and total or nil, upper = upper, frames = frames, dictionary = dictionary, checksum = checksum, chunks = chunks }
    end
    function M.magic(text)
        local a, b, c, d = string.byte(text, 1, 4)
        if a == 40 and b == 181 and c == 47 and d == 253 then local info = zstdInfo(text); return "zstd", "Zstandard frame magic", info and info.size, info end
        if a and a >= 80 and a <= 95 and b == 42 and c == 77 and d == 24 then local info = zstdInfo(text); if info and info.frames > 0 then return "zstd", "Zstandard skippable prefix plus frame", info.size, info end; return "zstd-skippable", "Zstandard skippable frame", nil, { skippable = true, unsupported = true } end
        if a == 31 and b == 139 and c == 8 then local size = #text >= 18 and le(text, #text - 3, 4) or nil; return "gzip", "gzip header", size, { trailerSize = size } end
        if a and bit32.band(a, 15) == 8 and bit32.rshift(a, 4) <= 7 and b and (a * 256 + b) % 31 == 0 then return "zlib", "zlib header (CMF/FLG)", nil, {} end
        if a == 4 and b == 34 and c == 77 and d == 24 then return "lz4", "LZ4 frame magic", nil, { standard = true } end
        if #text >= 8 and string.sub(text, 5, 8) == "\4\34\77\24" then local size = le(text, 1, 4); if size and size <= 64 * 1024 * 1024 then return "lz4", "Lune size-prefixed LZ4 frame", size, { prefixed = true } end end
        if a == 2 and b == 33 and c == 76 and d == 24 then return "lz4-legacy", "legacy LZ4 frame magic", nil, { unsupported = true } end
        if a == 80 and b == 75 and ((c == 3 and d == 4) or (c == 5 and d == 6) or (c == 7 and d == 8)) then return "zip", "ZIP archive signature", nil, { unsupported = true } end
        if a == 253 and b == 55 and c == 122 and d == 88 and string.byte(text, 5) == 90 and string.byte(text, 6) == 0 then return "xz", "XZ stream signature", nil, { unsupported = true } end
        if a == 66 and b == 90 and c == 104 and d and d >= 49 and d <= 57 then return "bzip2", "bzip2 signature", nil, { unsupported = true } end
        if a == 55 and b == 122 and c == 188 and d == 175 and string.byte(text, 5) == 39 and string.byte(text, 6) == 28 then return "7z", "7-Zip signature", nil, { unsupported = true } end
        if a == 27 and b == 76 and c == 117 and d == 97 then return "lua-bytecode", "Lua 5 bytecode signature", nil, { unsupported = true } end
        if a == 27 and b == 76 and c == 74 then return "luajit-bytecode", "LuaJIT bytecode signature", nil, { unsupported = true } end
        if #text >= 8 and a and a <= 16 and b and b <= 8 and c == 0 and d == 0 and string.byte(text, 5) == 1 then return "possible-luau-bytecode", "possible Luau bytecode header; not verified", nil, { unsupported = true } end
        return nil
    end

    local function lz4Frame(text, limit)
        local pos, chunks, history, total = 1, {}, "", 0
        local function append(value)
            if #value > limit - total then error("LZ4 output exceeds configured limit", 2) end
            total += #value; table.insert(chunks, value)
            if #value >= 65536 then history = string.sub(value, -65536) else history = string.sub(history .. value, -65536) end
        end
        local function length(base, at)
            if base ~= 15 then return base, at end
            while true do local b = string.byte(text, at); if b == nil then error("truncated LZ4 length", 2) end; at += 1; base += b; if b ~= 255 then return base, at end end
        end
        local function block(data, at, size)
            local ending = at + size - 1; local cursor = at
            while cursor <= ending do
                local token = string.byte(data, cursor); cursor += 1; local literal; literal, cursor = length(bit32.rshift(token, 4), cursor)
                if cursor + literal - 1 > ending then error("invalid LZ4 literal length", 2) end
                if literal > 0 then append(string.sub(data, cursor, cursor + literal - 1)); cursor += literal end
                if cursor > ending then break end
                local low, high = string.byte(data, cursor), string.byte(data, cursor + 1); if not low or not high then error("truncated LZ4 offset", 2) end; cursor += 2
                local offset = low + high * 256; if offset == 0 or offset > #history then error("invalid LZ4 offset or external dictionary", 2) end
                local match; match, cursor = length(bit32.band(token, 15), cursor); match += 4
                if match > limit - total then error("LZ4 output exceeds configured limit", 2) end
                local pattern = string.sub(history, -offset); local repeats = math.floor(match / #pattern); local tail = match % #pattern
                append(string.rep(pattern, repeats) .. (tail > 0 and string.sub(pattern, 1, tail) or ""))
            end
            if cursor > ending + 1 then error("invalid LZ4 block boundary", 2) end
        end
        local frameCount, checksums = 0, false
        while pos <= #text do
            if string.sub(text, pos, pos + 3) ~= "\4\34\77\24" then if frameCount == 0 then error("invalid LZ4 frame magic", 2) else break end end
            local flags, bd = string.byte(text, pos + 4), string.byte(text, pos + 5); if not flags or not bd or bit32.band(flags, 192) ~= 64 or bit32.band(flags, 1) ~= 0 then error("unsupported LZ4 frame flags or dictionary", 2) end
            if bit32.band(flags, 2) ~= 0 then error("reserved LZ4 frame flag", 2) end
            local sizeFlag = bit32.band(flags, 8) ~= 0; local blockChecksum = bit32.band(flags, 16) ~= 0; local contentChecksum = bit32.band(flags, 4) ~= 0; local independent = bit32.band(flags, 32) ~= 0
            local blockIndex = bit32.band(bit32.rshift(bd, 4), 7); local maximum = ({ [4] = 65536, [5] = 262144, [6] = 1048576, [7] = 4194304 })[blockIndex]; if not maximum then error("invalid LZ4 block size", 2) end
            pos += 7; if sizeFlag then local size = le(text, pos, 8); if size and size > limit then error("LZ4 declared output exceeds configured limit", 2) end; pos += 8 end
            if pos > #text + 1 then error("truncated LZ4 frame header", 2) end
            if independent then history = "" end
            while pos + 3 <= #text do
                local header = le(text, pos, 4); pos += 4; if header == 0 then break end
                local uncompressed = header >= 2147483648; local size = uncompressed and header - 2147483648 or header
                if size > maximum or pos + size - 1 > #text then error("invalid LZ4 block length", 2) end
                if uncompressed then append(string.sub(text, pos, pos + size - 1)) else block(text, pos, size) end
                pos += size; if blockChecksum then pos += 4; checksums = true end
            end
            if contentChecksum then pos += 4; checksums = true end
            frameCount += 1
        end
        if frameCount == 0 then error("no LZ4 frame", 2) end
        return table.concat(chunks), checksums
    end
    function M.decompress(format, text, limit, info)
        if format == "lz4" then
            if info and info.prefixed then local size = le(text, 1, 4); if size > limit then return nil, "declared output exceeds configured limit", "limit" end; local ok, value = native.pcall(serde.decompress, "lz4", text); if ok then return value, nil, "success" end; return nil, safeString(value, 240), "unsupported" end
            local ok, value, checksums = native.pcall(lz4Frame, text, limit); if ok then return value, checksums and "LZ4 checksums not verified" or nil, "success" end; return nil, safeString(value, 240), string.find(safeString(value), "limit", 1, true) and "limit" or "unsupported"
        end
        if format == "zstd" then
            if not info or not info.upper then return nil, "Zstandard frame boundary/size could not be verified; not decompressed", "unsupported" end
            if info.dictionary and info.dictionary ~= 0 then return nil, "Zstandard dictionary is not available", "unsupported" end
            if info.upper > limit then return nil, "Zstandard declared/upper output exceeds configured limit", "limit" end
            local out, total = {}, 0
            if info.chunks and #info.chunks > 0 then
                for _, chunk in ipairs(info.chunks) do
                    local ok, value = native.pcall(serde.decompress, "zstd", string.sub(text, chunk.start, chunk.ending)); if not ok then return nil, safeString(value, 240), "unsupported" end
                    total += #value; if total > limit then return nil, "Zstandard output exceeds configured limit", "limit" end; table.insert(out, value)
                end
                return table.concat(out), nil, "success"
            end
            local ok, value = native.pcall(serde.decompress, "zstd", text); if ok then return value, nil, "success" end; return nil, safeString(value, 240), "unsupported"
        end
        if format == "gzip" or format == "zlib" then
            if #text * 1100 + 64 > limit then return nil, "DEFLATE expansion cannot be bounded within configured output limit", "limit" end
            local ok, value = native.pcall(serde.decompress, format, text); if ok then return value, nil, "success" end; return nil, safeString(value, 240), "unsupported"
        end
        return nil, "format recognized but static decompression is unsupported; no dictionary or safe size available", "unsupported"
    end

    function M.profile(text)
        local sample = math.min(#text, 65536); local frequencies, unique, visible = {}, 0, 0
        for i = 1, sample do local b = string.byte(text, i); if not frequencies[b] then unique += 1; frequencies[b] = 0 end; frequencies[b] += 1; if b == 9 or b == 10 or b == 13 or b >= 32 and b <= 126 or b >= 128 then visible += 1 end end
        local entropy = 0; for _, n in native.pairs(frequencies) do local p = n / sample; entropy -= p * math.log(p, 2) end
        return { bytes = #text, sampleBytes = sample, uniqueBytes = unique, entropy = math.floor(entropy * 1000 + 0.5) / 1000, printableRatio = math.floor(visible / sample * 1000 + 0.5) / 1000 }
    end
    function M.alphabet(text, hint)
        if #text < 16 or #text > 128 or string.find(text, "%s") then return nil end
        local seen, unique = {}, 0; for i = 1, #text do local b = string.byte(text, i); if not seen[b] then seen[b] = true; unique += 1 end end
        if unique ~= #text then return nil end
        local hex = "0123456789abcdefABCDEF"; if #text == 16 and not string.find(text, "[^0-9a-fA-F]") then return "hex-alphabet" end
        if #text == 64 and not string.find(text, "[^A-Za-z0-9+/]") then return "base64-alphabet" end
        if #text == 64 and not string.find(text, "[^A-Za-z0-9_-]") then return "base64url-alphabet" end
        if #text == 85 and not string.find(text, "[^!-u]") then return "ascii85-alphabet" end
        if hint and hint.alphabet then return "custom-alphabet" end
        if #text >= 32 and string.find(text, "%a") and string.find(text, "%d") and string.find(text, "[^%w]") then return "possible-custom-alphabet" end
        return nil
    end
    local function base32Decode(text)
        local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"; local values = {}; for i = 1, #alphabet do values[string.sub(alphabet, i, i)] = i - 1 end
        local normalized = string.upper(string.gsub(text, "%s", "")); local body = string.gsub(normalized, "=", "")
        if #body == 0 or #body % 8 == 1 or #body % 8 == 3 or #body % 8 == 6 or string.find(body, "[^A-Z2-7]") then error("invalid base32", 2) end
        if string.find(normalized, "=", 1, true) and (#normalized % 8 ~= 0 or string.find(normalized, "=[^=]")) then error("invalid base32 padding", 2) end
        local acc, bits, out = 0, 0, {}; for i = 1, #body do acc = bit32.bor(bit32.lshift(acc, 5), values[string.sub(body, i, i)]); bits += 5; if bits >= 8 then bits -= 8; table.insert(out, string.char(bit32.band(bit32.rshift(acc, bits), 255))); acc = bit32.band(acc, bit32.lshift(1, bits) - 1) end end
        return table.concat(out)
    end
    local function ascii85Decode(text)
        local wrapped = string.sub(text, 1, 2) == "<~" and string.sub(text, -2) == "~>"
        if wrapped then text = string.sub(text, 3, -3) end
        text = string.gsub(text, "%s", ""); local out, group, count = {}, 0, 0
        local function emit(n, bytes) for i = 1, bytes do table.insert(out, string.char(math.floor(n / (256 ^ (4 - i))) % 256)) end end
        for i = 1, #text do
            local b = string.byte(text, i)
            if b == 122 and count == 0 then emit(0, 4)
            elseif b == 121 and count == 0 then emit(0x20202020, 4)
            elseif b >= 33 and b <= 117 then group = group * 85 + b - 33; count += 1; if count == 5 then if group > 4294967295 then error("ASCII85 overflow", 2) end; emit(group, 4); group, count = 0, 0 end
            else error("invalid ASCII85", 2) end
        end
        if count == 1 then error("invalid ASCII85 final group", 2) elseif count > 1 then for _ = count + 1, 5 do group = group * 85 + 84 end; if group > 4294967295 then error("ASCII85 overflow", 2) end; emit(group, count - 1) end
        return table.concat(out)
    end
    local function canonicalBase64(value, text)
        local encoded = string.gsub(base64Encode(value), "=", ""); local normalized = string.gsub(string.gsub(text, "=", ""), "-", "+"); normalized = string.gsub(normalized, "_", "/"); return encoded == normalized
    end
    function M.candidate(text, hint)
        if native.type(text) ~= "string" or #text < 4 then return nil end
        hint = hint or {}; local normalized = string.gsub(text, "%s", ""); local alphabet = M.alphabet(text, hint)
        if #normalized >= 8 and #normalized % 2 == 0 and not string.find(normalized, "[^0-9a-fA-F]") and alphabet ~= "hex-alphabet" then
            local ok, value = native.pcall(hexDecode, normalized)
            if ok and (hint.hex or printable(value) or M.magic(value) or #normalized >= 16) then return "hex", value, not printable(value), hint.hex and "observed" or "heuristic", hint.hex and "explicit hex API" or "hex alphabet; not proof of encryption" end
        end
        if #normalized >= 8 and #normalized % 4 ~= 1 and not string.find(normalized, "[^A-Za-z0-9+/_=-]") and (not alphabet or hint.base64) then
            local padding = string.find(normalized, "=", 1, true) ~= nil; local special = string.find(normalized, "[+/_-]") ~= nil
            local prefix = string.sub(normalized, 1, math.min(#normalized, 64)); if #prefix % 4 == 1 then prefix = string.sub(prefix, 1, #prefix - 1) end
            local prefixOK, prefixValue = native.pcall(base64Decode, prefix); local prefixText = prefixOK and printable(prefixValue)
            if hint.base64 or padding or special or prefixText or #normalized >= 128 then
                local ok, value = native.pcall(base64Decode, normalized)
                if ok and canonicalBase64(value, normalized) and (hint.base64 or padding or special or printable(value) or M.magic(value) or #normalized >= 128) then
                    local confidence = (hint.base64 or printable(value) or M.magic(value) or (#normalized >= 16 and (padding or special))) and "observed" or "heuristic"
                    return "base64", value, not printable(value), confidence, hint.base64 and "explicit base64 API" or "base64 alphabet/canonical padding; not proof of encryption"
                end
            end
        end
        if (#normalized >= 8 and (hint.base32 or string.find(normalized, "=", 1, true)) and not string.find(normalized, "[^A-Za-z2-7=]")) then
            local ok, value = native.pcall(base32Decode, normalized); if ok and (hint.base32 or printable(value) or M.magic(value)) then return "base32", value, not printable(value), hint.base32 and "observed" or "heuristic", "base32 alphabet; not proof of encryption" end
        end
        if (hint.ascii85 or (string.sub(text, 1, 2) == "<~" and string.sub(text, -2) == "~>")) and #normalized >= 8 then
            local ok, value = native.pcall(ascii85Decode, text); if ok then return "ascii85", value, not printable(value), "observed", "ASCII85 wrapper or explicit API" end
        end
        local _, escapes = string.gsub(text, "%%[0-9a-fA-F][0-9a-fA-F]", "")
        if (escapes >= 2 and (escapes * 3 / #text >= 0.1 or hint.percent)) or (escapes == 1 and (hint.percent or (#text <= 64 and 3 / #text >= 0.1))) then
            local value = string.gsub(text, "%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
            if value ~= text then return "percent", value, not printable(value), hint.percent and "observed" or "heuristic", "percent-encoded bytes; not proof of encryption" end
        end
        return nil
    end
    function M.xor(text, key)
        if #key == 0 then return nil end
        local out = {}; for i = 1, #text do out[i] = string.char(bit32.bxor(string.byte(text, i), string.byte(key, (i - 1) % #key + 1))) end; return table.concat(out)
    end
    local libraries = { string = true, bit32 = true, bit = true, table = true, buffer = true, math = true, debug = true, os = true, coroutine = true, crypt = true, base64 = true, hex = true, utf8 = true }
    function M.qualified(tokens, i, aliases)
        local token = tokens[i]; if not token or token.kind ~= "id" then return nil end
        local previous, owner = tokens[i - 1], tokens[i - 2]
        if previous and (previous.text == "." or previous.text == ":") and owner and owner.kind == "id" then
            local canonical = aliases[owner.text] or owner.text; if libraries[canonical] then canonical = canonical end
            return canonical .. "." .. token.text
        end
        if aliases[token.text] and (tokens[i + 1] and (tokens[i + 1].text == "(" or tokens[i + 1].kind == "string")) then return aliases[token.text] end
        return token.text
    end
    local function pathAt(tokens, i, aliases)
        local t = tokens[i]; if not t or t.kind ~= "id" then return nil end
        if tokens[i + 1] and (tokens[i + 1].text == "." or tokens[i + 1].text == ":") and tokens[i + 2] and tokens[i + 2].kind == "id" then
            local owner = aliases[t.text] or t.text; if libraries[owner] then return owner .. "." .. tokens[i + 2].text, i + 3 end
        end
        if libraries[t.text] then return t.text, i + 1 end
        if aliases[t.text] then return aliases[t.text], i + 1 end
        return nil
    end
    function M.aliases(tokens)
        local aliases, entries = {}, {}
        for i, token in ipairs(tokens) do
            if token.kind == "id" and token.text == "local" then
                local names, j = {}, i + 1
                while tokens[j] and tokens[j].kind == "id" and tokens[j].text ~= "function" do table.insert(names, tokens[j].text); j += 1; if tokens[j] and tokens[j].text == "," then j += 1 else break end end
                if #names > 0 and tokens[j] and tokens[j].text == "=" then
                    j += 1; local depth = 0
                    for _, name in ipairs(names) do
                        local path, ending = pathAt(tokens, j, aliases)
                        if path and ending and not (tokens[ending] and (tokens[ending].text == "(" or tokens[ending].text == "[" or tokens[ending].text == "." or tokens[ending].text == ":" or tokens[ending].text == "or" or tokens[ending].text == "and" or tokens[ending].text == "+" or tokens[ending].text == "-")) then aliases[name] = path; table.insert(entries, { name = name, path = path, line = token.line, offset = token.offset }) end
                        if not ending then ending = j end
                        local cursor = ending
                        while tokens[cursor] and cursor < j + 64 do
                            local text = tokens[cursor].text
                            if text == "(" or text == "[" or text == "{" then depth += 1 elseif text == ")" or text == "]" or text == "}" then if depth > 0 then depth -= 1 end end
                            if depth == 0 and (text == "," or text == ";" or text == "local" or text == "return" or text == "end") then break end
                            if depth == 0 and tokens[cursor].line > token.line and (text == "local" or text == "return" or text == "end") then break end
                            cursor += 1
                        end
                        if tokens[cursor] and tokens[cursor].text == "," then j = cursor + 1 else break end
                    end
                end
            elseif token.kind == "id" and tokens[i + 1] and tokens[i + 1].text == "=" then
                local path, ending = pathAt(tokens, i + 2, aliases); if path and ending and not (tokens[ending] and (tokens[ending].text == "(" or tokens[ending].text == "[" or tokens[ending].text == "." or tokens[ending].text == ":" or tokens[ending].text == "or" or tokens[ending].text == "and" or tokens[ending].text == "+" or tokens[ending].text == "-")) and not aliases[token.text] then aliases[token.text] = path; table.insert(entries, { name = token.text, path = path, line = token.line, offset = token.offset }) end
            end
        end
        return aliases, entries
    end
    function M.hint(tokens, i)
        local hint = {}; local start = math.max(1, i - 16); local ending = math.min(#tokens, i + 12)
        for j = start, ending do
            local token = tokens[j]; if token.kind == "id" then
                local name = string.lower(token.text)
                if string.find(name, "base64", 1, true) then hint.base64 = true end
                if string.find(name, "hex", 1, true) then hint.hex = true end
                if string.find(name, "base32", 1, true) then hint.base32 = true end
                if string.find(name, "ascii85", 1, true) or string.find(name, "base85", 1, true) then hint.ascii85 = true end
                if string.find(name, "url", 1, true) and string.find(name, "decode", 1, true) then hint.percent = true end
                if string.find(name, "alphabet", 1, true) or name == "chars" or name == "charset" or string.find(name, "dictionary", 1, true) then hint.alphabet = true end
                if string.find(name, "brotli", 1, true) then hint.compression = "brotli" end
            end
        end
        return hint
    end
    local function dictionaryHint(text)
        if #text < 128 then return nil end
        local sample = string.sub(text, 1, math.min(#text, 4096)); local delimiters = { "~", "|", ";", ",", ":", "\31" }
        for _, delimiter in ipairs(delimiters) do
            local occurrences, indexed = 0, 0; local at = 1
            while true do local p = string.find(sample, delimiter, at, true); if not p then break end; occurrences += 1; if string.match(string.sub(sample, p + 1, p + 12), "^%d+") then indexed += 1 end; at = p + 1 end
            if occurrences >= 8 and indexed >= 6 then return delimiter, occurrences, indexed end
        end
        return nil
    end
    local apiCategories = {
        ["string.char"] = "string-construction", ["string.byte"] = "string-construction", ["string.sub"] = "string-construction", ["string.gsub"] = "string-construction", ["string.gmatch"] = "dictionary", ["string.rep"] = "string-construction", ["string.reverse"] = "string-construction", ["table.concat"] = "string-construction", ["table.unpack"] = "string-construction",
        ["bit32.bxor"] = "bitwise", ["bit32.band"] = "bitwise", ["bit32.bor"] = "bitwise", ["bit32.lshift"] = "bitwise", ["bit32.rshift"] = "bitwise", ["bit32.arshift"] = "bitwise", ["bit32.bnot"] = "bitwise", ["bit.bxor"] = "bitwise", ["bit.band"] = "bitwise", ["bit.bor"] = "bitwise", ["bit.lshift"] = "bitwise", ["bit.rshift"] = "bitwise",
        ["buffer.fromstring"] = "buffer", ["buffer.tostring"] = "buffer", ["buffer.readu8"] = "buffer", ["buffer.writeu8"] = "buffer", ["buffer.readi8"] = "buffer", ["buffer.writei8"] = "buffer", ["buffer.readu32"] = "buffer", ["buffer.writeu32"] = "buffer",
        ["crypt.encrypt"] = "crypto", ["crypt.decrypt"] = "crypto", ["crypt.xor"] = "crypto", ["crypt.hash"] = "crypto", ["crypt.hmac"] = "crypto", ["base64.decode"] = "encoding", ["base64.encode"] = "encoding", ["base64decode"] = "encoding", ["base64encode"] = "encoding", ["hexdecode"] = "encoding", ["hexencode"] = "encoding", ["base32decode"] = "encoding", ["ascii85decode"] = "encoding", ["urlencode"] = "encoding", ["urldecode"] = "encoding",
        ["zstddecompress"] = "compression", ["zstdcompress"] = "compression", ["gzipdecompress"] = "compression", ["gzipcompress"] = "compression", ["zlibdecompress"] = "compression", ["zlibcompress"] = "compression", ["brotlidecompress"] = "compression", ["brotlicompress"] = "compression", ["lz4decompress"] = "compression", ["lz4compress"] = "compression", ["DecompressBuffer"] = "compression", ["CompressBuffer"] = "compression",
        ["loadstring"] = "dynamic", ["load"] = "dynamic", ["require"] = "dynamic", ["getfenv"] = "environment", ["setfenv"] = "environment", ["getgenv"] = "environment", ["getrenv"] = "environment", ["getreg"] = "environment", ["getrawmetatable"] = "metatable", ["setrawmetatable"] = "metatable", ["setmetatable"] = "metatable", ["getmetatable"] = "metatable", ["rawequal"] = "metatable",
        ["debug.info"] = "debug", ["debug.traceback"] = "debug", ["debug.getinfo"] = "debug", ["debug.getupvalue"] = "debug", ["debug.setupvalue"] = "debug", ["debug.getregistry"] = "debug", ["debug.sethook"] = "debug", ["debug.gethook"] = "debug", ["getinfo"] = "debug", ["getupvalue"] = "debug", ["setupvalue"] = "debug", ["getstack"] = "debug", ["setstack"] = "debug",
        ["hookfunction"] = "hook", ["hookmetamethod"] = "hook", ["restorefunction"] = "hook", ["newcclosure"] = "closure", ["newlclosure"] = "closure", ["clonefunction"] = "closure", ["islclosure"] = "closure", ["iscclosure"] = "closure", ["isexecutorclosure"] = "closure", ["isourclosure"] = "closure", ["is_our_closure"] = "closure", ["identifyexecutor"] = "identity", ["getexecutorname"] = "identity", ["getidentity"] = "identity", ["getthreadidentity"] = "identity", ["checkcaller"] = "identity", ["getcallingscript"] = "identity", ["getscriptbytecode"] = "introspection", ["getscriptclosure"] = "introspection", ["decompile"] = "introspection", ["dumpstring"] = "introspection", ["gethwid"] = "identity", ["getplatform"] = "identity", ["getrobloxversion"] = "identity",
        ["os.clock"] = "timing", ["os.time"] = "timing", ["tick"] = "timing", ["time"] = "timing", ["elapsedTime"] = "timing", ["DateTime.now"] = "timing", ["workspace.GetServerTimeNow"] = "timing", ["RunService.IsStudio"] = "context", ["RunService.IsRunning"] = "context", ["game.PlaceId"] = "identity", ["game.GameId"] = "identity", ["game.JobId"] = "identity", ["game.CreatorId"] = "identity",
    }
    function M.inspect(tokens, comments, source, result, options, knownAliases, aliasEntries)
        local aliases = knownAliases or M.aliases(tokens); aliasEntries = aliasEntries or {}; local metrics = { comments = #comments, identifiers = 0, uniqueIdentifiers = 0, functions = 0, ifBranches = 0, elseifBranches = 0, numericBranches = 0, stateLoopComparisons = 0, stateAssignments = 0, tableLiterals = 0, indexedFields = 0, aliases = #aliasEntries, pcall = 0, xpcall = 0, repeats = 0 }
        local identifiers, braceStack, maxTable = {}, {}, 0
        local function evidence(kind, name, token, detail, category, confidence, verification) M.evidence(result, options, kind, name, token and token.line or 1, token and token.offset or 1, detail, category, confidence, verification) end
        for _, comment in ipairs(comments) do
            local text = string.gsub(comment.text, "^%s*%-+", ""); text = string.gsub(text, "^%s*%[%[=?=?%s*", ""); text = string.gsub(text, "^%s+", ""); text = string.gsub(text, "%s*%]%]%s*$", ""); local lower = string.lower(text)
            if string.find(lower, "obfus", 1, true) or string.find(lower, "protect", 1, true) or string.find(lower, "encrypt", 1, true) or string.find(lower, "decrypt", 1, true) or string.find(lower, "dump", 1, true) or string.find(lower, "format", 1, true) or string.find(lower, "generat", 1, true) or string.find(lower, "watermark", 1, true) or (string.find(lower, "anti-tamper", 1, true) or string.find(lower, "anti tamper", 1, true)) or string.find(lower, "@source", 1, true) or string.find(lower, "@see", 1, true) then
                local name = clip(string.gsub(text, "[\r\n]+", " "), 80); evidence("header", name, comment, clip(text, 240), "header", "claim", "unverified text; not vendor or algorithm proof")
            end
        end
        if result.depth == 0 and not result.syntax.ok then
            local pos, lineNo = 1, 1
            while pos <= #source and lineNo <= 8 do
                local ending = string.find(source, "\n", pos, true) or #source + 1; local line = string.gsub(string.sub(source, pos, ending - 1), "\r$", ""); local trimmed = string.gsub(line, "^%s+", "")
                if trimmed ~= "" and not string.match(trimmed, "^%-%-") then
                    if #trimmed <= 240 and (string.match(trimmed, "^[A-Za-z_][A-Za-z0-9_ ]+$") or string.match(trimmed, "^%- %- ")) then evidence("invalid-prefix", "non-Luau leading text", { line = lineNo, offset = pos }, clip(trimmed, 160), "syntax", "observed", "syntax failure; not executed") end
                    break
                end
                pos = ending + 1; lineNo += 1
            end
        end
        for _, alias in ipairs(aliasEntries) do evidence("alias", alias.name .. "=" .. alias.path, alias, "local/global alias resolved statically", "alias", "observed", "static alias; no call executed") end
        for i, token in ipairs(tokens) do
            local text = token.text
            if token.kind == "id" then
                metrics.identifiers += 1; if not identifiers[text] then identifiers[text] = true; metrics.uniqueIdentifiers += 1 end
                if text == "function" then metrics.functions += 1 elseif text == "if" then metrics.ifBranches += 1 elseif text == "elseif" then metrics.elseifBranches += 1 elseif text == "repeat" then metrics.repeats += 1 elseif text == "pcall" then metrics.pcall += 1 elseif text == "xpcall" then metrics.xpcall += 1 end
                if text == "if" or text == "elseif" or text == "while" then
                    local j = i + 1; while tokens[j] and j <= i + 10 and tokens[j].text ~= "then" and tokens[j].text ~= "do" do
                        local op = tokens[j].text; if op == "=" or op == "~" or op == "<" or op == ">" then
                            if tokens[j + 1] and tokens[j + 1].text == "=" then op ..= "="; j += 1 end
                            if (op == "==" or op == "~=" or op == "<" or op == ">" or op == "<=" or op == ">=") and ((tokens[j + 1] and tokens[j + 1].kind == "number") or (tokens[j - 1] and tokens[j - 1].kind == "number")) then metrics.numericBranches += 1; if text == "while" then metrics.stateLoopComparisons += 1 end; break end
                        end
                        j += 1
                    end
                end
                if tokens[i + 1] and tokens[i + 1].text == "=" and tokens[i + 2] and tokens[i + 2].kind == "number" and (#text <= 3 or string.find(string.lower(text), "state", 1, true) or string.find(string.lower(text), "opcode", 1, true)) then metrics.stateAssignments += 1 end
                local qualified = M.qualified(tokens, i, aliases); local category = apiCategories[qualified]
                if not category and text == "DecompressBuffer" or text == "CompressBuffer" then category = "compression"; qualified = text end
                if not category and (text == "getfenv" or text == "setfenv") then category = "environment" end
                if category and (tokens[i + 1] and (tokens[i + 1].text == "(" or tokens[i + 1].kind == "string") or tokens[i - 1] and (tokens[i - 1].text == "." or tokens[i - 1].text == ":")) then evidence("api", qualified, token, "API reference; not proof of successful use", category, "observed", "static reference only") end
                local lower = string.lower(text)
                if lower == "vm" or string.find(lower, "opcode", 1, true) or string.find(lower, "dispatch", 1, true) or string.find(lower, "instruction", 1, true) or string.find(lower, "bytecode", 1, true) then evidence("identifier", "VM/bytecode/dispatcher", token, "identifier hint only; no verified VM", "vm", "heuristic", "unverified identifier") end
                if string.find(lower, "obfus", 1, true) or string.find(lower, "protect", 1, true) or string.find(lower, "tamper", 1, true) or string.find(lower, "integrity", 1, true) or string.find(lower, "watermark", 1, true) or string.find(lower, "signature", 1, true) or string.find(lower, "guard", 1, true) then evidence("identifier", "protection marker", token, "identifier hint only; not proof of protection", "protection", "heuristic", "unverified identifier") end
                if string.find(lower, "encrypt", 1, true) or string.find(lower, "decrypt", 1, true) or string.find(lower, "cipher", 1, true) or lower == "aes" or lower == "rc4" or lower == "chacha20" or lower == "xor" then evidence("identifier", "cipher marker", token, "identifier hint only; key/mode must be known", "crypto", "heuristic", "unverified identifier") end
                if qualified == "string.gmatch" and tokens[i + 1] and tokens[i + 1].text == "(" then
                    local data = tokens[i + 2]; local pattern = tokens[i + 4]
                    if data and data.kind == "string" and pattern and pattern.kind == "string" and #data.text >= 128 then
                        local delimiter, occurrences, indexed = dictionaryHint(data.text)
                        if delimiter or string.find(pattern.text, "%d", 1, true) then evidence("dictionary", "indexed string dictionary", token, "gmatch literal data/pattern; delimiter=" .. tostring(delimiter or "unknown") .. "; indexed=" .. tostring(indexed or 0), "dictionary", "heuristic", "not decoded; delimiter/pattern observed") end
                    end
                end
            elseif token.kind == "string" then
                local value = token.extra and token.extra.long and token.text or unescapeLiteral(token.text)
                if #value >= 256 then
                    local profile = M.profile(value); if profile.entropy >= 4.5 and profile.uniqueBytes >= 32 then evidence("data-profile", "high-entropy string", token, "entropy=" .. tostring(profile.entropy) .. " bits/byte; sample=" .. tostring(profile.sampleBytes) .. "; not proof of encryption", "data", "heuristic", "measured sample") end
                end
                local alphabet = M.alphabet(value, M.hint(tokens, i)); if alphabet then evidence("alphabet", alphabet, token, "literal alphabet; not proof of a cipher", "encoding", "heuristic", "alphabet shape observed") end
                if #value <= 160 then local lower = string.lower(value); for _, algorithm in ipairs({ "aes", "rc4", "chacha20", "xor", "base64", "base32", "ascii85", "zstd", "gzip", "zlib", "brotli", "lz4" }) do if string.find(lower, "%f[%w]" .. algorithm .. "%f[%W]") then evidence("algorithm-claim", algorithm, token, "algorithm name in literal; not proof of use", "crypto", "claim", "string claim only") end end end
            elseif token.kind == "symbol" then
                if text == "{" then table.insert(braceStack, { strings = 0, numbers = 0, indexed = 0 })
                elseif text == "}" and #braceStack > 0 then
                    local frame = table.remove(braceStack); local count = frame.strings + frame.numbers; if count > maxTable then maxTable = count end
                    if count >= 16 then evidence("table", "large constant table", token, tostring(count) .. " literal entries; indexed=" .. tostring(frame.indexed), "constants", "heuristic", "table shape observed") end
                elseif text == "[" and tokens[i + 1] and tokens[i + 1].kind == "number" and tokens[i + 2] and tokens[i + 2].text == "]" and tokens[i + 3] and tokens[i + 3].text == "=" and #braceStack > 0 then braceStack[#braceStack].indexed += 1; metrics.indexedFields += 1 end
            end
            if #braceStack > 0 and token.kind == "string" then braceStack[#braceStack].strings += 1; metrics.tableLiterals += 1 elseif #braceStack > 0 and token.kind == "number" then braceStack[#braceStack].numbers += 1; metrics.tableLiterals += 1 end
        end
        metrics.maxTableLiterals = maxTable
        if metrics.pcall >= 8 then evidence("guard", "repeated pcall", tokens[1], tostring(metrics.pcall) .. " pcall references; may hide failures", "guard", "heuristic", "reference count only") end
        if metrics.xpcall >= 4 then evidence("guard", "repeated xpcall", tokens[1], tostring(metrics.xpcall) .. " xpcall references; may hide failures", "guard", "heuristic", "reference count only") end
        if metrics.numericBranches >= 8 and (result.metrics.unconditionalLoops > 0 or metrics.stateAssignments >= 8 or metrics.stateLoopComparisons > 0) then evidence("control-flow", "numeric state dispatcher", tokens[1], tostring(metrics.numericBranches) .. " numeric branches; " .. tostring(metrics.stateAssignments) .. " state assignments; " .. tostring(metrics.stateLoopComparisons) .. " state-loop comparisons", "control-flow", "heuristic", "structure observed; not proof of a VM") end
        if metrics.indexedFields >= 8 and metrics.tableLiterals >= 16 then evidence("table", "indexed constant/helper table", tokens[1], tostring(metrics.indexedFields) .. " numeric fields", "constants", "heuristic", "table shape observed") end
        return aliases, metrics
    end

    local function numberToken(text)
        if string.sub(text, 1, 2) == "0b" or string.sub(text, 1, 2) == "0B" then local n = 0; for i = 3, #text do local c = string.byte(text, i); if c ~= 48 and c ~= 49 then return nil end; n = n * 2 + c - 48 end; return n end
        return tonumber(text)
    end
    local function numeric(tokens, i, aliases, depth)
        if depth > 12 or not tokens[i] then return nil end
        local function primary(at)
            local t = tokens[at]; if not t then return nil end
            if t.kind == "number" then return numberToken(t.text), at + 1 end
            if t.text == "-" or t.text == "+" then local n, ending = primary(at + 1); if n ~= nil then return t.text == "-" and -n or n, ending end end
            if t.text == "(" then local n, ending = numeric(tokens, at + 1, aliases, depth + 1); if n ~= nil and tokens[ending] and tokens[ending].text == ")" then return n, ending + 1 end end
            if t.text == "#" and tokens[at + 1] and tokens[at + 1].kind == "string" then return #tokens[at + 1].text, at + 2 end
            if t.kind == "id" then
                local methodIndex = at; if tokens[at + 1] and (tokens[at + 1].text == "." or tokens[at + 1].text == ":") and tokens[at + 2] and tokens[at + 2].kind == "id" then methodIndex = at + 2 end
                local qualified = M.qualified(tokens, methodIndex, aliases); local call = tokens[methodIndex + 1] and tokens[methodIndex + 1].text == "(" and methodIndex + 1 or nil
                if qualified == "string.byte" and call and tokens[call + 1] and tokens[call + 1].kind == "string" then
                    local value = tokens[call + 1].extra and tokens[call + 1].extra.long and tokens[call + 1].text or unescapeLiteral(tokens[call + 1].text); local index = 1; local ending = call + 2
                    if tokens[ending] and tokens[ending].text == "," then local n, nextAt = numeric(tokens, ending + 1, aliases, depth + 1); if n == nil then return nil end; index = n; ending = nextAt end
                    if tokens[ending] and tokens[ending].text == ")" then return string.byte(value, index), ending + 1 end
                end
                if (qualified == "string.len" or qualified == "string.length") and call and tokens[call + 1] and tokens[call + 1].kind == "string" and tokens[call + 2] and tokens[call + 2].text == ")" then return #tokens[call + 1].text, call + 3 end
                if qualified and (string.sub(qualified, 1, 6) == "bit32." or string.sub(qualified, 1, 4) == "bit.") and call then
                    local method = string.match(qualified, "%.(.+)$"); local args, ending, cursor = {}, nil, call + 1
                    while tokens[cursor] and tokens[cursor].text ~= ")" do local n, nextAt = numeric(tokens, cursor, aliases, depth + 1); if n == nil then return nil end; table.insert(args, n); cursor = nextAt; if tokens[cursor] and tokens[cursor].text == "," then cursor += 1 elseif tokens[cursor] and tokens[cursor].text == ")" then ending = cursor + 1; break else return nil end end
                    if ending and bit32[method] and #args > 0 then local ok, value = native.pcall(bit32[method], table.unpack(args)); if ok then return value, ending end end
                end
            end
            return nil
        end
        local left, ending = primary(i); if left == nil then return nil end
        local precedence = { ["+"] = 1, ["-"] = 1, ["*"] = 2, ["/"] = 2, ["%"] = 2, ["^"] = 3 }
        local function expression(at, value, minimum)
            while tokens[at] and precedence[tokens[at].text] and precedence[tokens[at].text] >= minimum do
                local op = tokens[at].text; local prec = precedence[op]; local right, nextAt = primary(at + 1); if right == nil then return nil end
                while tokens[nextAt] and precedence[tokens[nextAt].text] and (precedence[tokens[nextAt].text] > prec or (op == "^" and precedence[tokens[nextAt].text] == prec)) do local higher, after = expression(nextAt, right, precedence[tokens[nextAt].text]); if higher == nil then return nil end; right, nextAt = higher, after end
                if op == "+" then value += right elseif op == "-" then value -= right elseif op == "*" then value *= right elseif op == "/" then if right == 0 then return nil end; value /= right elseif op == "%" then if right == 0 then return nil end; value %= right elseif op == "^" then value = value ^ right end
                at = nextAt
            end
            return value, at
        end
        return expression(ending, left, 1)
    end
    function M.char(tokens, i, aliases)
        local qualified = M.qualified(tokens, i, aliases); if qualified ~= "string.char" or not tokens[i + 1] or tokens[i + 1].text ~= "(" then return nil end
        local out, cursor = {}, i + 2
        while tokens[cursor] and tokens[cursor].text ~= ")" and #out < 4096 do
            local n, ending = numeric(tokens, cursor, aliases, 0); if n == nil or n < 0 or n > 255 or n % 1 ~= 0 then return nil end
            table.insert(out, string.char(n)); cursor = ending
            if tokens[cursor] and tokens[cursor].text == "," then cursor += 1 elseif tokens[cursor] and tokens[cursor].text == ")" then return table.concat(out), cursor + 1, #out else return nil end
        end
        if tokens[cursor] and tokens[cursor].text == ")" then return table.concat(out), cursor + 1, #out end
        return nil
    end
    local function stringExpr(tokens, i, aliases, limit)
        local token = tokens[i]; if not token then return nil end
        if token.kind == "string" then local value = token.extra and token.extra.long and token.text or unescapeLiteral(token.text); if #value <= limit then return value, i + 1, "literal" end; return nil end
        if token.kind ~= "id" then return nil end
        local methodIndex = i; local qualified = M.qualified(tokens, i, aliases)
        if tokens[i + 1] and (tokens[i + 1].text == "." or tokens[i + 1].text == ":") and tokens[i + 2] and tokens[i + 2].kind == "id" then methodIndex = i + 2; qualified = M.qualified(tokens, methodIndex, aliases) end
        if qualified == "string.char" then local value, ending, count = M.char(tokens, methodIndex, aliases); if value and #value <= limit then return value, ending, "string.char" end end
        if not tokens[methodIndex + 1] or tokens[methodIndex + 1].text ~= "(" then return nil end
        local first = tokens[methodIndex + 2]; if not first or first.kind ~= "string" then return nil end
        local value = first.extra and first.extra.long and first.text or unescapeLiteral(first.text); local cursor = methodIndex + 3
        if qualified == "string.rep" and tokens[cursor] and tokens[cursor].text == "," then
            local n, ending = numeric(tokens, cursor + 1, aliases, 0); if n and n >= 0 and n % 1 == 0 and #value * n <= limit and tokens[ending] and tokens[ending].text == ")" then return string.rep(value, n), ending + 1, "string.rep" end
        elseif qualified == "string.reverse" and tokens[cursor] and tokens[cursor].text == ")" then return string.reverse(value), cursor + 1, "string.reverse"
        elseif qualified == "string.sub" and tokens[cursor] and tokens[cursor].text == "," then
            local a, ending = numeric(tokens, cursor + 1, aliases, 0); if a and a % 1 == 0 then local b = -1; if tokens[ending] and tokens[ending].text == "," then b, ending = numeric(tokens, ending + 1, aliases, 0) end; if b and b % 1 == 0 and tokens[ending] and tokens[ending].text == ")" then return string.sub(value, a, b), ending + 1, "string.sub" end end
        end
        return nil
    end
    function M.concat(tokens, i, aliases, limit)
        if tokens[i - 1] and tokens[i - 1].text == "." and tokens[i - 2] and tokens[i - 2].text == "." then return nil end
        local pieces, cursor, total, lastEnding = {}, i, 0, i
        while tokens[cursor] do
            local value, ending = stringExpr(tokens, cursor, aliases, limit); if value == nil then break end; table.insert(pieces, value); total += #value; if total > limit then return nil end; cursor = ending; lastEnding = ending
            if tokens[cursor] and tokens[cursor].text == "." and tokens[cursor + 1] and tokens[cursor + 1].text == "." then cursor += 2 else break end
        end
        if #pieces < 2 then return nil end
        return table.concat(pieces), lastEnding, #pieces
    end
    function M.literal(text)
        return native.type(text) == "string" and (string.find(text, "\n", 1, true) ~= nil or string.find(text, "local ", 1, true) ~= nil or string.find(text, "return ", 1, true) ~= nil or string.find(text, "function", 1, true) ~= nil or string.find(text, "while ", 1, true) ~= nil or string.find(text, "if ", 1, true) ~= nil)
    end
    function M.candidateEdge(options, result, parent, kind, input, value, meta)
        local format = M.magic(value); local edge = { from = parent, to = nil, method = kind, status = "candidate", inputBytes = #input, inputSha256 = sha256(input), outputBytes = #value, format = format, line = meta.line or 1, offset = meta.offset or 1, depth = result.depth or 0, confidence = meta.confidence or "heuristic", detail = meta.detail }
        M.edge(options, edge)
        if format then M.evidence(result, options, "format", format, meta.line or 1, meta.offset or 1, "signature observed in decoded candidate; no execution", format == "possible-luau-bytecode" and "bytecode" or "compression", "observed", "signature only") end
    end
    function M.transform(options, result, parent, kind, input, value, meta)
        local limits = M.limits(options); local hash = sha256(value); local existing = options._artifactHashes[hash]; local budget = options._decodeBudget
        local edge = { from = parent, method = kind, status = "success", inputBytes = #input, inputSha256 = sha256(input), outputBytes = #value, outputSha256 = hash, line = meta.line or 1, offset = meta.offset or 1, depth = meta.depth or (result.depth or 0), confidence = meta.confidence or "observed", detail = meta.detail, format = meta.format, keySha256 = meta.keySha256, keyBytes = meta.keyBytes }
        if #value > limits.outputBytes or (not existing and budget.bytes + #value > limits.totalBytes) or (not existing and budget.nodes >= limits.nodes) then
            edge.status = "limit"; edge.detail = "static decode budget exceeded; output not retained"; budget.limited = true; M.edge(options, edge); M.evidence(result, options, "limit", "decode budget", meta.line or 1, meta.offset or 1, edge.detail, "limit", "observed", "configured static limit")
            return nil, false
        end
        if not existing then budget.bytes += #value; budget.nodes += 1 end
        if options.deobfuscate then options._logicValues[hash] = value end
        local id = existing and existing.id or "node-" .. tostring(#options._artifacts + 1)
        local artifact, duplicate = M.artifact(options, id, parent, kind, value, meta.line or 1, meta.offset or 1, meta.depth and meta.depth + 1 or (result.depth or 0) + 1, meta.format)
        edge.to = artifact.id; edge.duplicate = duplicate; M.edge(options, edge)
        local binary = not printable(value); local entry = { kind = kind, line = meta.line or 1, offset = meta.offset or 1, sha256 = hash, bytes = #value, preview = not binary and clip(value, 160) or nil, binary = binary, confidence = meta.confidence or "observed", from = parent, to = artifact.id, format = meta.format }
        if options.captureSource then if binary then entry.base64 = base64Encode(value) else entry.text = value end end
        return entry, not duplicate
    end
    function M.binary(options, result, parent, value, meta)
        local format, detail, declared, info = M.magic(value); if not format then return nil end
        M.evidence(result, options, "format", format, meta.line or 1, meta.offset or 1, detail .. (declared and ("; declared=" .. tostring(declared)) or ""), (format == "possible-luau-bytecode" or format == "lua-bytecode" or format == "luajit-bytecode") and "bytecode" or "compression", "observed", "signature only; not executed")
        if not options.decode then M.edge(options, { from = parent, method = "decompress:" .. format, status = "candidate", inputBytes = #value, inputSha256 = sha256(value), format = format, line = meta.line or 1, offset = meta.offset or 1, depth = result.depth or 0, confidence = "observed", detail = detail }); return nil end
        if info and info.unsupported then M.edge(options, { from = parent, method = "decompress:" .. format, status = "unsupported", inputBytes = #value, inputSha256 = sha256(value), format = format, line = meta.line or 1, offset = meta.offset or 1, depth = result.depth or 0, confidence = "observed", detail = detail .. "; static decoder not implemented" }); return nil end
        local limits = M.limits(options); local output, err, status = M.decompress(format, value, math.min(limits.outputBytes, limits.totalBytes - options._decodeBudget.bytes), info)
        if not output then M.edge(options, { from = parent, method = "decompress:" .. format, status = status, inputBytes = #value, inputSha256 = sha256(value), format = format, line = meta.line or 1, offset = meta.offset or 1, depth = result.depth or 0, confidence = "observed", detail = err }); if status == "limit" then options._decodeBudget.limited = true end; M.evidence(result, options, status == "limit" and "limit" or "unsupported", format, meta.line or 1, meta.offset or 1, err, status == "limit" and "limit" or "unknown", "observed", "not transformed"); return nil end
        local entry, fresh = M.transform(options, result, parent, "decompress:" .. format, value, output, { line = meta.line, offset = meta.offset, confidence = "observed", detail = err or detail, format = format })
        return entry, output, fresh
    end
    function M.rawCandidate(source, syntaxOK, depth)
        if syntaxOK then return false end
        local trimmed = string.gsub(source, "^%s+", ""); trimmed = string.gsub(trimmed, "%s+$", "")
        if #trimmed < 8 then return false end
        if not string.find(trimmed, "[^A-Za-z0-9+/_=\s-]") then return true end
        if string.sub(trimmed, 1, 2) == "<~" and string.sub(trimmed, -2) == "~>" then return true end
        if depth > 0 and string.find(trimmed, "%%[0-9a-fA-F][0-9a-fA-F]") and not M.literal(trimmed) then return true end
        return false
    end
    return M
end)()

-- Conservative static logic recovery. It never calls target functions or executes target code.
staticTools.logic = (function()
    local L = {}
    local function text(tokens, i) return tokens[i] and tokens[i].text end
    local function isWord(token, value) return token and token.kind == "id" and token.text == value end
    local function tokenEnd(source, token)
        if not token then return 1 end
        if token.kind == "string" then
            if token.extra and token.extra.long then local start, eq = bracketOpen(source, token.offset); if start then local _, close = longClose(source, start, eq); return close and close + 1 or #source + 1 end end
            if token.extra and token.extra.quote and string.byte(source, token.offset + #token.text + 1) == token.extra.quote then return token.offset + #token.text + 2 end
            return #source + 1
        end
        return token.endOffset
    end
    local function literal(value)
        if value == nil then return "nil" end
        if value == true then return "true" elseif value == false then return "false" end
        if native.type(value) == "number" then if value ~= value or value == math.huge or value == -math.huge then return nil end; if value % 1 == 0 and math.abs(value) <= 9007199254740991 then return tostring(math.floor(value)) end; return tostring(value) end
        if native.type(value) == "string" and #value <= 65536 then
            local out, valid = { '"' }, utf8Valid(value)
            for i = 1, #value do local b = string.byte(value, i); local c = string.sub(value, i, i)
                if b == 34 then table.insert(out, '\\"') elseif b == 92 then table.insert(out, '\\\\') elseif b == 10 then table.insert(out, '\\n') elseif b == 13 then table.insert(out, '\\r') elseif b == 9 then table.insert(out, '\\t') elseif b < 32 or b == 127 or b >= 128 and not valid then table.insert(out, string.format("\\%03d", b)) else table.insert(out, c) end
            end
            table.insert(out, '"'); return table.concat(out)
        end
        return nil
    end
    local function numberToken(value)
        value = string.gsub(value, "_", "")
        if string.sub(value, 1, 2) == "0b" or string.sub(value, 1, 2) == "0B" then local n = 0; for i = 3, #value do local b = string.byte(value, i); if b ~= 48 and b ~= 49 then return nil end; n = n * 2 + b - 48 end; return n end
        if string.sub(value, 1, 2) == "0x" or string.sub(value, 1, 2) == "0X" then
            local head, exponent = string.match(value, "^0[xX]([%x_.]+)[pP]([+-]?%d+)$")
            if head then local whole, fraction = string.match(head, "^([%x_]*)%.?([%x_]*)$"); local wholeValue = tonumber(string.gsub(whole, "_", ""), 16) or 0; local digits = string.gsub(fraction, "_", ""); local n = wholeValue; for i = 1, #digits do n += tonumber(string.sub(digits, i, i), 16) * (16 ^ -i) end; return n * (2 ^ tonumber(exponent)) end
        end
        return tonumber(value)
    end
    local function truthy(value) return value ~= nil and value ~= false end
    local function expressionIf(tokens, i)
        local previous = text(tokens, i - 1)
        return ({ ["="] = true, ["("] = true, ["["] = true, ["{"] = true, [","] = true, ["return"] = true, ["and"] = true, ["or"] = true, ["not"] = true, ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["%"] = true, ["^"] = true, ["."] = true, ["?"] = true, [":"] = true })[previous] == true
    end
    local function blocks(tokens)
        local stack, result, branches = {}, {}, {}
        local function push(i, kind) table.insert(stack, { i = i, kind = kind, waiting = kind == "while" or kind == "for" }) end
        for i, token in ipairs(tokens) do
            if token.kind ~= "id" then continue end
            local value = token.text; local top = stack[#stack]
            if value == "function" then push(i, "function")
            elseif value == "if" then if expressionIf(tokens, i) then push(i, "conditional") else push(i, "if"); branches[i] = { { kind = "if", index = i } } end
            elseif value == "while" or value == "for" then push(i, value)
            elseif value == "do" then if top and top.waiting then top.waiting = false; result[top.i] = result[top.i] or {}; result[top.i].doIndex = i else push(i, "do") end
            elseif value == "repeat" then push(i, "repeat")
            elseif value == "then" and top and top.kind == "if" then top.thenIndex = i; local list = branches[top.i]; if list and list[#list] then list[#list].thenIndex = i end
            elseif value == "else" and top and top.kind == "conditional" then table.remove(stack)
            elseif (value == "elseif" or value == "else") and top and top.kind == "if" then local list = branches[top.i]; if list then table.insert(list, { kind = value, index = i }) end
            elseif value == "end" and top and top.kind ~= "repeat" then
                local block = table.remove(stack); result[block.i] = result[block.i] or {}; result[block.i].ending = i; result[block.i].kind = block.kind; result[block.i].doIndex = result[block.i].doIndex or block.doIndex
                if block.kind == "if" and branches[block.i] then local list = branches[block.i]; for n, branch in ipairs(list) do branch.ending = list[n + 1] and list[n + 1].index or i end; result[block.i].branches = list end
            elseif value == "until" and top and top.kind == "repeat" then local block = table.remove(stack); result[block.i] = { kind = "repeat", ending = i } end
        end
        return result
    end
    local function parseTable(tokens, start, limit, eval)
        if text(tokens, start) ~= "{" then return false end
        local fields, cursor, arrayIndex = {}, start + 1, 1
        while cursor < limit and text(tokens, cursor) ~= "}" do
            local key, valueAt, keyKind
            if text(tokens, cursor) == "[" and tokens[cursor + 1] and tokens[cursor + 1].kind == "string" and text(tokens, cursor + 2) == "]" and text(tokens, cursor + 3) == "=" then
                key = tokens[cursor + 1].extra and tokens[cursor + 1].extra.long and tokens[cursor + 1].text or unescapeLiteral(tokens[cursor + 1].text); keyKind = "string"; valueAt = cursor + 4
            elseif tokens[cursor] and tokens[cursor].kind == "id" and text(tokens, cursor + 1) == "=" then key = tokens[cursor].text; keyKind = "string"; valueAt = cursor + 2
            else key = arrayIndex; keyKind = "number"; valueAt = cursor; arrayIndex += 1 end
            local ok, value, ending = eval(valueAt, limit, 0); if not ok then return false end
            fields[key] = value; cursor = ending
            if text(tokens, cursor) == "," or text(tokens, cursor) == ";" then cursor += 1 elseif text(tokens, cursor) ~= "}" then return false end
        end
        if text(tokens, cursor) ~= "}" then return false end
        return true, fields, cursor + 1
    end
    local function expression(tokens, start, limit, aliases, env, depth)
        depth = depth or 0; aliases = aliases or {}; env = env or {}; limit = limit or #tokens + 1
        if depth > 32 or start >= limit then return false end
        local function primary(at)
            local token = tokens[at]; if not token or at >= limit then return false end
            if token.kind == "number" then local value = numberToken(token.text); if value ~= nil then return true, value, at + 1 end; return false end
            if token.kind == "string" then if token.extra and token.extra.interpolated then return false end; return true, token.extra and token.extra.long and token.text or unescapeLiteral(token.text), at + 1 end
            if token.text == "true" then return true, true, at + 1 elseif token.text == "false" then return true, false, at + 1 elseif token.text == "nil" then return true, nil, at + 1 end
            if token.text == "(" then
                if text(tokens, at + 1) == "{" then
                    local ok, fields, ending = parseTable(tokens, at + 1, limit, function(a, b, d) return expression(tokens, a, b, aliases, env, depth + d + 1) end)
                    if ok and text(tokens, ending) == ")" and text(tokens, ending + 1) == "[" and tokens[ending + 2] and tokens[ending + 2].kind == "number" and text(tokens, ending + 3) == "]" then return true, fields[numberToken(tokens[ending + 2].text)], ending + 4 end
                    if ok and text(tokens, ending) == ")" then return true, fields, ending + 1 end
                end
                local ok, value, ending = expression(tokens, at + 1, limit, aliases, env, depth + 1); if ok and text(tokens, ending) == ")" then return true, value, ending + 1 end; return false
            end
            if token.text == "{" then return parseTable(tokens, at, limit, function(a, b, d) return expression(tokens, a, b, aliases, env, depth + d + 1) end) end
            if token.kind == "id" then
                if env[token.text] ~= nil then return true, env[token.text], at + 1 end
                local qualified = staticTools.qualified(tokens, at, aliases); local methodIndex = at
                if text(tokens, at + 1) == "." or text(tokens, at + 1) == ":" then if tokens[at + 2] and tokens[at + 2].kind == "id" then methodIndex = at + 2; qualified = staticTools.qualified(tokens, methodIndex, aliases) end end
                if text(tokens, methodIndex + 1) ~= "(" then return false end
                local args, cursor, count = {}, methodIndex + 2, 0
                while cursor < limit and text(tokens, cursor) ~= ")" do
                    if text(tokens, cursor) == "#" and qualified == "select" and count == 0 then count += 1; args[count] = "#"; cursor += 1
                    else local ok, value, ending = expression(tokens, cursor, limit, aliases, env, depth + 1); if not ok then return false end; count += 1; args[count] = value; cursor = ending end
                    if text(tokens, cursor) == "," then cursor += 1 elseif text(tokens, cursor) ~= ")" then return false end
                end
                if text(tokens, cursor) ~= ")" then return false end
                local ending = cursor + 1
                if qualified == "type" and count == 1 then return true, native.type(args[1]), ending end
                if qualified == "select" and args[1] == "#" then return true, count - 1, ending end
                if qualified == "tonumber" and count >= 1 then return true, tonumber(args[1]), ending end
                if qualified == "tostring" and count == 1 then return true, native.tostring(args[1]), ending end
                if qualified == "next" and count == 1 and native.type(args[1]) == "table" and next(args[1]) == nil then return true, nil, ending end
                if qualified == "string.len" and count == 1 and native.type(args[1]) == "string" then return true, #args[1], ending end
                if qualified == "string.sub" and native.type(args[1]) == "string" and native.type(args[2]) == "number" then return true, string.sub(args[1], args[2], args[3] or -1), ending end
                if qualified == "string.byte" and native.type(args[1]) == "string" then return true, string.byte(args[1], args[2] or 1), ending end
                if qualified == "string.char" and count <= 4096 then local out = {}; for j = 1, count do local n = args[j]; if native.type(n) ~= "number" or n < 0 or n > 255 or n % 1 ~= 0 then return false end; table.insert(out, string.char(n)) end; return true, table.concat(out), ending end
                if qualified == "string.rep" and native.type(args[1]) == "string" and native.type(args[2]) == "number" and args[2] >= 0 and args[2] % 1 == 0 and #args[1] * args[2] <= 65536 then return true, string.rep(args[1], args[2]), ending end
                if qualified == "string.reverse" and native.type(args[1]) == "string" then return true, string.reverse(args[1]), ending end
                if qualified == "math.floor" and count == 1 and native.type(args[1]) == "number" then return true, math.floor(args[1]), ending end
                if qualified == "math.abs" and count == 1 and native.type(args[1]) == "number" then return true, math.abs(args[1]), ending end
                if qualified == "math.min" or qualified == "math.max" then for j = 1, count do if native.type(args[j]) ~= "number" then return false end end; if count > 0 then return true, qualified == "math.min" and math.min(table.unpack(args, 1, count)) or math.max(table.unpack(args, 1, count)), ending end end
                if qualified and (string.sub(qualified, 1, 6) == "bit32." or string.sub(qualified, 1, 4) == "bit.") then local method = string.match(qualified, "%.(.+)$"); if bit32[method] then for j = 1, count do if native.type(args[j]) ~= "number" then return false end end; local ok, value = native.pcall(bit32[method], table.unpack(args, 1, count)); if ok then return true, value, ending end end end
            end
            return false
        end
        local precedence = { ["or"] = 1, ["and"] = 2, ["=="] = 3, ["~="] = 3, ["<"] = 3, [">"] = 3, ["<="] = 3, [">="] = 3, [".."] = 4, ["+"] = 5, ["-"] = 5, ["*"] = 6, ["/"] = 6, ["%"] = 6, ["^"] = 8 }
        local function operator(at)
            local value = text(tokens, at); if not value then return nil end
            if value == "." and text(tokens, at + 1) == "." then return "..", at + 2 end
            if (value == "=" or value == "~" or value == "<" or value == ">") and text(tokens, at + 1) == "=" then return value .. "=", at + 2 end
            if value == "<" or value == ">" then return value, at + 1 end
            if precedence[value] then return value, at + 1 end
            return nil
        end
        local function binary(op, left, right)
            if op == "and" then if truthy(left) then return right end; return left end
            if op == "or" then if truthy(left) then return left end; return right end
            if op == "==" then return left == right end; if op == "~=" then return left ~= right end
            if op == "<" or op == ">" or op == "<=" or op == ">=" then if native.type(left) ~= native.type(right) or (native.type(left) ~= "number" and native.type(left) ~= "string") then return nil, false end; if op == "<" then return left < right end; if op == ">" then return left > right end; if op == "<=" then return left <= right end; return left >= right end
            if op == ".." then if native.type(left) ~= "string" and native.type(left) ~= "number" or native.type(right) ~= "string" and native.type(right) ~= "number" then return nil, false end; return tostring(left) .. tostring(right) end
            if native.type(left) ~= "number" or native.type(right) ~= "number" then return nil, false end
            if op == "+" then return left + right end; if op == "-" then return left - right end; if op == "*" then return left * right end; if op == "/" then if right == 0 then return nil, false end; return left / right end; if op == "%" then if right == 0 then return nil, false end; return left % right end; if op == "^" then return left ^ right end
            return nil, false
        end
        local function parse(at, minimum)
            local ok, left, ending
            local unary = text(tokens, at)
            if unary == "-" or unary == "+" or unary == "not" or unary == "#" then
                if minimum <= 7 then
                    ok, left, ending = parse(at + 1, 7); if not ok then return false end
                    if unary == "not" then left = not truthy(left)
                    elseif unary == "#" then if native.type(left) ~= "string" and native.type(left) ~= "table" then return false end; left = #left
                    elseif native.type(left) == "number" then if unary == "-" then left = -left end else return false end
                else return false end
            else ok, left, ending = primary(at); if not ok then return false end end
            while ending < limit do
                local op, nextAt = operator(ending); if not op or precedence[op] < minimum then break end
                local right, after; local rightOK
                rightOK, right, after = parse(nextAt, precedence[op] + (op == "^" and 0 or 1)); if not rightOK then return false end
                local value, valid = binary(op, left, right); if valid == false then return false end; left, ending = value, after
            end
            return true, left, ending
        end
        return parse(start, 1)
    end
    local function safeAliases(tokens)
        local aliases, entries = staticTools.aliases(tokens); local writes, declarations = {}, {}
        local globals = { string = true, math = true, bit32 = true, bit = true, type = true, select = true, next = true, tonumber = true, tostring = true }
        for i, token in ipairs(tokens) do
            if token.kind == "id" then
                if text(tokens, i + 1) == "=" and not (text(tokens, i - 1) == "." or text(tokens, i - 1) == ":") then writes[token.text] = (writes[token.text] or 0) + 1 end
                if token.text == "local" then
                    local j = i + 1
                    if text(tokens, j) == "function" and tokens[j + 1] and tokens[j + 1].kind == "id" then declarations[tokens[j + 1].text] = (declarations[tokens[j + 1].text] or 0) + 1 end
                    while tokens[j] and tokens[j].kind == "id" and text(tokens, j) ~= "function" do declarations[tokens[j].text] = (declarations[tokens[j].text] or 0) + 1; j += 1; if text(tokens, j) == "," then j += 1 else break end end
                end
                if token.text == "function" then local j = i + 1; if tokens[j] and tokens[j].kind == "id" then j += 1; while text(tokens, j) == "." or text(tokens, j) == ":" do j += 2 end end; if text(tokens, j) == "(" then j += 1; local first = j; while tokens[j] and text(tokens, j) ~= ")" do if tokens[j].kind == "id" and (j == first or text(tokens, j - 1) == ",") then declarations[tokens[j].text] = (declarations[tokens[j].text] or 0) + 1 end; j += 1 end end end
                if token.text == "for" then local j = i + 1; while tokens[j] and tokens[j].kind == "id" and text(tokens, j) ~= "in" do declarations[tokens[j].text] = (declarations[tokens[j].text] or 0) + 1; j += 1; if text(tokens, j) == "," then j += 1 else break end end end
            end
        end
        for name in native.pairs(globals) do if declarations[name] or writes[name] then aliases[name] = "__shadowed__" end end
        for _, entry in ipairs(entries) do if (declarations[entry.name] or 0) > 1 or (writes[entry.name] or 0) > 1 then aliases[entry.name] = "__shadowed__" end end
        return aliases
    end
    local function matching(tokens, i, limit)
        if not tokens[i] or tokens[i].kind ~= "symbol" then return nil end
        local opening = tokens[i].text; local closing = ({ ["("] = ")", ["["] = "]", ["{"] = "}" })[opening]; if not closing then return nil end
        tokens._matches = tokens._matches or {}; local result = tokens._matches[i]
        if result == nil then
            local stack = { opening }
            for j = i + 1, #tokens do
                local token = tokens[j]; if token.kind == "symbol" then
                    local value = token.text
                    if value == "(" or value == "[" or value == "{" then table.insert(stack, value)
                    elseif value == ")" or value == "]" or value == "}" then local top = stack[#stack]; if top and ({ [")"] = "(", ["]"] = "[", ["}"] = "{" })[value] == top then table.remove(stack); if #stack == 0 then result = j; break end end end
                end
            end
            tokens._matches[i] = result or false
        end
        if result and (not limit or result <= limit) then return result end
        return nil
    end
    local function trim(value) return string.gsub(string.gsub(value, "^%s+", ""), "%s+$", "") end
    local function safeRendered(source, start, ending, rendered)
        local left, right = string.sub(source, start - 1, start - 1), string.sub(source, ending, ending)
        if string.sub(rendered, 1, 1) == "-" and left == "-" then return "(" .. rendered .. ")" end
        if string.match(rendered, "^%-?%d") and (left == "." or right == ".") then return "(" .. rendered .. ")" end
        local function word(char) if char == "" then return false end; local byte = string.byte(char); return byte >= 128 or char == "_" or char >= "a" and char <= "z" or char >= "A" and char <= "Z" or char >= "0" and char <= "9" end
        if word(string.sub(rendered, 1, 1)) and word(left) then rendered = " " .. rendered end
        if word(string.sub(rendered, -1)) and word(right) then rendered ..= " " end
        return rendered
    end
    local function sourceRange(source, tokens, first, ending)
        if not tokens[first] or not tokens[ending] then return "" end
        return string.sub(source, tokens[first].offset, tokens[ending].offset - 1)
    end
    local function editText(source, edits)
        table.sort(edits, function(a, b) if a.start == b.start then return a.ending > b.ending end; return a.start < b.start end)
        local out, at, seen = {}, 1, {}
        for _, edit in ipairs(edits) do local key = tostring(edit.start) .. ":" .. tostring(edit.ending); if edit.start >= at and edit.ending >= edit.start and not seen[key] then seen[key] = true; table.insert(out, string.sub(source, at, edit.start - 1)); table.insert(out, edit.value or ""); at = edit.ending end end
        table.insert(out, string.sub(source, at)); return table.concat(out)
    end
    local function syntax(source)
        if #source == 0 then return { ok = false, skipped = true, reason = "empty source" } end
        local ok, err = native.pcall(function() luau.compile(source, { optimizationLevel = 1, debugLevel = 1 }) end); return { ok = ok, error = not ok and clip(err, 2048) or nil }
    end
    local function knownInteger(tokens, first, ending, aliases, env)
        if not tokens[first] or first >= ending then return nil end
        local ok, value, after = expression(tokens, first, ending, aliases, env, 0)
        if ok and after == ending and native.type(value) == "number" and value % 1 == 0 and math.abs(value) <= 9007199254740991 then return value end
        return nil
    end
    local function directTokens(tokens, blockMap, first, ending)
        local direct = {}; local i = first
        while i < ending do
            local block = blockMap[i]
            if block and block.kind ~= "conditional" and block.ending and block.ending < ending then
                if block.kind == "if" or block.kind == "function" or block.kind == "while" or block.kind == "for" or block.kind == "do" or block.kind == "repeat" then table.insert(direct, i); i = block.ending + 1; continue end
            end
            table.insert(direct, i); i += 1
        end
        return direct
    end
    local function nestedControl(tokens, blockMap, first, ending, dispatcher)
        for i = first, ending - 1 do
            if isWord(tokens[i], "break") or isWord(tokens[i], "continue") then
                local nearest
                for start, block in native.pairs(blockMap) do if start < i and block.ending and block.ending > i and (block.kind == "function" or block.kind == "while" or block.kind == "for" or block.kind == "repeat") then if not nearest or start > nearest.start then nearest = { start = start, kind = block.kind } end end end
                if not nearest or nearest.start == dispatcher or nearest.kind == "function" then return tokens[i].text end
            end
        end
        return nil
    end
    local function formatBody(source, tokens, first, ending, indent)
        if first >= ending then return "" end
        local start = tokenEnd(source, tokens[first - 1]); local last = tokens[ending].offset - 1
        local value = string.sub(source, start, last)
        local lines, baseline = {}, nil
        for line in string.gmatch(value .. "\n", "([^\n]*)\n") do
            line = string.gsub(line, "\r$", "")
            local nonempty = string.match(line, "%S")
            if nonempty and not baseline then baseline = string.match(line, "^(%s*)") or "" end
            table.insert(lines, line)
        end
        if baseline and #baseline > 0 then for i, line in ipairs(lines) do if string.sub(line, 1, #baseline) == baseline then lines[i] = string.sub(line, #baseline + 1) end end end
        while #lines > 0 and trim(lines[1]) == "" do table.remove(lines, 1) end
        while #lines > 0 and trim(lines[#lines]) == "" do table.remove(lines) end
        if #lines > 0 then lines[#lines] = string.gsub(lines[#lines], "%s*;%s*$", "") end
        if indent and #indent > 0 then for i, line in ipairs(lines) do if line ~= "" then lines[i] = indent .. line end end end
        return table.concat(lines, "\n")
    end
    local function findInitial(tokens, whileIndex, name, aliases)
        for i = whileIndex - 1, math.max(1, whileIndex - 128), -1 do
            if isWord(tokens[i], "local") and tokens[i + 1] and tokens[i + 1].kind == "id" and tokens[i + 1].text == name and text(tokens, i + 2) == "=" then
                local ending = i + 3; local value, after = nil, nil
                local ok, n, nextAt = expression(tokens, i + 3, whileIndex, aliases, {}, 0)
                if ok and native.type(n) == "number" and n % 1 == 0 and math.abs(n) <= 9007199254740991 then value, after = n, nextAt else return nil end
                while tokens[after] and after < whileIndex and text(tokens, after) == ";" do after += 1 end
                if after == whileIndex then return { value = value, start = i, ending = after, declaration = true } end
                return nil
            end
            if isWord(tokens[i], "end") or isWord(tokens[i], "function") then break end
        end
        return nil
    end
    local function dispatcher(source, tokens, blockMap, aliases, whileIndex, loop)
        if not loop or loop.kind ~= "while" or not loop.doIndex or not loop.ending then return nil end
        local head = whileIndex + 1; if not tokens[head] or tokens[head].kind ~= "id" then return nil end
        local name = tokens[head].text; local op = text(tokens, head + 1); if op == "~" and text(tokens, head + 2) == "=" then op = "~=" elseif op == "<" or op == ">" then if text(tokens, head + 2) == "=" then op ..= "=" end end
        if op ~= "~=" and op ~= "<" and op ~= "<=" then return nil end
        local operand = head + ((op == "~=" or op == "<=") and 3 or 2)
        local sentinel = knownInteger(tokens, operand, loop.doIndex, aliases, {}); if sentinel == nil then return nil end
        local initial = findInitial(tokens, whileIndex, name, aliases); if not initial then return nil, "state initializer is not a nearby literal local" end
        local first = loop.doIndex + 1; while text(tokens, first) == ";" do first += 1 end
        if not isWord(tokens[first], "if") or not blockMap[first] or not blockMap[first].branches then return nil end
        local ifBlock = blockMap[first]; if ifBlock.ending >= loop.ending then return nil end
        local after = ifBlock.ending + 1; while text(tokens, after) == ";" do after += 1 end
        if after ~= loop.ending then return nil, "dispatcher loop has trailing statements" end
        local branches = ifBlock.branches; local cases, order, issues = {}, {}, {}
        for _, branch in ipairs(branches) do
            if branch.kind == "else" then return nil, "dispatcher has an else fallback" end
            if not branch.thenIndex then return nil, "dispatcher branch has no then" end
            local left = branch.index + 1; local equals = nil; local depth = 0
            for j = left, branch.thenIndex - 1 do local value = text(tokens, j); if value == "(" or value == "[" or value == "{" then depth += 1 elseif value == ")" or value == "]" or value == "}" then depth -= 1 elseif depth == 0 and value == "=" and text(tokens, j + 1) == "=" then equals = j; break end end
            if not equals then return nil, "dispatcher branch is not an integer equality" end
            local state
            if tokens[left] and tokens[left].kind == "id" and tokens[left].text == name and equals == left + 1 then state = knownInteger(tokens, equals + 2, branch.thenIndex, aliases, {})
            elseif tokens[equals + 2] and tokens[equals + 2].kind == "id" and tokens[equals + 2].text == name and equals + 3 == branch.thenIndex then state = knownInteger(tokens, left, equals, aliases, {}) end
            if state == nil then return nil, "dispatcher branch is not a constant integer equality" end
            if cases[state] then return nil, "duplicate dispatcher state " .. tostring(state) end
            local bodyStart = branch.thenIndex + 1; local ending = branch.ending; local direct = directTokens(tokens, blockMap, bodyStart, ending)
            local last = ending - 1; while last >= bodyStart and text(tokens, last) == ";" do last -= 1 end
            local assignment = nil; local localScope = false
            for _, j in ipairs(direct) do
                if isWord(tokens[j], "local") then localScope = true end
                if isWord(tokens[j], "return") then return nil, "unconditional return in dispatcher state " .. tostring(state) end
                if isWord(tokens[j], name) and text(tokens, j + 1) == "=" and not (text(tokens, j - 1) == "." or text(tokens, j - 1) == ":" or text(tokens, j - 1) == "local" or text(tokens, j - 1) == ",") then assignment = j end
            end
            if not assignment then return nil, "state " .. tostring(state) .. " has no unconditional transition" end
            local nextValue = knownInteger(tokens, assignment + 2, last + 1, aliases, { [name] = state }); if nextValue == nil then return nil, "state " .. tostring(state) .. " has a non-constant or effectful transition" end
            for j = bodyStart, ending - 1 do
                if j ~= assignment and j < assignment and isWord(tokens[j], name) then return nil, "state variable is read or written in state " .. tostring(state) end
            end
            local control = nestedControl(tokens, blockMap, bodyStart, ending, whileIndex); if control then return nil, "dispatcher state " .. tostring(state) .. " contains " .. control .. " targeting the dispatcher" end
            local case = { state = state, successor = nextValue, branch = branch, assignment = assignment, localScope = localScope, line = tokens[branch.index].line }
            cases[state] = case; table.insert(order, state)
        end
        if #order == 0 then return nil end
        local function exit(state) if op == "~=" then return state == sentinel end; if op == "<" then return state >= sentinel end; return state > sentinel end
        local current, path, visited = initial.value, {}, {}
        while not exit(current) do
            if visited[current] then return nil, "dispatcher has a cycle at state " .. tostring(current) end
            local case = cases[current]; if not case then return nil, "dispatcher reaches undefined state " .. tostring(current) end
            visited[current] = true; table.insert(path, case); current = case.successor
            if #path > #order then return nil, "dispatcher graph exceeds case count" end
        end
        if #path ~= #order then for _, state in ipairs(order) do if not visited[state] then table.insert(issues, "unreachable state " .. tostring(state)) end end; return nil, table.concat(issues, "; ") end
        local outer = nil
        for start, block in native.pairs(blockMap) do if block.kind == "do" and start < initial.start and block.ending and block.ending > loop.ending then if not outer or start > outer.start then outer = { start = start, ending = block.ending } end end end
        if outer then
            local at = outer.start + 1; while text(tokens, at) == ";" do at += 1 end
            if at ~= initial.start then outer = nil else at = initial.ending; while text(tokens, at) == ";" do at += 1 end; if at ~= whileIndex then outer = nil else at = loop.ending + 1; while text(tokens, at) == ";" do at += 1 end; if at ~= outer.ending then outer = nil end end end
        end
        local outside = false
        for i, token in ipairs(tokens) do if isWord(token, name) and not (i >= whileIndex and i <= loop.ending) and not (i >= initial.start and i < initial.ending) then outside = true; break end end
        if outside then return nil, "state variable is referenced outside the dispatcher" end
        local lineStart = tokens[whileIndex].offset; while lineStart > 1 and string.byte(source, lineStart - 1) ~= 10 do lineStart -= 1 end
        local indent = string.match(string.sub(source, lineStart, tokens[whileIndex].offset - 1), "^([ \t]*)") or ""
        if outer and not outside then indent = "" end
        local bodies = {}
        for _, case in ipairs(path) do
            local value = formatBody(source, tokens, case.branch.thenIndex + 1, case.assignment, indent)
            if value ~= "" then if case.localScope then value = indent .. "do\n" .. value .. "\n" .. indent .. "end" end; table.insert(bodies, value) end
        end
        local replacement = table.concat(bodies, "\n")
        if replacement == "" then replacement = indent .. "-- dispatcher had no statements" end
        local edits = { { start = tokens[whileIndex].offset, ending = tokenEnd(source, tokens[loop.ending]), value = replacement } }
        if not outside then
            edits[#edits + 1] = { start = tokens[initial.start].offset, ending = tokenEnd(source, tokens[initial.ending - 1]), value = "" }
            if outer then edits[#edits + 1] = { start = tokens[outer.start].offset, ending = tokenEnd(source, tokens[outer.start]), value = "" }; edits[#edits + 1] = { start = tokens[outer.ending].offset, ending = tokenEnd(source, tokens[outer.ending]), value = "" } end
        end
        local transitions, pathStates = {}, {}; for _, case in ipairs(path) do table.insert(transitions, case.state .. ":" .. case.successor); table.insert(pathStates, case.state) end
        return { edits = edits, start = whileIndex, ending = loop.ending, state = name, initial = initial.value, sentinel = sentinel, operator = op, states = #path, transitions = transitions, order = order, path = pathStates, line = tokens[whileIndex].line, confidence = "high", kind = "straight-line-state-dispatcher", note = "single constant successor per reachable state; branch scopes and nested loops preserved; no target execution" }
    end
    local function normalize(source, tokens, aliases)
        local edits, counts = {}, {}; local limit = #tokens + 1
        local function add(start, ending, value, kind)
            if not tokens[start] or not tokens[ending - 1] then return end
            local a = tokens[start].offset; local b = tokenEnd(source, tokens[ending - 1]); if b <= a then return end
            local old = string.sub(source, a, b - 1); local rendered = literal(value); if not rendered then return end; rendered = safeRendered(source, a, b, rendered); if rendered == old then return end
            table.insert(edits, { start = a, ending = b, value = rendered, kind = kind }); counts[kind] = (counts[kind] or 0) + 1
        end
        for i, token in ipairs(tokens) do
            if token.kind == "string" and not token.extra.interpolated and not token.extra.long and token.extra.escapes and token.extra.escapes > 0 and (string.find(token.text, "\\%d") or string.find(token.text, "\\x", 1, true) or string.find(token.text, "\\u", 1, true)) then
                local value = unescapeLiteral(token.text); if value ~= token.text and printable(value) then add(i, i + 1, value, "string-escapes") end
            end
            if token.text == "(" and text(tokens, i + 1) == "{" then
                local close = matching(tokens, i, limit); if close and text(tokens, close + 1) == "[" and tokens[close + 2] and tokens[close + 2].kind == "number" and text(tokens, close + 3) == "]" then
                    local ok, value, ending = expression(tokens, i, close + 4, aliases, {}, 0); if ok and ending == close + 4 and native.type(value) ~= "table" then add(i, ending, value, "table-index-constant") end
                end
            end
            if token.text == "(" and tokens[i - 1] and tokens[i - 1].kind ~= "string" and tokens[i - 1].kind ~= "number" and text(tokens, i - 1) ~= ")" and text(tokens, i - 1) ~= "]" and text(tokens, i - 1) ~= "}" and (tokens[i - 1].kind ~= "id" or text(tokens, i - 1) == "return" or text(tokens, i - 1) == "if" or text(tokens, i - 1) == "then" or text(tokens, i - 1) == "and" or text(tokens, i - 1) == "or" or text(tokens, i - 1) == "not") and tokens[i + 1] and (tokens[i + 1].kind == "number" or tokens[i + 1].kind == "string" or text(tokens, i + 1) == "-" or text(tokens, i + 1) == "+" or text(tokens, i + 1) == "not" or text(tokens, i + 1) == "#" or text(tokens, i + 1) == "{" or text(tokens, i + 1) == "(") then
                local close = matching(tokens, i, limit); if close and close > i + 2 and text(tokens, close + 1) ~= "(" and text(tokens, close + 1) ~= "[" and text(tokens, close + 1) ~= "." and text(tokens, close + 1) ~= ":" then
                    local operator = false; for j = i + 1, close - 1 do local value = text(tokens, j); if value == "+" or value == "-" or value == "*" or value == "/" or value == "%" or value == "^" or value == "=" or value == "~" or value == "<" or value == ">" or value == "and" or value == "or" or value == ".." then operator = true; break end end
                    if operator then local ok, value, ending = expression(tokens, i, close + 1, aliases, {}, 0); if ok and ending == close + 1 and native.type(value) ~= "table" then add(i, ending, value, "constant-expression") end end
                end
            end
            if token.kind == "id" then
                local qualified = staticTools.qualified(tokens, i, aliases); local methodIndex = i
                if text(tokens, i + 1) == "." or text(tokens, i + 1) == ":" then if tokens[i + 2] and tokens[i + 2].kind == "id" then methodIndex = i + 2; qualified = staticTools.qualified(tokens, methodIndex, aliases) end end
                if qualified and (qualified == "string.char" or qualified == "string.byte" or qualified == "string.len" or qualified == "string.rep" or qualified == "string.reverse" or qualified == "string.sub" or qualified == "math.floor" or qualified == "math.abs" or qualified == "math.min" or qualified == "math.max" or string.sub(qualified, 1, 6) == "bit32." or string.sub(qualified, 1, 4) == "bit.") and text(tokens, methodIndex + 1) == "(" then
                    local close = matching(tokens, methodIndex + 1, limit); if close then local ok, value, ending = expression(tokens, i, close + 1, aliases, {}, 0); if ok and ending == close + 1 and native.type(value) ~= "table" then add(i, ending, value, qualified) end end
                end
            end
            if token.kind == "string" or token.kind == "number" then
                local j = i + 1; if text(tokens, j) == "." and text(tokens, j + 1) == "." then
                    local combined, after, pieces = staticTools.concat(tokens, i, aliases, 65536); if combined and pieces >= 2 then add(i, after, combined, "constant-concatenation") end
                    local ok, value, ending = expression(tokens, i, limit, aliases, {}, 0); if ok and ending > i + 2 and native.type(value) == "string" then add(i, ending, value, "constant-concatenation") end
                end
            end
            if (token.kind == "number" or token.text == "-" or token.text == "+") and (text(tokens, i - 1) == "=" or text(tokens, i - 1) == "return") and not (text(tokens, i - 2) == "=" or text(tokens, i - 2) == "~" or text(tokens, i - 2) == "<" or text(tokens, i - 2) == ">") then
                local ok, value, ending = expression(tokens, i, limit, aliases, {}, 0); if ok and ending > i + 1 and native.type(value) == "number" then add(i, ending, value, "constant-expression") end
            end
        end
        local selected, at = {}, 1
        table.sort(edits, function(a, b) if a.start == b.start then return a.ending > b.ending end; return a.start < b.start end)
        for _, edit in ipairs(edits) do if edit.start >= at then table.insert(selected, edit); at = edit.ending end end
        if #selected == 0 then return source, {} end
        local actual = {}; for _, edit in ipairs(selected) do actual[edit.kind] = (actual[edit.kind] or 0) + 1 end
        return editText(source, selected), actual
    end
    local function patternDelimiter(pattern)
        if string.sub(pattern, 1, 5) ~= "(%d+)" then return nil end
        local at = 6
        if string.sub(pattern, at, at + 2) == "(.)" then at += 3
        elseif string.sub(pattern, at, at + 3) == "(%a)" then at += 4
        elseif string.sub(pattern, at, at) == "(" and string.sub(pattern, at + 1, at + 1) == "[" then local close = string.find(pattern, "])", at + 2, true); if not close then return nil end; at = close + 2
        else return nil end
        if string.sub(pattern, at, at + 2) ~= "([^" then return nil end
        local close = string.find(pattern, "]*)", at + 3, true); if not close then return nil end
        local delimiter = string.sub(pattern, at + 3, close - 1); if #delimiter == 2 and string.sub(delimiter, 1, 1) == "%" then delimiter = string.sub(delimiter, 2) end
        if #delimiter ~= 1 then return nil end
        local suffix = string.sub(pattern, close + 3); if suffix ~= delimiter and suffix ~= "%" .. delimiter then return nil end
        return delimiter
    end
    local function assignmentKind(tokens, first, ending, valueName, aliases)
        if first >= ending then return nil end
        if tokens[first] and tokens[first].kind == "id" and tokens[first].text == valueName and first + 1 == ending then return "string" end
        if tokens[first] and tokens[first].kind == "id" and staticTools.qualified(tokens, first, aliases) == "tonumber" and text(tokens, first + 1) == "(" and text(tokens, first + 2) == valueName and text(tokens, first + 3) == ")" and first + 4 == ending then return "number" end
        if text(tokens, first) == valueName and text(tokens, first + 1) == "=" and text(tokens, first + 2) == "=" and tokens[first + 3] and tokens[first + 3].kind == "string" and first + 4 == ending then return "boolean", unescapeLiteral(tokens[first + 3].text) end
        return nil
    end
    local function rangeRef(tokens, first, ending, name, aliases)
        if not tokens[first] or tokens[first].text ~= name or text(tokens, first + 1) ~= "[" then return nil end
        local close = matching(tokens, first + 1, ending - 1); if not close then return nil end
        local index = knownInteger(tokens, first + 2, close, aliases, {}); if index == nil then return nil end
        return index, close + 1
    end
    local function dictRef(tokens, first, ending, tableName, rangeName, aliases)
        if text(tokens, first) ~= tableName or text(tokens, first + 1) ~= "[" then return nil end
        local close = matching(tokens, first + 1, ending - 1); if not close then return nil end
        local index, after = rangeRef(tokens, first + 2, close, rangeName, aliases); if index and after == close then return index, close + 1 end
        return nil
    end
    local function splitList(tokens, first, ending)
        local list, start, depth = {}, first, 0
        for i = first, ending - 1 do local value = text(tokens, i); if value == "(" or value == "[" or value == "{" then depth += 1 elseif value == ")" or value == "]" or value == "}" then depth -= 1 elseif value == "," and depth == 0 then table.insert(list, { start = start, ending = i }); start = i + 1 end end
        if start < ending then table.insert(list, { start = start, ending = ending }) end
        return list
    end
    local function dictionaryPermutations(tokens, blockMap, aliases, tableName, entries, afterLoop)
        local ranges, swaps, covered = {}, 0, {}
        for i = afterLoop + 1, #tokens do
            if not isWord(tokens[i], "for") or not blockMap[i] or not blockMap[i].doIndex then continue end
            local vars, j = {}, i + 1
            while tokens[j] and tokens[j].kind == "id" and text(tokens, j) ~= "in" do table.insert(vars, tokens[j].text); j += 1; if text(tokens, j) == "," then j += 1 else break end end
            if #vars ~= 2 or text(tokens, j) ~= "in" or text(tokens, j + 1) ~= "ipairs" or text(tokens, j + 2) ~= "(" or text(tokens, j + 3) ~= "{" then continue end
            local rangeName = vars[2]; local close = matching(tokens, j + 3, blockMap[i].doIndex); if not close or text(tokens, close + 1) ~= ")" then continue end
            local ok, list, ending = expression(tokens, j + 3, close + 1, aliases, {}, 0); if not ok or ending ~= close + 1 or native.type(list) ~= "table" or #list == 0 or #list > 4096 then continue end
            local whileIndex = blockMap[i].doIndex + 1; while text(tokens, whileIndex) == ";" do whileIndex += 1 end
            if not isWord(tokens[whileIndex], "while") or not blockMap[whileIndex] or not blockMap[whileIndex].doIndex then continue end
            local whileBlock = blockMap[whileIndex]; local left, leftAfter = rangeRef(tokens, whileIndex + 1, whileBlock.doIndex, rangeName, aliases); if left ~= 1 or text(tokens, leftAfter) ~= "<" then continue end
            local right, rightAfter = rangeRef(tokens, leftAfter + 1, whileBlock.doIndex, rangeName, aliases); if right ~= 2 or rightAfter ~= whileBlock.doIndex then continue end
            local assignment = nil
            for q = whileBlock.doIndex + 1, whileBlock.ending - 1 do if text(tokens, q) == "=" and text(tokens, q - 1) == "]" and text(tokens, q + 1) ~= "=" then assignment = q; break end end
            if not assignment then continue end
            local bodyStart = whileBlock.doIndex + 1; local lhs = splitList(tokens, bodyStart, assignment); local rhsEnd = whileBlock.ending; while rhsEnd > assignment + 1 and text(tokens, rhsEnd - 1) == ";" do rhsEnd -= 1 end; local rhs = splitList(tokens, assignment + 1, rhsEnd)
            if #lhs ~= 4 or #rhs ~= 4 then continue end
            local function d(part) return dictRef(tokens, part.start, part.ending, tableName, rangeName, aliases) end
            local function r(part) return rangeRef(tokens, part.start, part.ending, rangeName, aliases) end
            local a, aEnd = d(lhs[1]); local b, bEnd = d(lhs[2]); local c, cEnd = d(rhs[1]); local d2, d2End = d(rhs[2]); local e, eEnd = r(lhs[3]); local f, fEnd = r(lhs[4]);
            if a ~= 1 or b ~= 2 or c ~= 2 or d2 ~= 1 or e ~= 1 or f ~= 2 or aEnd ~= lhs[1].ending or bEnd ~= lhs[2].ending or cEnd ~= rhs[1].ending or d2End ~= rhs[2].ending or eEnd ~= lhs[3].ending or fEnd ~= lhs[4].ending then continue end
            local function update(part, index, delta)
                local at, after = rangeRef(tokens, part.start, part.ending, rangeName, aliases); if at ~= index or not after then return false end
                local op = text(tokens, after); if op ~= (delta > 0 and "+" or "-") then return false end
                local n = knownInteger(tokens, after + 1, part.ending, aliases, {}); return n == math.abs(delta)
            end
            if not update(rhs[3], 1, 1) or not update(rhs[4], 2, -1) then continue end
            for _, pair in ipairs(list) do
                if native.type(pair) ~= "table" or native.type(pair[1]) ~= "number" or native.type(pair[2]) ~= "number" or pair[1] % 1 ~= 0 or pair[2] % 1 ~= 0 or pair[1] < 1 or pair[2] < pair[1] or pair[2] > 1000000 then continue end
                if swaps + (pair[2] - pair[1] + 1) / 2 > 1000000 then return ranges, swaps, covered, "range swap cap reached" end
                local leftIndex, rightIndex = pair[1], pair[2]; while leftIndex < rightIndex do entries[leftIndex], entries[rightIndex] = entries[rightIndex], entries[leftIndex]; if entries[leftIndex] then entries[leftIndex].index = leftIndex end; if entries[rightIndex] then entries[rightIndex].index = rightIndex end; leftIndex += 1; rightIndex -= 1; swaps += 1 end
                table.insert(ranges, { start = pair[1], ending = pair[2], line = tokens[i].line })
            end
            table.insert(covered, { start = i, ending = blockMap[i].ending })
        end
        return ranges, swaps, covered
    end
    local function stringCodecs(tokens, blockMap, aliases)
        local maps, branches, loops = {}, {}, {}; local search = math.min(#tokens, 12000)
        for i = 1, search - 3 do
            if isWord(tokens[i], "local") and tokens[i + 1] and tokens[i + 1].kind == "id" and text(tokens, i + 2) == "=" and text(tokens, i + 3) == "{" then
                local close = matching(tokens, i + 3, search); if close then
                    local ok, map, ending = expression(tokens, i + 3, close + 1, aliases, {}, 0)
                    if ok and ending == close + 1 and native.type(map) == "table" then
                        local size, valid, seen = 0, true, {}
                        for key, value in native.pairs(map) do
                            if native.type(key) ~= "string" or #key ~= 1 or native.type(value) ~= "number" or value % 1 ~= 0 or value < 0 or value > 84 or seen[value] then valid = false; break end
                            size += 1; seen[value] = true
                        end
                        if valid and (size == 64 or size == 85) then
                            local complete = true
                            for n = 0, size - 1 do if not seen[n] then complete = false; break end end
                            if complete then maps[tokens[i + 1].text] = { size = size, map = map, at = i } end
                        end
                    end
                end
            end
        end
        if not next(maps) then return {}, {}, {} end
        for i = 1, search do
            local block = blockMap[i]
            if isWord(tokens[i], "if") and block and block.branches then
                for _, branch in ipairs(block.branches) do
                    if branch.kind == "else" or not branch.thenIndex then continue end
                    local condition = branch.index + 1; local marker
                    if tokens[condition] and tokens[condition].kind == "id" and text(tokens, condition + 1) == "=" and text(tokens, condition + 2) == "=" and tokens[condition + 3] and tokens[condition + 3].kind == "string" and condition + 4 == branch.thenIndex then marker = unescapeLiteral(tokens[condition + 3].text) end
                    if marker and #marker == 1 then
                        local candidates = {}
                        for p = branch.thenIndex + 1, branch.ending - 1 do
                            local alphabet = tokens[p] and maps[tokens[p].text]
                            if alphabet and text(tokens, p + 1) == "[" and text(tokens, p - 1) ~= "local" then
                                local close = matching(tokens, p + 1, branch.ending)
                                if close and text(tokens, close + 1) ~= "=" then candidates[alphabet.size] = alphabet end
                            end
                        end
                        if candidates[64] or candidates[85] then
                            if candidates[64] and not candidates[85] then branches[marker] = { kind = "base64", alphabet = candidates[64] }
                            elseif candidates[85] and not candidates[64] then branches[marker] = { kind = "ascii85", alphabet = candidates[85] } end
                        end
                    end
                end
            elseif isWord(tokens[i], "for") and block and block.doIndex and block.ending then
                local owner
                for p = i + 1, block.doIndex - 1 do
                    if text(tokens, p) == "#" and tokens[p + 1] and tokens[p + 1].kind == "id" then owner = tokens[p + 1].text; break end
                end
                if owner then table.insert(loops, { start = i, ending = block.ending, owner = owner }) end
            end
        end
        local filtered = {}
        for _, loop in ipairs(loops) do
            for p = loop.start, loop.ending do
                if tokens[p] and tokens[p].kind == "string" and branches[unescapeLiteral(tokens[p].text)] then table.insert(filtered, loop); break end
            end
        end
        return maps, branches, filtered
    end

    local function decodeStringTable(value, codecs)
        if native.type(value) ~= "string" or #value == 0 then return value, nil end
        local marker = string.sub(value, 1, 1); local codec = codecs[marker]; if not codec then return value, nil end
        local data, map, out = string.sub(value, 2), codec.alphabet.map, {}; local n, pieces = #data, 0
        if codec.kind == "base64" then
            local acc, count = 0, 0
            for i = 1, n do local c = string.sub(data, i, i); local d = map[c]
                if d ~= nil then acc = acc * 64 + d; count += 1; if count == 4 then table.insert(out, string.char(math.floor(acc / 65536) % 256, math.floor(acc / 256) % 256, acc % 256)); pieces += 3; acc = 0; count = 0 end
                elseif c == "=" then if count == 2 or count == 3 then table.insert(out, string.char(math.floor(acc * (64 ^ (4 - count)) / 65536) % 256)); pieces += 1; if count == 3 then table.insert(out, string.char(math.floor(acc * 64 / 256) % 256)); pieces += 1 end end; break
                else return value, nil end
            end
            if count ~= 0 and string.find(data, "=", 1, true) == nil then return value, nil end
        else
            local i = 1
            while i <= n do local take = math.min(5, n - i + 1); if take < 2 then break end; local acc = 0
                for j = 0, 4 do local d = j < take and map[string.sub(data, i + j, i + j)] or 84; if d == nil then return value, nil end; acc = acc * 85 + d end
                if acc >= 4294967296 then return value, nil end
                local bytes = {}; for j = 1, take - 1 do bytes[j] = math.floor(acc / (256 ^ (4 - j))) % 256 end
                if #bytes > 0 then table.insert(out, string.char(table.unpack(bytes))); pieces += #bytes end; i += take
            end
        end
        if #out == 0 and n > 0 then return value, nil end
        return table.concat(out), codec.kind
    end

    local function lexicalScope(tokens, blockMap, position)
        local best = nil
        for start, block in native.pairs(blockMap) do if start < position and block.ending and block.ending > position and (not best or block.ending - start < best.ending - best.start) then best = { start = start, ending = block.ending, kind = block.kind } end end
        return best or { start = 0, ending = #tokens + 1, kind = "root" }
    end

    local function shadowedAt(tokens, blockMap, name, position, declaration)
        tokens._shadowCache = tokens._shadowCache or {}; local key = name .. ":" .. tostring(declaration); local ranges = tokens._shadowCache[key]
        if not ranges then
            ranges = {}; tokens._shadowCache[key] = ranges
            for start, block in native.pairs(blockMap) do
                if start > declaration and block.kind == "function" and block.ending then
                    local p = start + 1; while tokens[p] and text(tokens, p) ~= "(" and p < block.ending do p += 1 end
                    if text(tokens, p) == "(" then p += 1; while tokens[p] and text(tokens, p) ~= ")" do if tokens[p].kind == "id" and tokens[p].text == name then table.insert(ranges, { start = start, ending = block.ending }); break end; p += 1 end end
                end
            end
            for p = declaration + 1, #tokens - 1 do
                if isWord(tokens[p], "local") and tokens[p + 1] and tokens[p + 1].kind == "id" and tokens[p + 1].text == name then local scope = lexicalScope(tokens, blockMap, p); if scope.start > declaration then table.insert(ranges, { start = p, ending = scope.ending }) end end
            end
        end
        for _, range in ipairs(ranges) do if position > range.start and position < range.ending then return true end end
        return false
    end

    local function insideTable(tokens, position)
        local depth = 0
        for p = position - 1, 1, -1 do
            local token = tokens[p]; if token.kind == "symbol" then if token.text == "}" then depth += 1 elseif token.text == "{" then if depth == 0 then local close = matching(tokens, p, #tokens); return close ~= nil and close > position end; depth -= 1 end end
        end
        return false
    end

    local function callArgument(tokens, position)
        local previous = text(tokens, position - 1); if previous ~= "(" and previous ~= "," then return false end
        local depth = 0
        for p = position - 1, 1, -1 do
            local token = tokens[p]; if token.kind ~= "symbol" then continue end
            if token.text == ")" then depth += 1 elseif token.text == "(" then
                if depth > 0 then depth -= 1 else local before = tokens[p - 1]; if not before then return false end; if before.kind == "id" and before.text ~= "function" and before.text ~= "if" and before.text ~= "while" and before.text ~= "for" and before.text ~= "return" then return true end; return before.kind == "symbol" and (before.text == "]" or before.text == ")") end
            end
        end
        return false
    end

    local function wrapperSubstitutions(source, tokens, blockMap, aliases, getters, entries, startAt)
        local tables, edits = {}, {}; local count = 0
        for p = startAt, math.min(#tokens - 8, 40000) do
            if not (isWord(tokens[p], "local") and tokens[p + 1] and tokens[p + 1].kind == "id" and text(tokens, p + 2) == "=" and text(tokens, p + 3) == "{" and tokens[p + 4] and tokens[p + 4].kind == "id" and text(tokens, p + 5) == "=" and isWord(tokens[p + 6], "function")) then continue end
            local closing = matching(tokens, p + 3, #tokens); if not closing then continue end
            local fields, cursor = {}, p + 4
            while cursor < closing do
                if not (tokens[cursor] and tokens[cursor].kind == "id" and text(tokens, cursor + 1) == "=" and isWord(tokens[cursor + 2], "function") and text(tokens, cursor + 3) == "(") then break end
                local field, fn = tokens[cursor].text, cursor + 2; local params, q = {}, cursor + 4
                while tokens[q] and text(tokens, q) ~= ")" do if tokens[q].kind == "id" then table.insert(params, tokens[q].text) end; q += 1 end
                if text(tokens, q) == ")" and isWord(tokens[q + 1], "return") and tokens[q + 2] and getters[tokens[q + 2].text] and text(tokens, q + 3) == "(" then
                    local callClose = matching(tokens, q + 3, #tokens); local functionEnd = blockMap[fn] and blockMap[fn].ending
                    if callClose and functionEnd and (callClose + 1 == functionEnd or text(tokens, callClose + 1) == ";" and callClose + 2 == functionEnd) then
                        local getter = getters[tokens[q + 2].text]; local first, ending = q + 4, callClose; local parameter, offset
                        for index, name in ipairs(params) do
                            local zero, one = {}, {}; zero[name] = 0; one[name] = 1
                            local ok0, v0, a0 = expression(tokens, first, ending, aliases, zero, 0); local ok1, v1, a1 = expression(tokens, first, ending, aliases, one, 0)
                            if ok0 and ok1 and a0 == ending and a1 == ending and native.type(v0) == "number" and native.type(v1) == "number" and v1 - v0 == 1 then parameter = index; offset = v0; break end
                        end
                        if parameter then fields[field] = { getter = getter, parameter = parameter, offset = offset } end
                    end
                end
                if not blockMap[fn] or not blockMap[fn].ending then break end; cursor = blockMap[fn].ending + 1; if text(tokens, cursor) == "," or text(tokens, cursor) == ";" then cursor += 1 else break end
            end
            if next(fields) then local scope = lexicalScope(tokens, blockMap, p); tables[tokens[p + 1].text] = tables[tokens[p + 1].text] or {}; table.insert(tables[tokens[p + 1].text], { start = p, ending = scope.ending, fields = fields }) end
        end
        for p = startAt, #tokens - 4 do
            if tokens[p].kind ~= "id" or not tables[tokens[p].text] or text(tokens, p + 1) ~= "." or not tokens[p + 2] or tokens[p + 2].kind ~= "id" or text(tokens, p + 3) ~= "(" then continue end
            local candidates = tables[tokens[p].text]; local selected
            for _, item in ipairs(candidates) do if p > item.start and p < item.ending and item.fields[tokens[p + 2].text] and (not selected or item.start > selected.start) then selected = item end end
            if selected and not shadowedAt(tokens, blockMap, tokens[p].text, p, selected.start) then
                local field = selected.fields[tokens[p + 2].text]; local closing = matching(tokens, p + 3, #tokens); if closing then
                    local args = splitList(tokens, p + 4, closing); local arg = args[field.parameter]
                    if arg then local ok, value, ending = expression(tokens, arg.start, arg.ending, aliases, {}, 0); if ok and ending == arg.ending and native.type(value) == "number" then
                        local index = knownInteger(tokens, field.getter.first, field.getter.ending, aliases, { [field.getter.param] = value + field.offset }); local entry = index and entries[index]
                        if entry and entry.value ~= nil then local rendered = literal(entry.value); if rendered then local stop = tokenEnd(source, tokens[closing]); table.insert(edits, { start = tokens[p].offset, ending = stop, value = safeRendered(source, tokens[p].offset, stop, rendered) }); count += 1 end end
                    end end
                end
            end
        end
        return edits, count
    end

    local function dictionary(source, tokens, blockMap, aliases)
        local results, allEdits = {}, {}; local _, codecs, codecLoops = stringCodecs(tokens, blockMap, aliases)
        for i, token in ipairs(tokens) do
            if not isWord(token, "for") or not blockMap[i] or not blockMap[i].ending then continue end
            local names, j = {}, i + 1
            while tokens[j] and tokens[j].kind == "id" and text(tokens, j) ~= "in" do table.insert(names, tokens[j].text); j += 1; if text(tokens, j) == "," then j += 1 else break end end
            if #names ~= 3 or text(tokens, j) ~= "in" then continue end
            local call = j + 1; local method = call
            if text(tokens, call + 1) == "." or text(tokens, call + 1) == ":" then method = call + 2 end
            if not tokens[method] or staticTools.qualified(tokens, method, aliases) ~= "string.gmatch" or text(tokens, method + 1) ~= "(" then continue end
            local close = matching(tokens, method + 1, #tokens); if not close then continue end
            local first = method + 2; local okData, data, comma = expression(tokens, first, close, aliases, {}, 0); if not okData or native.type(data) ~= "string" or text(tokens, comma) ~= "," then continue end
            local okPattern, pattern, after = expression(tokens, comma + 1, close, aliases, {}, 0); if not okPattern or native.type(pattern) ~= "string" or after ~= close then continue end
            local delimiter = patternDelimiter(pattern); if not delimiter or #data > 4 * 1024 * 1024 then continue end
            local loop = blockMap[i]; local indexName, typeName, valueName = names[1], names[2], names[3]; local mappings, tableName = {}, nil
            for assignment = loop.doIndex + 1, loop.ending - 1 do
                if tokens[assignment].kind == "id" and text(tokens, assignment + 1) == "[" and text(tokens, assignment + 2) == "tonumber" and text(tokens, assignment + 3) == "(" and text(tokens, assignment + 4) == indexName and text(tokens, assignment + 5) == ")" and text(tokens, assignment + 6) == "]" and text(tokens, assignment + 7) == "=" then
                    local owner = tokens[assignment].text; if tableName and tableName ~= owner then continue end; tableName = owner
                    local rhs = assignment + 8; local ending = rhs
                    while ending < loop.ending and text(tokens, ending) ~= ";" and text(tokens, ending) ~= "elseif" and text(tokens, ending) ~= "else" and text(tokens, ending) ~= "end" do ending += 1 end
                    local kind, marker = assignmentKind(tokens, rhs, ending, valueName, aliases); if not kind then continue end
                    local branch, enclosing
                    for start, block in native.pairs(blockMap) do if block.kind == "if" and start > i and start < assignment and block.ending and block.ending > assignment and (not enclosing or start > enclosing) then enclosing = start; for _, item in ipairs(block.branches or {}) do if item.index < assignment and item.ending > assignment then branch = item; break end end end end
                    if branch and branch.kind ~= "else" then
                        local a = branch.index + 1; if text(tokens, a) == typeName and text(tokens, a + 1) == "=" and text(tokens, a + 2) == "=" and tokens[a + 3] and tokens[a + 3].kind == "string" then mappings[unescapeLiteral(tokens[a + 3].text)] = { kind = kind, marker = marker } end
                    elseif branch and branch.kind == "else" then mappings["*"] = { kind = kind, marker = marker } end
                end
            end
            if not tableName or not next(mappings) then continue end
            local entries, raw, types, duplicates, unknown = {}, {}, {}, 0, {}; local pos, count = 1, 0
            while pos <= #data do
                local ending = string.find(data, delimiter, pos, true); if not ending then if pos <= #data then table.insert(unknown, "unterminated dictionary record") end; break end
                local record = string.sub(data, pos, ending - 1); local digits = string.match(record, "^(%d+)"); if not digits then table.insert(unknown, "non-indexed dictionary record"); break end
                local index = tonumber(digits); local code = string.sub(record, #digits + 1, #digits + 1); local payload = string.sub(record, #digits + 2)
                if not index or index < 1 or index > 1000000 or #code ~= 1 then table.insert(unknown, "invalid dictionary index/type"); break end
                local mapping = mappings[code] or mappings["*"]; local kind = mapping and mapping.kind or "raw"; local value = payload
                if kind == "number" then value = tonumber(payload); if value == nil then kind = "raw"; table.insert(unknown, "invalid numeric dictionary entry " .. tostring(index)) end
                elseif kind == "boolean" then value = payload == (mapping.marker or "1") end
                if entries[index] ~= nil then duplicates += 1 end
                entries[index] = { index = index, type = kind, code = code, value = value, raw = payload }; raw[index] = entries[index]; types[code] = (types[code] or 0) + 1; count += 1
                if count >= 10000 then table.insert(unknown, "dictionary entry cap reached"); break end
                pos = ending + 1
            end
            if count == 0 then continue end
            local permutations, swaps, covered, permutationIssue = dictionaryPermutations(tokens, blockMap, aliases, tableName, entries, loop.ending)
            if permutationIssue then table.insert(unknown, permutationIssue) end
            local aliasesOfTable = {}; local mutation, declared, declaredAt, mutationSites = false, false, nil, {}
            for p = 1, i - 1 do if isWord(tokens[p], "local") and text(tokens, p + 1) == tableName then declared = true; declaredAt = p; break end end
            if declared then local scope = lexicalScope(tokens, blockMap, declaredAt); aliasesOfTable[tableName] = { start = declaredAt, ending = scope.ending } else mutation = true; table.insert(unknown, "dictionary table is not a local declaration; substitutions withheld") end
            local decodedCount, decodedKinds = 0, {}; for _, entry in native.pairs(entries) do if entry.type == "string" then local decoded, kind = decodeStringTable(entry.value, codecs); if kind then entry.value = decoded; entry.codec = kind; decodedCount += 1; decodedKinds[kind] = (decodedKinds[kind] or 0) + 1 end end end
            for p = loop.ending + 1, math.min(#tokens - 3, 12000) do
                if isWord(tokens[p], "local") and tokens[p + 1] and tokens[p + 1].kind == "id" and text(tokens, p + 2) == "=" and tokens[p + 3] and tokens[p + 3].kind == "id" and aliasesOfTable[tokens[p + 3].text] then
                    local nextToken = tokens[p + 4]; local boundary = not nextToken or text(tokens, p + 4) == ";" or (nextToken.kind == "id" and ({ ["local"] = true, ["for"] = true, ["if"] = true, ["while"] = true, ["do"] = true, ["return"] = true, ["end"] = true })[nextToken.text])
                    if boundary then local scope = lexicalScope(tokens, blockMap, p); if scope.kind == "do" or scope.start == (aliasesOfTable[tableName] and aliasesOfTable[tableName].start and lexicalScope(tokens, blockMap, aliasesOfTable[tableName].start).start) then aliasesOfTable[tokens[p + 1].text] = { start = p, ending = scope.ending } end end
                end
            end
            for _, codecLoop in ipairs(codecLoops) do if aliasesOfTable[codecLoop.owner] then table.insert(covered, { start = codecLoop.start, ending = codecLoop.ending }) end end
            for p = 1, #tokens do
                local binding = tokens[p].kind == "id" and aliasesOfTable[tokens[p].text]
                if binding and p > loop.ending and p > binding.start and p <= binding.ending and not (isWord(tokens[p - 1], "local") or isWord(tokens[p - 1], "function")) then
                    local assignment = text(tokens, p + 1) == "=" and not insideTable(tokens, p); local indexed = false
                    if text(tokens, p + 1) == "[" then local closeIndex = matching(tokens, p + 1, #tokens); if closeIndex and text(tokens, closeIndex + 1) == "=" then indexed = true end end
                    local passed = callArgument(tokens, p) and text(tokens, p + 1) ~= "[" and text(tokens, p + 1) ~= "." and text(tokens, p + 1) ~= ":" and text(tokens, p + 1) ~= "="
                    if assignment or indexed or passed then
                        local known = false; for _, range in ipairs(covered) do if p >= range.start and p <= range.ending then known = true; break end end
                        if not known and not shadowedAt(tokens, blockMap, tokens[p].text, p, binding.start) then mutation = true; if #mutationSites < 8 then table.insert(mutationSites, { token = p, line = tokens[p].line, name = tokens[p].text, kind = assignment and "assignment" or indexed and "indexed-write" or "passed" }) end end
                    end
                end
            end
            local getters, substitutions, wrapperCount = {}, 0, 0
            for p = 1, math.min(#tokens - 8, 16000) do
                if isWord(tokens[p], "local") and isWord(tokens[p + 1], "function") and tokens[p + 2] and tokens[p + 2].kind == "id" and text(tokens, p + 3) == "(" and tokens[p + 4] and tokens[p + 4].kind == "id" and text(tokens, p + 5) == ")" and isWord(tokens[p + 6], "return") and aliasesOfTable[text(tokens, p + 7)] and text(tokens, p + 8) == "[" then
                    local getter, param = tokens[p + 2].text, tokens[p + 4].text; local closing = matching(tokens, p + 8, #tokens); if closing and isWord(tokens[closing + 1], "end") then
                        local firstExpr, lastExpr = p + 9, closing; local occurrences = 0; for q = firstExpr, lastExpr - 1 do if text(tokens, q) == param then occurrences += 1 end end
                        if occurrences == 1 then getters[getter] = { param = param, first = firstExpr, ending = lastExpr, line = tokens[p].line } end
                    end
                end
            end
            if not mutation then
                local wrapperEdits; wrapperEdits, wrapperCount = wrapperSubstitutions(source, tokens, blockMap, aliases, getters, entries, loop.ending + 1); for _, edit in ipairs(wrapperEdits) do table.insert(allEdits, edit) end; substitutions += wrapperCount
                for p, token in ipairs(tokens) do
                    local getter = token.kind == "id" and getters[token.text]
                    if getter and p > loop.ending and text(tokens, p + 1) == "(" and not (isWord(tokens[p - 1], "function") or isWord(tokens[p - 1], "local") or text(tokens, p - 1) == "." or text(tokens, p - 1) == ":") then
                        local closing = matching(tokens, p + 1, #tokens); if closing then local ok, arg, ending = expression(tokens, p + 2, closing, aliases, {}, 0); if ok and ending == closing and native.type(arg) == "number" then
                            local index = knownInteger(tokens, getter.first, getter.ending, aliases, { [getter.param] = arg }); local entry = index and entries[index]
                            if entry and (entry.type == "string" or entry.type == "number" or entry.type == "boolean") then local value = literal(entry.value); if value then local ending = tokenEnd(source, tokens[closing]); value = safeRendered(source, token.offset, ending, value); table.insert(allEdits, { start = token.offset, ending = ending, value = value }); substitutions += 1 end end
                        end end
                    end
                end
            end
            local list = {}; for _, entry in native.pairs(entries) do local copy = {}; for k,v in native.pairs(entry) do copy[k] = v end; if native.type(entry.value) == "string" and not utf8Valid(entry.value) then copy.value = nil; copy.valueBase64 = base64Encode(entry.value); copy.encoding = "base64" elseif entry.type == "string" and entry.raw == entry.value then copy.raw = nil end; table.insert(list, copy) end; table.sort(list, function(a, b) return a.index < b.index end)
            local aliasReport = {}; for name, binding in native.pairs(aliasesOfTable) do aliasReport[name] = { start = binding.start, ending = binding.ending } end
            local result = { kind = "indexed-dictionary", table = tableName, line = token.line, delimiter = delimiter, entries = list, entryCount = count, types = types, duplicates = duplicates, substitutions = substitutions, mutation = mutation, permutations = permutations, swaps = swaps, decoded = decodedCount, codecs = decodedKinds, wrapperSubstitutions = wrapperCount, mutationSites = mutationSites, aliases = aliasReport, confidence = "high", note = "typed records, verified range permutations and alphabet codecs decoded statically; this is not full VM recovery" }
            if mutation then table.insert(unknown, "dictionary is mutated after initialization; getter substitutions withheld") end
            if #unknown > 0 then result.unresolved = unknown end
            table.insert(results, result)
        end
        if #results == 0 and next(codecs) then
            for i = 1, math.min(#tokens - 3, 12000) do
                if isWord(tokens[i], "local") and tokens[i + 1] and tokens[i + 1].kind == "id" and text(tokens, i + 2) == "=" and text(tokens, i + 3) == "{" then
                    local close = matching(tokens, i + 3, math.min(#tokens, 12000)); if not close then continue end
                    local ok, values, ending = expression(tokens, i + 3, close + 1, aliases, {}, 0); if not ok or ending ~= close + 1 or native.type(values) ~= "table" then continue end
                    local count, decodedCount, decodedKinds, entries = 0, 0, {}, {}; for index, value in native.pairs(values) do if native.type(index) == "number" and native.type(value) == "string" then count += 1; local decoded, kind = decodeStringTable(value, codecs); if kind then decodedCount += 1; decodedKinds[kind] = (decodedKinds[kind] or 0) + 1 end; entries[index] = { index = index, type = "string", raw = value, value = decoded, codec = kind } end end
                    if decodedCount < 4 then continue end
                    local tableName = tokens[i + 1].text; local permutations, swaps, covered, issue = dictionaryPermutations(tokens, blockMap, aliases, tableName, entries, close)
                    for _, codecLoop in ipairs(codecLoops) do if codecLoop.owner == tableName then table.insert(covered, { start = codecLoop.start, ending = codecLoop.ending }) end end
                    local tableScope = lexicalScope(tokens, blockMap, i); local aliasesOfTable = { [tableName] = { start = i, ending = tableScope.ending } }
                    for p = close + 1, math.min(#tokens - 3, 12000) do
                        if isWord(tokens[p], "local") and tokens[p + 1] and tokens[p + 1].kind == "id" and text(tokens, p + 2) == "=" and tokens[p + 3] and tokens[p + 3].kind == "id" and aliasesOfTable[tokens[p + 3].text] then
                            local nextToken = tokens[p + 4]; local boundary = not nextToken or text(tokens, p + 4) == ";" or (nextToken.kind == "id" and ({ ["local"] = true, ["for"] = true, ["if"] = true, ["while"] = true, ["do"] = true, ["return"] = true, ["end"] = true })[nextToken.text])
                            if boundary then local scope = lexicalScope(tokens, blockMap, p); if scope.kind == "do" or scope.start == tableScope.start then aliasesOfTable[tokens[p + 1].text] = { start = p, ending = scope.ending } end end
                        end
                    end
                    for _, codecLoop in ipairs(codecLoops) do if aliasesOfTable[codecLoop.owner] then table.insert(covered, { start = codecLoop.start, ending = codecLoop.ending }) end end
                    local mutation = false
                    for p = close + 1, #tokens do
                        local binding = tokens[p].kind == "id" and aliasesOfTable[tokens[p].text]
                        if binding and p > binding.start and p <= binding.ending and text(tokens, p + 1) == "[" then
                            local at = matching(tokens, p + 1, #tokens)
                            if at and text(tokens, at + 1) == "=" then
                                local known = false
                                for _, range in ipairs(covered) do if p >= range.start and p <= range.ending then known = true; break end end
                                if not known and not shadowedAt(tokens, blockMap, tokens[p].text, p, binding.start) then mutation = true end
                            end
                        end
                    end
                    local substitutions = 0
                    if not mutation then
                        local getters = {}
                        for p = close + 1, math.min(#tokens - 8, 16000) do
                            if isWord(tokens[p], "local") and isWord(tokens[p + 1], "function") and tokens[p + 2] and tokens[p + 2].kind == "id" and text(tokens, p + 3) == "(" and tokens[p + 4] and tokens[p + 4].kind == "id" and isWord(tokens[p + 6], "return") and aliasesOfTable[text(tokens, p + 7)] and text(tokens, p + 8) == "[" then
                                local ending = matching(tokens, p + 8, #tokens)
                                if ending and isWord(tokens[ending + 1], "end") then getters[tokens[p + 2].text] = { param = tokens[p + 4].text, first = p + 9, ending = ending } end
                            end
                        end
                        for p = close + 1, #tokens do
                            local getter = tokens[p].kind == "id" and getters[tokens[p].text]
                            if getter and text(tokens, p + 1) == "(" and not (isWord(tokens[p - 1], "function") or isWord(tokens[p - 1], "local")) then
                                local ending = matching(tokens, p + 1, #tokens)
                                if ending then
                                    local ok, arg, after = expression(tokens, p + 2, ending, aliases, {}, 0)
                                    if ok and after == ending and native.type(arg) == "number" then
                                        local index = knownInteger(tokens, getter.first, getter.ending, aliases, { [getter.param] = arg }); local entry = index and entries[index]
                                        if entry and entry.value ~= nil then
                                            local value = literal(entry.value)
                                            if value then local stop = tokenEnd(source, tokens[ending]); table.insert(allEdits, { start = tokens[p].offset, ending = stop, value = safeRendered(source, tokens[p].offset, stop, value) }); substitutions += 1 end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    local list = {}
                    for _, entry in native.pairs(entries) do
                        local copy = {}; for k,v in native.pairs(entry) do copy[k] = v end
                        if native.type(entry.value) == "string" and not utf8Valid(entry.value) then copy.value = nil; copy.valueBase64 = base64Encode(entry.value); copy.encoding = "base64" elseif entry.raw == entry.value then copy.raw = nil end
                        table.insert(list, copy)
                    end
                    table.sort(list, function(a,b) return a.index < b.index end)
                    table.insert(results, { kind = "literal-string-table", table = tableName, line = tokens[i].line, entryCount = count, decoded = decodedCount, codecs = decodedKinds, entries = list, permutations = permutations, swaps = swaps, substitutions = substitutions, mutation = mutation, confidence = "high", note = "literal string table decoded with alphabets and markers recovered from its own initializer; not full VM semantics" })
                    break
                end
            end
        end
        return results, allEdits
    end
    local function lift(source, options)
        local current, summary, unresolved = source, {}, {}; local maxPasses = 8
        local initialTokens = lex(current); local tokenCount = #initialTokens; options = options or {}; options._logicTokenCount = tokenCount
        local dictionaries, dictionaryEdits = dictionary(current, initialTokens, blocks(initialTokens), safeAliases(initialTokens))
        if #dictionaryEdits > 0 then current = editText(current, dictionaryEdits) end
        for _, entry in ipairs(dictionaries) do table.insert(summary, entry); for _, reason in ipairs(entry.unresolved or {}) do table.insert(unresolved, { kind = "dictionary", line = entry.line, reason = reason }) end end
        local cap = options.logicMaxTokens or 200000
        if tokenCount > cap then table.insert(unresolved, { kind = "limit", reason = "logic token cap reached (" .. tostring(tokenCount) .. ">" .. tostring(cap) .. "); dictionary extraction only; increase --logic-max-tokens explicitly" }); return current, summary, unresolved end
        for pass = 1, maxPasses do
            local beforePass = current
            local tokens = lex(current); local blockMap = blocks(tokens); local aliases = safeAliases(tokens); local candidates = {}
            for index, block in native.pairs(blockMap) do if block.kind == "while" then local result, reason = dispatcher(current, tokens, blockMap, aliases, index, block); if result then table.insert(candidates, result) elseif reason and tokens[index + 1] and tokens[index + 1].kind == "id" then table.insert(unresolved, { kind = "dispatcher", line = tokens[index].line, reason = reason }) end end end
            table.sort(candidates, function(a, b) return (a.ending - a.start) < (b.ending - b.start) end)
            local edits, ranges = {}, {}
            for _, result in ipairs(candidates) do
                local overlap = false; for _, range in ipairs(ranges) do if result.start <= range.ending and result.ending >= range.start then overlap = true; break end end
                if not overlap then table.insert(ranges, { start = result.start, ending = result.ending }); for _, edit in ipairs(result.edits) do table.insert(edits, edit) end; result.edits = nil; result.start = nil; result.ending = nil; table.insert(summary, result) end
            end
            if #edits > 0 then current = editText(current, edits) end
            local normalizedTokens = lex(current); local nextSource, counts = normalize(current, normalizedTokens, safeAliases(normalizedTokens))
            if nextSource ~= current then current = nextSource; for kind, count in native.pairs(counts) do local found = false; for _, entry in ipairs(summary) do if entry.kind == kind then entry.count = (entry.count or 0) + count; found = true; break end end; if not found then table.insert(summary, { kind = kind, count = count, confidence = "high", note = "constant expression folded without calling target code" }) end end end
            if current == beforePass then break end
            if pass == maxPasses then table.insert(unresolved, { kind = "limit", reason = "static recovery pass cap reached" }) end
        end
        local unique = {}; for _, entry in ipairs(unresolved) do local key = entry.kind .. ":" .. (entry.reason or ""); if not unique[key] then unique[key] = true end end
        local list = {}; for _, entry in ipairs(unresolved) do local key = entry.kind .. ":" .. (entry.reason or ""); if unique[key] == true then unique[key] = false; table.insert(list, entry) end end
        return current, summary, list
    end
    local function formatSource(source)
        if #source == 0 or #source > 4 * 1024 * 1024 then return source end
        local function split(value)
            local tokens = lex(value); local blockMap = blocks(tokens); local statementThen, statementBranch = {}, {}; for _, block in native.pairs(blockMap) do if block.kind == "if" then for _, branch in ipairs(block.branches or {}) do if branch.thenIndex then statementThen[branch.thenIndex] = true end; if branch.kind == "else" or branch.kind == "elseif" then statementBranch[branch.index] = true end end end end
            local edits, delimiters = {}, {}; local starts = { ["local"] = true, ["return"] = true, ["if"] = true, ["for"] = true, ["while"] = true, ["do"] = true, ["repeat"] = true, ["function"] = true, ["break"] = true, ["continue"] = true, ["end"] = true }
            local function gap(a, b) local at = tokenEnd(value, tokens[a]); local ending = tokens[b].offset; local between = string.sub(value, at, ending - 1); if between ~= "" and string.match(between, "^%s*$") and not string.find(between, "\n", 1, true) then return at, ending end; if between == "" then return at, ending end; return nil end
            for i, token in ipairs(tokens) do
                local current = token.text
                if current == "(" or current == "[" or current == "{" then table.insert(delimiters, current)
                elseif current == ")" or current == "]" or current == "}" then if #delimiters > 0 then table.remove(delimiters) end end
                local nextToken = tokens[i + 1]; if not nextToken or token.line ~= nextToken.line then continue end
                local splitAfter = false
                if current == ";" and #delimiters == 0 then splitAfter = true
                elseif current == "end" and starts[nextToken.text] then splitAfter = true
                elseif current == "do" and nextToken.text ~= "end" and nextToken.text ~= ";" then splitAfter = true
                elseif current == "else" and statementBranch[i] and nextToken.text ~= "end" and nextToken.text ~= ";" then splitAfter = true
                elseif current == "then" and statementThen[i] and nextToken.text ~= "end" and nextToken.text ~= "else" and nextToken.text ~= "elseif" and nextToken.text ~= ";" then splitAfter = true end
                if splitAfter then local a, b = gap(i, i + 1); if a then table.insert(edits, { start = a, ending = b, value = "\n" }) end end
                if statementBranch[i + 1] and current ~= ";" then local a, b = gap(i, i + 1); if a then table.insert(edits, { start = a, ending = b, value = "\n" }) end end
            end
            return editText(value, edits)
        end
        local function wrap(value)
            local tokens = lex(value); local edits = {}
            for i, token in ipairs(tokens) do
                if not isWord(token, "local") or isWord(tokens[i + 1], "function") then continue end
                local names, commas, j = {}, {}, i + 1
                while tokens[j] and tokens[j].kind == "id" and tokens[j].line == token.line do table.insert(names, j); j += 1; if text(tokens, j) == "," and tokens[j].line == token.line then table.insert(commas, j); j += 1 else break end end
                if #names < 8 or #commas < 7 then continue end
                local lineStart = token.offset; while lineStart > 1 and string.byte(value, lineStart - 1) ~= 10 do lineStart -= 1 end
                local lineEnd = string.find(value, "\n", token.offset, true) or #value + 1
                if lineEnd - lineStart <= 120 then continue end
                local indent = string.match(string.sub(value, lineStart, token.offset - 1), "^([ \t]*)") or ""
                for n = 8, #commas, 8 do local comma = commas[n]; local nextToken = tokens[comma + 1]; if nextToken and nextToken.line == token.line then local a = tokenEnd(value, tokens[comma]); if string.match(string.sub(value, a, nextToken.offset - 1), "^%s*$") then table.insert(edits, { start = a, ending = nextToken.offset, value = "\n" .. indent .. "  " }) end end end
            end
            return editText(value, edits)
        end
        local function indent(value)
            local comments = {}; local tokens = lex(value, comments); local protected = {}; local lineStarts = { 1 }
            for i = 1, #value do if string.byte(value, i) == 10 then table.insert(lineStarts, i + 1) end end
            local function mark(start, ending)
                local line = 1; for i = 2, #lineStarts do if lineStarts[i] <= start then line = i else break end end
                for i = line + 1, #lineStarts do if lineStarts[i] <= ending then protected[i] = true else break end end
            end
            for _, token in ipairs(tokens) do if token.kind == "string" then local ending = tokenEnd(value, token) - 1; if ending > token.offset and string.find(string.sub(value, token.offset, ending), "\n", 1, true) then mark(token.offset, ending) end end end
            for _, comment in ipairs(comments) do if comment.long then local start, eq = bracketOpen(value, comment.offset + 2); if start then local _, ending = longClose(value, start, eq); if ending then mark(comment.offset, ending) end end end end
            local stack, delimiters, seen, edits = {}, {}, {}, {}
            local function top() return stack[#stack] end
            local function depth() local count = 0; for _, item in ipairs(stack) do if item.kind ~= "conditional" then count += 1 end end; return count end
            for i, token in ipairs(tokens) do
                local current = token.text; local line = token.line
                if not seen[line] then
                    seen[line] = true
                    if not protected[line] then
                        local start = lineStarts[line] or 1; local prefix = string.sub(value, start, token.offset - 1)
                        if string.match(prefix, "^[ \t]*$") then
                            local amount = depth() + #delimiters
                            if current == "end" or current == "until" then amount -= 1 end
                            if (current == "else" or current == "elseif") and top() and top().kind == "if" then amount -= 1 end
                            if current == "do" and top() and top().waiting then amount -= 1 end
                            if current == ")" or current == "]" or current == "}" then amount -= 1 end
                            if (current == "." or current == "*" or current == "+" or current == "-" or current == "and" or current == "or") and tokens[i - 1] and tokens[i - 1].line < line then amount += 1 end
                            if text(tokens, i - 1) == "," and tokens[i - 1].line < line and #delimiters == 0 then amount += 1 end
                            local replacement = string.rep("  ", math.max(0, amount)); if prefix ~= replacement then table.insert(edits, { start = start, ending = token.offset, value = replacement }) end
                        end
                    end
                end
                if token.kind == "id" then
                    if current == "function" then table.insert(stack, { kind = "function" })
                    elseif current == "if" then if expressionIf(tokens, i) then table.insert(stack, { kind = "conditional" }) else table.insert(stack, { kind = "if" }) end
                    elseif current == "for" or current == "while" then table.insert(stack, { kind = current, waiting = true })
                    elseif current == "do" then if top() and top().waiting then top().waiting = false else table.insert(stack, { kind = "do" }) end
                    elseif current == "repeat" then table.insert(stack, { kind = "repeat" })
                    elseif current == "else" and top() and top().kind == "conditional" then table.remove(stack)
                    elseif current == "end" and (not top() or top().kind ~= "repeat") then if #stack > 0 then table.remove(stack) end
                    elseif current == "until" and top() and top().kind == "repeat" then table.remove(stack) end
                elseif current == "(" or current == "[" or current == "{" then table.insert(delimiters, current)
                elseif current == ")" or current == "]" or current == "}" then if #delimiters > 0 then table.remove(delimiters) end end
            end
            local previousBlank = false
            for line, start in ipairs(lineStarts) do
                if not seen[line] and not protected[line] then
                    local ending = lineStarts[line + 1] and lineStarts[line + 1] - 1 or #value + 1; local content = string.sub(value, start, ending - 1)
                    if content == "" or string.match(content, "^[ \t\r]*$") then if previousBlank and ending <= #value then table.insert(edits, { start = start, ending = ending + 1, value = "" }) elseif content ~= "" then table.insert(edits, { start = start, ending = ending, value = "" }) end; previousBlank = true else previousBlank = false end
                else previousBlank = false end
            end
            return editText(value, edits)
        end
        local value = split(source); value = wrap(value); value = indent(value); return value
    end
    local function linkedLiteral(source, offset)
        local tokens = lex(source); local literalIndex, variable = nil, nil
        for i, token in ipairs(tokens) do if token.kind == "string" and token.offset == offset then literalIndex = i; break end end
        if not literalIndex then return false end
        if text(tokens, literalIndex - 1) == "=" and tokens[literalIndex - 2] and tokens[literalIndex - 2].kind == "id" then variable = tokens[literalIndex - 2].text end
        local loaders = { loadstring = true, load = true }
        for i, token in ipairs(tokens) do if token.kind == "id" and text(tokens, i + 1) == "=" and (text(tokens, i + 2) == "loadstring" or text(tokens, i + 2) == "load") then loaders[token.text] = true end end
        for i, token in ipairs(tokens) do
            if token.kind == "id" and loaders[token.text] and (text(tokens, i + 1) == "(" or tokens[i + 1] and tokens[i + 1].kind == "string") then
                local close = text(tokens, i + 1) == "(" and matching(tokens, i + 1, #tokens) or nil
                if close and literalIndex > i and literalIndex < close then return true end
                if not close and i + 1 == literalIndex then return true end
                if close and variable then for j = i + 2, close - 1 do if text(tokens, j) == variable then return true end end end
            end
        end
        return false
    end
    local function recover(source, options, scan)
        options = options or {}; options._logicTokenCount = nil; local rootSyntax = scan and scan.syntax or syntax(source); local candidates = {}; local values = options._logicValues or {}
        local function visit(node, chain, linked)
            for _, entry in ipairs(node.decoded or {}) do
                local value = entry.text or values[entry.sha256]; local nextChain = {}; for _, edge in ipairs(chain) do table.insert(nextChain, edge) end
                table.insert(nextChain, { method = entry.kind, from = entry.from, to = entry.to, sha256 = entry.sha256, bytes = entry.bytes, line = entry.line, offset = entry.offset, confidence = entry.confidence })
                local linkedHere = linked or (node.nodeId == "root" and linkedLiteral(source, entry.offset))
                if value and #value > 0 and utf8Valid(value) then
                    local compiled = entry.scan and entry.scan.syntax or syntax(value)
                    if compiled.ok and (staticTools.literal(value) or #value >= 32) then table.insert(candidates, { node = entry.to, depth = #nextChain, bytes = #value, sha256 = entry.sha256, syntax = compiled, metrics = entry.scan and entry.scan.metrics or nil, linked = linkedHere, chain = nextChain, preview = clip(value, 160), value = value }) end
                end
                if entry.scan then visit(entry.scan, nextChain, linkedHere) end
            end
        end
        if scan then visit(scan, {}, false) end
        table.sort(candidates, function(a, b) if a.linked ~= b.linked then return a.linked end; if a.depth ~= b.depth then return a.depth > b.depth end; return a.bytes > b.bytes end)
        local linked = {}; for _, candidate in ipairs(candidates) do if candidate.linked then table.insert(linked, candidate) end end
        local selected = nil
        if #linked == 1 then selected = linked[1] elseif #linked > 1 then local first = linked[1]; local ambiguous = false; for i = 2, #linked do if linked[i].depth == first.depth and linked[i].bytes == first.bytes then ambiguous = true end end; if not ambiguous then selected = first end
        elseif not rootSyntax.ok and #candidates > 0 then selected = candidates[1] end
        local base = selected and selected.value or source; local current, transformations, unresolved = base, {}, {}
        if not selected and not rootSyntax.ok then table.insert(unresolved, { kind = "syntax", reason = "root syntax is invalid; logic recovery skipped rather than silently sanitizing input" })
        elseif #base > 4 * 1024 * 1024 then table.insert(unresolved, { kind = "limit", reason = "logic recovery byte safety cap reached (4MiB)" })
        else current, transformations, unresolved = lift(base, options) end
        local changed = current ~= base; local coverage = {}; local dispatcherCount, dictionaryCount, dictionarySubstitutions, constantCount = 0, 0, 0, 0
        for _, item in ipairs(transformations) do if item.kind == "straight-line-state-dispatcher" then dispatcherCount += 1; table.insert(coverage, "straight-line dispatcher") elseif item.kind == "indexed-dictionary" then dictionaryCount += 1; dictionarySubstitutions += item.substitutions or 0; if not table.find(coverage, "indexed dictionary") then table.insert(coverage, "indexed dictionary") end else constantCount += item.count or 1; if not table.find(coverage, "constant expressions") then table.insert(coverage, "constant expressions") end end end
        if selected then table.insert(coverage, "decoded source") end
        if (changed or selected) and (options._logicTokenCount or 0) <= (options.logicMaxTokens or 200000) then local formatted = formatSource(current); if formatted ~= current then current = formatted; changed = true; table.insert(transformations, { kind = "readable-formatting", count = 1, confidence = "high", note = "whitespace and statement boundaries only; string/comment contents preserved" }) end end
        local status = "no-recovery"; local confidence = "none"
        if dispatcherCount > 0 or dictionarySubstitutions > 0 then status = "recovered"; confidence = "high"
        elseif selected then status = "decoded"; confidence = selected.linked and "medium" or "heuristic"
        elseif constantCount > 0 then status = "normalized"; confidence = "medium"
        elseif dictionaryCount > 0 then status = "partial"; confidence = "medium"
        elseif not rootSyntax.ok then status = "unsupported" end
        if #linked > 1 and not selected then table.insert(unresolved, { kind = "ambiguous", reason = "multiple linked syntax-valid decoded sources; none selected" }) end
        local outputSyntax = syntax(current); if not outputSyntax.ok and (changed or selected) then table.insert(unresolved, { kind = "syntax", reason = outputSyntax.error or "recovered output did not compile" }); status = "partial"; confidence = "low" end
        if not selected and rootSyntax.ok == false and #candidates == 0 and #unresolved == 0 then table.insert(unresolved, { kind = "syntax", reason = "root syntax is invalid and no syntax-valid decoded source was recovered" }) end
        local tokens = lex(current); local runtime = {}; local names = { loadstring = true, load = true, require = true, HttpGet = true, HttpGetAsync = true, HttpPost = true, HttpPostAsync = true, request = true, http_request = true, FireServer = true, InvokeServer = true, getfenv = true, setfenv = true }
        for _, token in ipairs(tokens) do if token.kind == "id" and names[token.text] and not runtime[token.text] then runtime[token.text] = true; table.insert(unresolved, { kind = "runtime-dependency", name = token.text, reason = "static reference only; target call was not executed" }) end end
        local metrics = selected and selected.metrics or nil
        if dispatcherCount == 0 and metrics and (metrics.numericBranches or 0) > 20 then table.insert(unresolved, { kind = "control-flow", reason = "numeric/VM-like branches remain; instruction semantics were not verified" }) end
        local candidateList = {}; for _, candidate in ipairs(candidates) do table.insert(candidateList, { node = candidate.node, depth = candidate.depth, bytes = candidate.bytes, sha256 = candidate.sha256, syntax = candidate.syntax, linked = candidate.linked, chain = candidate.chain, preview = candidate.preview, selected = candidate == selected }) end
        local output = { status = status, confidence = confidence, coverage = coverage, executed = false, inputSyntax = rootSyntax, syntax = outputSyntax, sourceHash = sha256(current), sourceBytes = #current, tokenCount = options._logicTokenCount, logicMaxTokens = options.logicMaxTokens or 200000, changed = changed or selected ~= nil, selectedNode = selected and selected.node or nil, transformations = transformations, candidates = candidateList, unresolved = unresolved, note = "Static source recovery only; no target execution, universal decryption, vendor proof or full VM semantics are claimed." }
        if selected then output.decodedChain = selected.chain; output.origin = "decoded" else output.origin = "root" end
        if options.captureSource ~= false and (changed or selected) then output.source = current end
        if changed or selected then output._source = current end
        return output
    end
    L.expression = expression
    L.blocks = blocks
    L.tokenEnd = tokenEnd
    L.literal = literal
    L.lift = lift
    L.recover = recover
    L.syntax = syntax
    L.safeAliases = safeAliases
    L.stringCodecs = stringCodecs
    L.decodeStringTable = decodeStringTable
    return L
end)()

local redactURL

staticTools.repairHeader = function(source, enabled)
    if enabled ~= true then return source, nil end
    local lines, edits, offset = {}, {}, 1
    for line in string.gmatch(source, "[^\n]*\n?") do
        if line == "" then break end
        local text = string.gsub(line, "\r?\n$", ""); local replacement
        if #lines == 0 and string.match(text, "^TRO ON TOP[ \t\r]*$") then replacement = "-- " .. text
        elseif #lines < 4 and string.match(text, "^%-[ \t]+%-[ \t]+This File Was Obfuscated By LeakD") then replacement = "--" .. string.sub(text, 4) end
        if replacement then table.insert(edits, { kind = "watermark", line = #lines + 1, offset = offset, original = text, replacement = replacement, reason = "recognized malformed watermark; original preserved" }) end
        table.insert(lines, replacement and (replacement .. (string.match(line, "\r?\n$") or "")) or line); offset += #line
        if #lines >= 4 then break end
    end
    if #edits == 0 then return source, nil end
    local prefix = table.concat(lines); local repaired = prefix .. string.sub(source, offset)
    local malformedLeakD = false; for _, item in ipairs(edits) do if string.find(item.original, "LeakD", 1, true) then malformedLeakD = true end end
    if malformedLeakD then
        local tokens, operatorEdits, numberEdits = lex(repaired), {}, {}
        for i = 1, #tokens - 1 do
            local token, nextToken = tokens[i], tokens[i + 1]
            if token.kind == "symbol" and (token.text == "<" or token.text == ">" or token.text == "~") and nextToken.kind == "symbol" and nextToken.text == "=" then
                local gap = string.sub(repaired, token.endOffset, nextToken.offset - 1)
                if gap ~= "" and string.match(gap, "^[ \t]+$") then table.insert(operatorEdits, { start = token.endOffset, ending = nextToken.offset, value = "", line = token.line }) end
            end
            if token.kind == "number" and string.match(token.text, "[eE]$") and nextToken.kind == "symbol" and (nextToken.text == "-" or nextToken.text == "+") and tokens[i + 2] and tokens[i + 2].kind == "number" and string.match(tokens[i + 2].text, "^%d+$") then
                local after = tokens[i + 2]; local gap1 = string.sub(repaired, token.endOffset, nextToken.offset - 1); local gap2 = string.sub(repaired, nextToken.endOffset, after.offset - 1)
                if string.match(gap1, "^[ \t]+$") and string.match(gap2, "^[ \t]*$") then table.insert(numberEdits, { start = token.endOffset, ending = after.endOffset, value = nextToken.text .. after.text, line = token.line }) end
            end
        end
        if #operatorEdits > 0 or #numberEdits > 0 then
            local all = {}; for _, item in ipairs(operatorEdits) do table.insert(all, item) end; for _, item in ipairs(numberEdits) do table.insert(all, item) end
            table.sort(all, function(a,b) return a.start > b.start end); for _, item in ipairs(all) do repaired = string.sub(repaired, 1, item.start - 1) .. item.value .. string.sub(repaired, item.ending) end
            if #operatorEdits > 0 then table.insert(edits, { kind = "operator-spacing", count = #operatorEdits, reason = "recognized LeakD formatter split <=, >= and ~= into two tokens; strings/comments excluded", original = "< = / > = / ~ =", replacement = "<= / >= / ~=", samples = { { line = operatorEdits[1].line } } }) end
            if #numberEdits > 0 then table.insert(edits, { kind = "scientific-notation-spacing", count = #numberEdits, reason = "recognized LeakD formatter split numeric exponent signs; strings/comments excluded", original = "5e - 1", replacement = "5e-1", samples = { { line = numberEdits[1].line } } }) end
        end
    end
    local originalSyntax, repairedSyntax = staticTools.logic.syntax(source), staticTools.logic.syntax(repaired)
    return repaired, { originalBytes = #source, originalSha256 = sha256(source), repairedBytes = #repaired, repairedSha256 = sha256(repaired), edits = edits, syntax = { original = originalSyntax, repaired = repairedSyntax } }
end

local function scanSource(source, options, depth, nodeId)
    options = options or {}; if options.decodeDepth == nil then options.decodeDepth = 16 end; depth = depth or 0; nodeId = nodeId or "root"
    if depth == 0 then staticTools.reset(options) end
    local originalSource = source; local header; source, header = staticTools.repairHeader(source, options.repairHeaders)
    local limits = staticTools.limits(options); local comments = {}; local binarySource = #source > 0 and not printable(source) and (staticTools.magic(source) ~= nil or string.find(source, "\0", 1, true) ~= nil or not utf8Valid(source))
    local tokens = binarySource and {} or lex(source, comments); local maxScan = options.maxScan or 0
    local function room(list) return maxScan == 0 or #list < maxScan end
    local result = { source = sourceInfo(originalSource, options.captureSource), syntax = {}, findings = {}, services = {}, instances = {}, urls = {}, assets = {}, lookups = {}, calls = {}, loops = {}, encoded = {}, decoded = {}, obfuscation = {}, antiTamper = {}, evidence = {}, protection = {}, counts = {}, depth = depth, nodeId = nodeId }
    if header then result.headerRepair = header; if options.deobfuscate then result._repairedSource = source end end
    if depth == 0 then
        staticTools.artifact(options, "root", nil, "source", source, 1, 1, 0, nil)
        result.pipeline = options._pipeline; result.artifacts = options._artifacts; result.decodeBudget = options._decodeBudget; result.decodeLimits = limits
    end
    table.insert(options._scanResults, result)
    if binarySource then result.syntax = { ok = false, skipped = true, reason = "binary input; not Luau source" }
    elseif header and header.syntax and header.syntax.repaired then result.syntax = header.syntax.repaired
    else local ok, err = native.pcall(function() luau.compile(source, { optimizationLevel = 1, debugLevel = 1 }) end); result.syntax.ok = ok; if not ok then result.syntax.error = clip(err, 2048) end end
    local counts, seenURL, seenService, seenInstance, seenAsset, seenCall, seenIndicator, seenAnti = {}, {}, {}, {}, {}, {}, {}, {}
    local metrics = { strings = 0, longStrings = 0, numbers = 0, escapes = 0, concatenations = 0, interpolations = 0, calls = 0, unconditionalLoops = 0, maxRepeatedCalls = 0 }
    result.metrics = metrics
    local aliases, aliasEntries = staticTools.aliases(tokens)
    local function attach(entry, value, fresh, recurse)
        if not entry then return end
        if room(result.decoded) then table.insert(result.decoded, entry) end
        if fresh and recurse ~= false and depth < limits.depth and (printable(value) or staticTools.magic(value)) then entry.scan = scanSource(value, options, depth + 1, entry.to) end
    end
    local function stage(kind, input, value, meta, recurse)
        meta = meta or {}; if not options.decode then staticTools.candidateEdge(options, result, nodeId, kind, input, value, meta); return nil end
        local entry, fresh = staticTools.transform(options, result, nodeId, kind, input, value, meta); attach(entry, value, fresh, recurse)
        if entry and not printable(value) and not staticTools.magic(value) and (kind == "base64" or kind == "hex" or kind == "base32" or kind == "ascii85" or kind == "percent") then staticTools.evidence(result, options, "unknown", "binary data", meta.line or 1, meta.offset or 1, "no supported signature; not proof of encryption", "unknown", "observed", "not transformed") end
        if entry and options.xorKey and kind ~= "xor" and not options._xorApplied[entry.sha256] then
            options._xorApplied[entry.sha256] = true; local xorValue = staticTools.xor(value, options.xorKey)
            local xorEntry, xorFresh = staticTools.transform(options, result, entry.to, "xor", value, xorValue, { line = meta.line, offset = meta.offset, depth = (result.depth or 0) + 1, confidence = "observed", detail = "repeating XOR with supplied key; plaintext not verified", keySha256 = sha256(options.xorKey), keyBytes = #options.xorKey })
            if xorEntry then if room(result.decoded) then table.insert(result.decoded, xorEntry) end; if xorFresh and depth + 1 < limits.depth and (printable(xorValue) or staticTools.magic(xorValue)) then xorEntry.scan = scanSource(xorValue, options, depth + 2, xorEntry.to) end end
        end
        return entry
    end
    if binarySource then
        local entry, output, fresh = staticTools.binary(options, result, nodeId, source, { line = 1, offset = 1 })
        if entry then attach(entry, output, fresh, true) elseif not staticTools.magic(source) then staticTools.evidence(result, options, "unknown", "binary data", 1, 1, "no supported signature; not proof of encryption", "unknown", "observed", "not transformed") end
    elseif staticTools.rawCandidate(source, result.syntax.ok, depth) then
        if (options.decodeBytes and options.decodeBytes > 0 and #source > options.decodeBytes) or #source > limits.outputBytes * 2 then
            staticTools.evidence(result, options, "limit", "raw input safety cap", 1, 1, "raw encoded input exceeds configured static safety limit", "limit", "observed", "configured static limit")
        else
            local kind, value, binary, confidence, detail = staticTools.candidate(source, {})
            if kind then
                if room(result.encoded) then table.insert(result.encoded, { kind = kind, line = 1, offset = 1, bytes = #source, decodedBytes = #value, binary = binary, confidence = confidence, detail = detail }) end
                stage(kind, source, value, { line = 1, offset = 1, confidence = confidence, detail = detail }, true)
            end
        end
    end
    local lastCall, callRun = nil, 0
    local function indicator(name, line, detail)
        if not seenIndicator[name] and room(result.obfuscation) then
            seenIndicator[name] = true; table.insert(result.obfuscation, { name = name, line = line, detail = detail or "heuristic only" })
        end
    end
    local function anti(name, line, kind)
        local key = name .. ":" .. tostring(line)
        if not seenAnti[key] and room(result.antiTamper) then seenAnti[key] = true; table.insert(result.antiTamper, { name = name, line = line, kind = kind or "indicator", confidence = "heuristic" }) end
        if kind ~= "message" then staticTools.evidence(result, options, "anti-tamper", name, line, 1, "static anti-tamper indicator; not proof of bypass or detection", kind == "api" and "protection" or kind or "protection", "heuristic", "static reference only") end
    end
    for i, token in ipairs(tokens) do
        if token.kind == "id" and WATCH[token.text] then
            local meta = WATCH[token.text]
            local following = tokens[i + 1]
            local called = following and following.text == "("
            counts[token.text] = (counts[token.text] or 0) + 1
            if room(result.findings) then
                table.insert(result.findings, { name = token.text, line = token.line, kind = called and "call" or "reference", category = meta.category, severity = meta.severity, status = meta.status })
            end
        end
        if token.kind == "id" and (token.text == "GetService" or token.text == "new") then
            local a, b = tokens[i + 1], tokens[i + 2]
            if a and a.text == "(" and b and b.kind == "string" then
                local value = unescapeLiteral(b.text)
                if token.text == "GetService" and not seenService[value] and room(result.services) then
                    seenService[value] = true; table.insert(result.services, { name = value, line = token.line })
                elseif token.text == "new" and tokens[i - 1] and tokens[i - 1].text == "." and tokens[i - 2] and tokens[i - 2].text == "Instance" and not seenInstance[value] and room(result.instances) then
                    seenInstance[value] = true; table.insert(result.instances, { name = value, line = token.line })
                end
            end
        end
        if token.kind == "id" and tokens[i + 1] and tokens[i + 1].text == "(" then
            local prev, owner = tokens[i - 1], tokens[i - 2]
            local qualified = prev and (prev.text == "." or prev.text == ":") and owner and owner.kind == "id" and (owner.text .. prev.text .. token.text) or token.text
            local resolved = staticTools.qualified(tokens, i, aliases)
            metrics.calls += 1
            if qualified == lastCall then callRun += 1 else lastCall, callRun = qualified, 1 end
            if callRun > metrics.maxRepeatedCalls then metrics.maxRepeatedCalls = callRun end
            if seenCall[qualified] then
                local entry = seenCall[qualified]; entry.count += 1
                if entry.lines[#entry.lines] ~= token.line then table.insert(entry.lines, token.line) end
            elseif room(result.calls) then
                local entry = { name = qualified, resolved = resolved ~= qualified and resolved or nil, line = token.line, lines = { token.line }, count = 1, kind = prev and prev.text == ":" and "method" or "call" }
                seenCall[qualified] = entry; table.insert(result.calls, entry)
            end
            if token.text == "WaitForChild" or token.text == "FindFirstChild" or token.text == "FindFirstChildOfClass" or token.text == "FindFirstChildWhichIsA" or token.text == "FindFirstDescendant" then
                local arg = tokens[i + 2]
                if arg and arg.kind == "string" and room(result.lookups) then table.insert(result.lookups, { method = token.text, name = unescapeLiteral(arg.text), line = token.line }) end
            end
        end
        if token.kind == "id" and tokens[i - 1] and tokens[i - 1].text == "." and tokens[i - 2] then
            local owner = tokens[i - 2].text
            if (owner == "string" and (token.text == "char" or token.text == "byte")) or (owner == "bit32" and (token.text == "bxor" or token.text == "band" or token.text == "bor")) or (owner == "table" and token.text == "concat") then
                local name = owner .. "." .. token.text
                indicator(name, token.line, "string/bit operation may build data; not proof of obfuscation")
                if room(result.findings) then table.insert(result.findings, { name = name, line = token.line, kind = "obfuscation_indicator", category = "encoding", severity = "medium", status = "native" }) end
            end
        end
        if token.kind == "id" and token.text == "while" and tokens[i + 1] and (tokens[i + 1].text == "true" or tokens[i + 1].text == "1") and tokens[i + 2] and tokens[i + 2].text == "do" then
            metrics.unconditionalLoops += 1
            if room(result.loops) then table.insert(result.loops, { kind = "unconditional_while", line = token.line, note = "may still contain a break or return" }) end
            indicator("unconditional_while", token.line, "while true/1 do; may still contain break or return")
        end
        if token.kind == "id" then
            if token.text == "rawequal" or token.text == "getmetatable" or token.text == "setmetatable" then anti(token.text, token.line, "metatable") elseif ANTI_TAMPER[token.text] then anti(token.text, token.line, "api") end
            if token.text == "LPH_CRASH" or token.text == "LPH_ENCSTR" or token.text == "LPH_ENCFUNC" then anti(token.text, token.line, "vm_marker") end
            if token.text == "tick" or token.text == "elapsedTime" then anti(token.text, token.line, "timing") end
            if tokens[i - 1] and (tokens[i - 1].text == "." or tokens[i - 1].text == ":") and tokens[i - 2] then
                local owner = tokens[i - 2].text
                if owner == "debug" and (token.text == "info" or token.text == "traceback") then anti("debug." .. token.text, token.line, "debug") end
                if owner == "os" and (token.text == "clock" or token.text == "time") then anti("os." .. token.text, token.line, "timing") end
                if owner == "DateTime" and token.text == "now" then anti("DateTime.now", token.line, "timing") end
                if owner == "workspace" and token.text == "GetServerTimeNow" then anti("workspace:GetServerTimeNow", token.line, "timing") end
                if owner == "game" and (token.text == "PlaceId" or token.text == "GameId" or token.text == "JobId" or token.text == "CreatorId") then anti("game." .. token.text, token.line, "identity") end
                if owner == "RunService" and (token.text == "IsStudio" or token.text == "IsRunning") then anti("RunService:" .. token.text, token.line, "context") end
            end
            local lower = string.lower(token.text)
            if lower == "opcode" or lower == "opcodes" or lower == "dispatch" or lower == "dispatcher" or lower == "instruction" or lower == "instructions" then indicator("VM dispatcher identifier", token.line, "identifier only; no verified VM or decoder") end
            local lowerName = string.lower(token.text)
            for _, marker in ipairs({ "luraph", "ironbrew", "moonsec", "psu", "prometheus", "aztup", "vmprotect", "obfuscator", "wearedevs" }) do if string.find(lowerName, marker, 1, true) then indicator(marker .. " identifier", token.line, "identifier only; not a verified decoder") end end
            if lowerName == "xor" or lowerName == "aes" or lowerName == "rc4" or lowerName == "chacha20" or lowerName == "decrypt" then indicator(lowerName .. " identifier", token.line, "cipher identifier only; key and mode must be known") end
            if string.find(token.text, "_HOOKOP", 1, true) or string.find(token.text, "CODER_", 1, true) then indicator("hook-op instrumentation", token.line, "operator instrumentation names; not proof of a VM") end
            if token.text == "loadstring" or token.text == "getfenv" or token.text == "setfenv" then indicator(token.text, token.line, "dynamic environment or code") end
        end
        if token.kind == "id" and staticTools.qualified(tokens, i, aliases) == "string.char" and tokens[i + 1] and tokens[i + 1].text == "(" then
            local value, ending, count = staticTools.char(tokens, i, aliases)
            if value and count > 0 then
                indicator("string.char literal", token.line, "constant string.char sequence resolved statically")
                local start = tokens[i - 1] and (tokens[i - 1].text == "." or tokens[i - 1].text == ":") and tokens[i - 2] and tokens[i - 2].kind == "id" and i - 2 or i
                local combined, after, pieces = staticTools.concat(tokens, start, aliases, limits.outputBytes)
                if combined and pieces >= 2 then
                    staticTools.evidence(result, options, "fold", "constant concatenation", token.line, token.offset, tostring(pieces) .. " constant pieces", "string-construction", "observed", "static constant folding")
                    if options.decode then stage("constant-concat", string.sub(source, tokens[start].offset, tokens[after - 1].endOffset - 1), combined, { line = token.line, offset = token.offset, confidence = "observed", detail = "constant concatenation" }, staticTools.literal(combined) or staticTools.magic(combined) ~= nil) end
                elseif not (start > 2 and tokens[start - 1].text == "." and tokens[start - 2].text == ".") and options.decode then
                    stage("string.char", string.sub(source, tokens[start].offset, tokens[ending - 1].endOffset - 1), value, { line = token.line, offset = token.offset, confidence = "observed", detail = "constant string.char" }, staticTools.literal(value) or staticTools.magic(value) ~= nil)
                end
            end
        end
        if token.kind == "number" then metrics.numbers += 1 end
        if token.kind == "symbol" and token.text == "." and tokens[i + 1] and tokens[i + 1].text == "." then metrics.concatenations += 1 end
        if token.kind == "string" then
            local text = token.extra and token.extra.long and token.text or unescapeLiteral(token.text)
            metrics.strings += 1
            if #text >= 512 then metrics.longStrings += 1 end
            if token.extra and token.extra.escapes then metrics.escapes += token.extra.escapes end
            if token.extra and token.extra.interpolated then metrics.interpolations += 1 end
            for url in string.gmatch(text, "https?://[^%s\"'<>]+") do
                while #url > 0 and string.find(".,;)]}", string.sub(url, -1), 1, true) do url = string.sub(url, 1, -2) end
                if not seenURL[url] and room(result.urls) then seenURL[url] = true; table.insert(result.urls, { url = redactURL and redactURL(url) or url, line = token.line }) end
            end
            for asset in string.gmatch(text, "rbx[a-z]*://[^%s\"'<>]+") do
                if not seenAsset[asset] and room(result.assets) then seenAsset[asset] = true; table.insert(result.assets, { value = asset, line = token.line }) end
            end
            if token.extra and token.extra.escapes and token.extra.escapes >= 6 then
                if room(result.encoded) then table.insert(result.encoded, { kind = "escaped_literal", line = token.line, offset = token.offset, escapes = token.extra.escapes, bytes = #text }) end
                indicator("escaped_literal", token.line, "six or more escapes in one literal")
                if options.decode and text ~= token.text then stage("luau-escapes", token.text, text, { line = token.line, offset = token.offset, confidence = "observed", detail = "Luau literal escapes" }, staticTools.literal(text) or staticTools.magic(text) ~= nil) end
            end
            if token.extra and token.extra.interpolated then indicator("interpolation", token.line, "interpolated expressions are not evaluated by static scan") end
            if #text <= 2048 and antiMessage(text) then anti(clip(text, 160), token.line, "message"); staticTools.evidence(result, options, "message", clip(text, 120), token.line, token.offset, "anti-tamper-like message; not proof of behavior", "protection", "heuristic", "string content only") end
            local combined, after, pieces = staticTools.concat(tokens, i, aliases, limits.outputBytes)
            if combined and pieces >= 2 then
                staticTools.evidence(result, options, "fold", "constant concatenation", token.line, token.offset, tostring(pieces) .. " constant pieces", "string-construction", "observed", "static constant folding")
                if options.decode then stage("constant-concat", string.sub(source, token.offset, tokens[after - 1].endOffset - 1), combined, { line = token.line, offset = token.offset, confidence = "observed", detail = "constant concatenation" }, staticTools.literal(combined) or staticTools.magic(combined) ~= nil) end
            end
            if options.decodeBytes and options.decodeBytes > 0 and #text > options.decodeBytes then
                staticTools.evidence(result, options, "limit", "literal byte limit", token.line, token.offset, "literal skipped by --decode-bytes", "limit", "observed", "configured static limit")
            elseif #text <= limits.outputBytes * 2 then
                local hint = staticTools.hint(tokens, i); local kind, decoded, binary, confidence, detail = staticTools.candidate(text, hint)
                if kind then
                    if room(result.encoded) then table.insert(result.encoded, { kind = kind, line = token.line, offset = token.offset, bytes = #text, decodedBytes = #decoded, binary = binary, confidence = confidence, detail = detail, format = binary and staticTools.magic(decoded) or nil }) end
                    local entry = stage(kind, text, decoded, { line = token.line, offset = token.offset, confidence = confidence, detail = detail, format = binary and staticTools.magic(decoded) or nil }, true)
                    if hint.compression and binary and not staticTools.magic(decoded) then
                        staticTools.evidence(result, options, "format", hint.compression .. " context", token.line, token.offset, "compression API reference; no reliable magic or safe output size", "compression", "heuristic", "context only; not decompressed")
                        if options.decode and entry then staticTools.edge(options, { from = entry.to, method = "decompress:" .. hint.compression, status = "unsupported", inputBytes = #decoded, inputSha256 = sha256(decoded), format = hint.compression, line = token.line, offset = token.offset, depth = depth, confidence = "heuristic", detail = "no reliable magic or safe output size; static decompression not attempted" }) end
                    end
                end
            else
                staticTools.evidence(result, options, "limit", "literal output safety cap", token.line, token.offset, "literal exceeds conservative static decode input cap", "limit", "observed", "configured static safety limit")
            end
        end
    end
    if metrics.longStrings >= 3 then indicator("many_long_strings", 1, tostring(metrics.longStrings) .. " literals >= 512 bytes") end
    if metrics.numbers >= 150 and metrics.numbers > metrics.strings * 3 then indicator("numeric_heavy", 1, tostring(metrics.numbers) .. " numeric literals") end
    if metrics.concatenations >= 20 then indicator("heavy_concatenation", 1, tostring(metrics.concatenations) .. " concatenation operators") end
    if metrics.unconditionalLoops > 0 then indicator("unconditional_loop", 1, tostring(metrics.unconditionalLoops) .. " while true/1 do; not proof of a hang") end
    local _, extraMetrics = staticTools.inspect(tokens, comments, source, result, options, aliases, aliasEntries)
    for key, value in native.pairs(extraMetrics) do metrics[key] = value end
    if depth == 0 then staticTools.mergeEvidence(result, options) end
    staticTools.summarize(result)
    local risk = 0
    if counts.loadstring then risk += 25 end
    if counts.getfenv or counts.setfenv then risk += 10 end
    if counts.hookfunction or counts.hookmetamethod or counts.setrawmetatable then risk += 20 end
    if #result.urls > 0 then risk += 15 end
    if #result.encoded > 0 then risk += math.min(15, #result.encoded * 3) end
    if #result.obfuscation > 0 then risk += math.min(15, #result.obfuscation * 3) end
    if #result.antiTamper > 0 then risk += math.min(15, #result.antiTamper * 3) end
    if result.protection.categories["control-flow"] then risk += 10 end
    if result.protection.categories["crypto"] then risk += 5 end
    if result.protection.categories["dictionary"] then risk += 5 end
    result.risk = { score = math.min(risk, 100), level = risk >= 60 and "high" or risk >= 25 and "medium" or "low", note = "heuristic indicators only; not a security verdict" }
    result.metrics = metrics; result.counts = counts; result.tokenCount = #tokens; result.commentCount = #comments; result.executed = false
    result.findingCount = #result.findings; result.serviceCount = #result.services; result.instanceCount = #result.instances
    if depth == 0 and options.decode then result.decodeBudget.limited = result.decodeBudget.limited or false end
    return result
end

-- Signals use userdata proxies so type(x) is userdata; typeof is supplied by the target environment.
function sameSignal(a, b) return signalStates[a] ~= nil and signalStates[a] == signalStates[b] end
local function newConnection(signal, fn, once)
    if native.type(fn) ~= "function" then error("connection callback must be a function", 2) end
    local connection = native.newproxy(true)
    local state = { signal = signal, fn = fn, once = once == true, connected = true, enabled = true }
    connectionStates[connection] = state
    typeTags[connection] = "RBXScriptConnection"
    local mt = native.getmetatable(connection)
    local function nativeMethod(name, fn) nativeWrappers[fn] = true; nativeFunctionNames[fn] = name; return fn end
    mt.__index = function(_, key)
        if key == "Connected" then return state.connected end
        if key == "Enabled" then return state.enabled end
        if key == "Function" then return state.fn end
        if key == "State" then return state.enabled and 1 or 0 end
        if key == "Disconnect" then
            return nativeMethod(key, function(self)
                if self ~= connection then error("invalid argument #1 to 'Disconnect' (RBXScriptConnection expected, got " .. native.type(self) .. ")", 2) end
                state.connected = false
                local list = signalStates[signal].connections
                for i = #list, 1, -1 do if list[i] == connection then table.remove(list, i) end end
                local owner = signalStates[signal]; emit(owner and owner.ctx, "signal.disconnect", { name = owner and owner.name, connection = objectId(connection) })
            end)
        end
        if key == "Disable" or key == "Enable" then
            return function(self)
                if self ~= connection then error("invalid connection receiver", 2) end
                state.enabled = key == "Enable"
                local owner = signalStates[signal]; emit(owner and owner.ctx, "signal.connection", { name = owner and owner.name, connection = objectId(connection), enabled = state.enabled })
            end
        end
        if key == "Fire" then return function(self, ...) if self ~= connection then error("invalid connection receiver", 2) end; if state.connected and state.enabled then local owner = signalStates[signal]; local result = callbackInvoke(owner and owner.ctx, state.fn, "connection.Fire", table.pack(...)); if not result[1] then error(result[2], 2) end; return table.unpack(result, 2, result.n) end end end
        return nil
    end
    mt.__newindex = function(_, key, value)
        if key == "Enabled" and native.type(value) == "boolean" then state.enabled = value; return end
        error("RBXScriptConnection." .. safeString(key, 40) .. " is read-only", 2)
    end
    mt.__metatable = "The metatable is locked"
    mt.__tostring = function() return "RBXScriptConnection" end
    return connection
end

local function callbackInvoke(ctx, fn, label, packed)
    if native.type(fn) ~= "function" then return table.pack(false, "callback is not a function") end
    local delivered = table.pack(table.unpack(packed, 1, packed.n)); for i = 1, delivered.n do delivered[i] = exposeValue(ctx, delivered[i]) end
    emit(ctx, "callback.call", { name = label, callback = eventValue(ctx, fn), args = packedValues(delivered), argsCount = delivered.n })
    local result = table.pack(native.pcall(fn, table.unpack(delivered, 1, delivered.n)))
    if not result[1] then
        emit(ctx, "callback.error", { signal = label, error = safeString(result[2]) })
        if ctx and ctx.probingUI then emit(ctx, "ui.probe.error", { button = ctx.probingUI, signal = label, error = safeString(result[2], 2048), errorType = native.type(result[2]) }) end
    else emit(ctx, "callback.return", { name = label, values = packedValues(result, 2), returnCount = result.n - 1 }) end
    return result
end

local function fireSignal(signal, ...)
    local state = signalStates[signal]
    if not state then error("not an emulated signal", 2) end
    local args = table.pack(...)
    local ctx = state.ctx
    state.lastArgs = args
    if ctx and state.owner and state.owner.ClassName == "UserInputService" and native.type(args[1]) == "table" then
        local input = args[1]
        local key = input.KeyCode
        if not key then key = input.UserInputType end
        if input.UserInputType then ctx.input.currentType = input.UserInputType end
        if key and (state.name == "InputBegan" or state.name == "InputEnded") then ctx.input[key] = state.name == "InputBegan" end
        if input.Position and (native.typeof(input.Position) == "Vector2" or input.UserInputType == roblox.Enum.UserInputType.MouseMovement) then
            ctx.input.mouseLocation = roblox.Vector2.new(input.Position.X, input.Position.Y)
        end
        if input.Delta and (native.typeof(input.Delta) == "Vector2" or native.typeof(input.Delta) == "Vector3") then ctx.input.mouseDelta = roblox.Vector2.new(input.Delta.X, input.Delta.Y) end
    end
    emit(ctx, "signal.fire", { name = state.name, owner = state.owner and labelInstance(state.owner) or nil, args = packedValues(args), argsCount = args.n })
    local delivered = table.pack(table.unpack(args, 1, args.n)); for i = 1, delivered.n do delivered[i] = exposeValue(ctx, delivered[i]) end
    local snapshot = {}
    for _, c in ipairs(state.connections) do table.insert(snapshot, c) end
    for _, c in ipairs(snapshot) do
        local cs = connectionStates[c]
        if cs and cs.connected and cs.enabled then
            if cs.once then cs.connected = false end
            callbackInvoke(ctx, cs.fn, state.name, delivered)
            if cs.once then
                for i = #state.connections, 1, -1 do if state.connections[i] == c then table.remove(state.connections, i) end end
            end
        end
    end
    local waiters = state.waiters
    state.waiters = {}
    for _, thread in ipairs(waiters) do
        if coroutine.status(thread) == "suspended" then
            local ok, err = native.pcall(hostTask.spawn, thread, table.unpack(delivered, 1, delivered.n))
            if not ok then emit(ctx, "callback.error", { signal = state.name, error = clip(err, 2048) }) end
        end
    end
end

local function newSignal(name, owner, ctx)
    local signal = native.newproxy(true)
    local state = { name = name, owner = owner, ctx = ctx, connections = {}, waiters = {}, queued = {}, canonical = signal }
    signalStates[signal] = state
    typeTags[signal] = "RBXScriptSignal"
    local mt = native.getmetatable(signal)
    local function nativeMethod(name, fn) nativeWrappers[fn] = true; nativeFunctionNames[fn] = name; return fn end
    mt.__index = function(_, key)
        if key == "Connect" or key == "connect" or key == "Once" or key == "once" then
            return nativeMethod(key, function(self, fn)
                if signalStates[self] ~= state then error("invalid signal receiver", 2) end
                local c = newConnection(signal, fn, key == "Once" or key == "once")
                table.insert(state.connections, c)
                if ctx.options.maxConnections and ctx.options.maxConnections > 0 and #state.connections > ctx.options.maxConnections then emit(ctx, "security.limit", { kind = "connections", max = ctx.options.maxConnections }); error("signal connection limit reached", 2) end
                emit(ctx, "signal.connect", { name = name, owner = owner and labelInstance(owner) or nil, once = key == "Once" or key == "once", connection = objectId(c), callback = eventValue(ctx, fn) })
                if owner and ctx and ctx.onConnect then ctx.onConnect(owner, name) end
                if owner and owner.ClassName == "RemoteEvent" and (name == "OnClientEvent" or name == "OnServerEvent") then labRemote.flush(state) end
                return c
            end)
        end
        if key == "ConnectParallel" then
            return nativeMethod(key, function(self, fn)
                if signalStates[self] ~= state then error("invalid signal receiver", 2) end
                emit(ctx, "signal.parallel", { name = name, note = "serial fallback; no parallel engine" })
                return signal:Connect(fn)
            end)
        end
        if key == "Wait" or key == "wait" then
            return nativeMethod(key, function(self)
                if signalStates[self] ~= state then error("invalid signal receiver", 2) end
                if owner and owner.ClassName == "RemoteEvent" and #state.queued > 0 then local args = labRemote.take(state); if args then for i = 1, args.n do args[i] = exposeValue(ctx, args[i]) end; return table.unpack(args, 1, args.n) end end
                local thread = coroutine.running()
                if not thread then error("Signal:Wait must run in a coroutine", 2) end
                table.insert(state.waiters, thread)
                if ctx.options.maxWaiters and ctx.options.maxWaiters > 0 and #state.waiters > ctx.options.maxWaiters then emit(ctx, "security.limit", { kind = "signal-waiters", max = ctx.options.maxWaiters }); error("signal waiter limit reached", 2) end
                if owner and ctx and ctx.onConnect then ctx.onConnect(owner, name) end
                return coroutine.yield()
            end)
        end
        return nil
    end
    mt.__newindex = function(_, key) error("RBXScriptSignal." .. safeString(key, 40) .. " is read-only", 2) end
    mt.__metatable = "The metatable is locked"
    mt.__tostring = function() return "RBXScriptSignal(" .. name .. ")" end
    mt.__eq = sameSignal
    return signal
end

function signalView(canonical)
    local state = signalStates[canonical]; if not state then return canonical end
    local view = native.newproxy(true); signalStates[view] = state; typeTags[view] = "RBXScriptSignal"
    local mt = native.getmetatable(view); mt.__index = function(_, key) return canonical[key] end
    mt.__newindex = function(_, key) error("RBXScriptSignal." .. safeString(key, 40) .. " is read-only", 2) end
    mt.__metatable = "The metatable is locked"; mt.__tostring = function() return "RBXScriptSignal(" .. state.name .. ")" end
    mt.__eq = sameSignal
    return view
end

local function signalFor(instance, name)
    local ctx = contextOf(instance)
    if not ctx then return nil end
    ctx.signals[instance] = ctx.signals[instance] or {}
    local key = name
    if not ctx.signals[instance][key] then ctx.signals[instance][key] = newSignal(name, instance, ctx) end
    return signalView(ctx.signals[instance][key])
end

labRemote = {}
labRemote.sanitize = function(value, seen, depth)
    seen = seen or {}; depth = depth or 0
    if native.type(value) == "function" or native.type(value) == "thread" then return nil, true end
    if native.type(value) ~= "table" then return proxyInstances[value] or enumMaps.values[value] or value, false end
    if seen[value] then return nil, true end
    if depth >= 100 then return nil, true end
    seen[value] = true; local out, changed = {}, false
    for k, v in native.next, value do
        local key = k; if native.type(k) ~= "string" and native.type(k) ~= "number" then key = safeString(k); changed = true end
        local item, altered = labRemote.sanitize(v, seen, depth + 1); changed = changed or altered; if item ~= nil then native.rawset(out, key, item) end
    end
    seen[value] = nil; return out, changed
end
labRemote.packed = function(ctx, packed, label)
    local out = { n = packed.n }; local changed = false
    for i = 1, packed.n do local value, altered = labRemote.sanitize(packed[i]); out[i] = value; changed = changed or altered end
    if changed then emit(ctx, "remote.sanitized", { remote = label, note = "functions/threads/cycles become nil; non-string keys are stringified" }) end
    return out
end
labRemote.bytes = function(value, seen, depth)
    seen = seen or {}; depth = depth or 0; local kind = native.type(value)
    if kind == "string" then return #value + 4 end
    if kind == "number" then return 8 end
    if kind == "boolean" then return 1 end
    if kind == "nil" or kind == "function" or kind == "thread" then return 0 end
    if kind ~= "table" then return 16 end
    if seen[value] or depth >= 100 then return 0 end
    seen[value] = true; local size = 4
    for k, v in native.next, value do size += labRemote.bytes(k, seen, depth + 1) + labRemote.bytes(v, seen, depth + 1) end
    seen[value] = nil; return size
end
labRemote.fire = function(ctx, instance, name, packed)
    local signal = signalFor(instance, name); local state = signalStates[signal]; local delivered = labRemote.packed(ctx, packed, labelInstance(instance))
    local size = 0; for i = 1, delivered.n do size += labRemote.bytes(delivered[i]) end
    if instance.ClassName == "UnreliableRemoteEvent" and size > 1000 then emit(ctx, "remote.dropped", { remote = labelInstance(instance), event = name, reason = "payload exceeds 1000 estimated bytes", bytes = size }); return end
    local active = false
    for _, c in ipairs(state.connections) do local cs = connectionStates[c]; if cs and cs.connected and cs.enabled then active = true; break end end
    if #state.waiters > 0 then active = true end
    if not active then
        if instance.ClassName == "UnreliableRemoteEvent" then emit(ctx, "remote.dropped", { remote = labelInstance(instance), event = name, reason = "no receiver; unreliable events are not queued" }); return end
        if #state.queued >= 1000 or (state.queuedBytes or 0) + size > 1048576 then emit(ctx, "remote.dropped", { remote = labelInstance(instance), event = name, reason = "emulated reliable queue limit", queued = #state.queued, bytes = size }); return end
        state.queuedBytes = (state.queuedBytes or 0) + size; delivered.bytes = size
        table.insert(state.queued, delivered); emit(ctx, "remote.queued", { remote = labelInstance(instance), event = name, queued = #state.queued, args = packedValues(delivered), argsCount = delivered.n }); return
    end
    fireSignal(signal, table.unpack(delivered, 1, delivered.n))
end
labRemote.flush = function(state)
    if not state or not state.owner or not state.queued or #state.queued == 0 then return end
    if state.owner.ClassName ~= "RemoteEvent" then return end
    local queue = state.queued; state.queued = {}; state.queuedBytes = 0; local signal = state.canonical or signalFor(state.owner, state.name)
    for _, args in ipairs(queue) do emit(state.ctx, "remote.dequeued", { remote = labelInstance(state.owner), event = state.name, args = packedValues(args), argsCount = args.n }); fireSignal(signal, table.unpack(args, 1, args.n)) end
end
labRemote.take = function(state)
    if not state or not state.owner or state.owner.ClassName ~= "RemoteEvent" or #state.queued == 0 then return nil end
    local args = table.remove(state.queued, 1); state.queuedBytes = math.max(0, (state.queuedBytes or 0) - (args.bytes or 0))
    emit(state.ctx, "remote.dequeued", { remote = labelInstance(state.owner), event = state.name, args = packedValues(args), argsCount = args.n }); return args
end
labRemote.invoke = function(ctx, instance, name, packed, player)
    ctx.remoteInvocations = ctx.remoteInvocations or {}; ctx.remoteInvocations[instance] = ctx.remoteInvocations[instance] or {}; ctx.remoteInvocations[instance][name] = ctx.remoteInvocations[instance][name] or {}
    local callbacks = ctx.callbacks and ctx.callbacks[instance]; local fn = callbacks and callbacks[name]
    if native.type(fn) ~= "function" then
        local thread = coroutine.running(); if not thread then error("RemoteFunction callback not set and no yielding thread", 2) end
        table.insert(ctx.remoteInvocations[instance][name], thread); emit(ctx, "remote.queued", { remote = labelInstance(instance), callback = name, args = packedValues(packed), argsCount = packed.n, queued = #ctx.remoteInvocations[instance][name] })
        coroutine.yield(); callbacks = ctx.callbacks and ctx.callbacks[instance]; fn = callbacks and callbacks[name]
        if native.type(fn) ~= "function" then error("RemoteFunction callback not set", 2) end
    end
    local delivered = labRemote.packed(ctx, packed, labelInstance(instance))
    if name == "OnServerInvoke" then local args = { n = delivered.n + 1, [1] = player }; for i = 1, delivered.n do args[i + 1] = delivered[i] end; delivered = args end
    local result = callbackInvoke(ctx, fn, "RemoteFunction." .. name, delivered)
    if not result[1] then emit(ctx, "remote.error", { remote = labelInstance(instance), callback = name, error = safeString(result[2]) }); error(result[2], 2) end
    local values = { n = result.n - 1 }; for i = 1, values.n do values[i] = result[i + 1] end
    values = labRemote.packed(ctx, values, labelInstance(instance))
    emit(ctx, "remote.return", { remote = labelInstance(instance), direction = name == "OnServerInvoke" and "client->server" or "server->client", values = packedValues(values), returnCount = values.n })
    return table.unpack(values, 1, values.n)
end
labRemote.wake = function(ctx, instance, name)
    local list = ctx.remoteInvocations and ctx.remoteInvocations[instance] and ctx.remoteInvocations[instance][name]
    if not list then return end
    ctx.remoteInvocations[instance][name] = {}; for _, thread in ipairs(list) do if coroutine.status(thread) == "suspended" then emit(ctx, "remote.dequeued", { remote = labelInstance(instance), callback = name }); hostTask.spawn(thread) end end
end

local function nativeProperty(instance, key)
    local ok, value = native.pcall(function() return instance[key] end)
    if ok then return true, value end
    return false, value
end

local function propertyEquals(a, b)
    if native.rawequal(a, b) then return true end
    if native.type(a) ~= native.type(b) then return false end
    if native.type(a) == "userdata" then return safeString(a, 160) == safeString(b, 160) end
    return a == b
end

local function startWatcher(ctx, instance)
    if not ctx or ctx.watchers[instance] then return end
    local state = { parent = nil, children = {}, descendants = {}, values = {}, tags = {} }
    local ok, parent = native.pcall(function() return instance.Parent end)
    if ok then state.parent = parent end
    local okChildren, children = native.pcall(function() return instance:GetChildren() end)
    if okChildren then for _, c in ipairs(children) do state.children[c] = true end end
    local okDesc, descendants = native.pcall(function() return instance:GetDescendants() end)
    if okDesc then for _, c in ipairs(descendants) do state.descendants[c] = true end end
    for _, prop in ipairs({ "Name", "Parent", "CFrame", "Position", "Size", "Anchored", "CanCollide", "Transparency", "Material", "Color", "Text", "Visible", "Enabled", "Value" }) do
        local okV, value = nativeProperty(instance, prop); if okV then state.values["changed:" .. prop] = value end
    end
    ctx.watchers[instance] = state
    local thread = hostTask.spawn(function()
        while not ctx.stopped do
            hostTask.wait(0.05)
            if ctx.stopped then break end
            local current = ctx.signals[instance] or {}
            local okP, parentNow = native.pcall(function() return instance.Parent end)
            if okP and parentNow ~= state.parent then
                local old = state.parent
                state.parent = parentNow
                if current.AncestryChanged then fireSignal(current.AncestryChanged, instance, old, parentNow) end
            end
            local okC, childrenNow = native.pcall(function() return instance:GetChildren() end)
            if okC then
                local nowSet = {}
                for _, c in ipairs(childrenNow) do
                    nowSet[c] = true
                    if not state.children[c] and current.ChildAdded then fireSignal(current.ChildAdded, c) end
                end
                for c in native.pairs(state.children) do
                    if not nowSet[c] and current.ChildRemoved then fireSignal(current.ChildRemoved, c) end
                end
                state.children = nowSet
            end
            local okD, descendantsNow = native.pcall(function() return instance:GetDescendants() end)
            if okD then
                local nowSet = {}
                for _, c in ipairs(descendantsNow) do
                    nowSet[c] = true
                    if not state.descendants[c] and current.DescendantAdded then fireSignal(current.DescendantAdded, c) end
                end
                for c in native.pairs(state.descendants) do
                    if not nowSet[c] and current.DescendantRemoving then fireSignal(current.DescendantRemoving, c) end
                end
                state.descendants = nowSet
            end
            if current.Changed then
                for _, prop in ipairs({ "Name", "Parent", "CFrame", "Position", "Size", "Anchored", "CanCollide", "Transparency", "Material", "Color", "Text", "Visible", "Enabled", "Value" }) do
                    local key = "changed:" .. prop
                    local okV, value = nativeProperty(instance, prop)
                    if okV and not propertyEquals(state.values[key], value) then fireSignal(current.Changed, prop) end
                    if okV then state.values[key] = value end
                end
            end
            for key, sig in native.pairs(current) do
                if string.sub(key, 1, 9) == "property:" then
                    local prop = string.sub(key, 10)
                    local okV, value = nativeProperty(instance, prop)
                    if okV and not propertyEquals(state.values[key], value) then fireSignal(sig) end
                    if okV then state.values[key] = value end
                elseif string.sub(key, 1, 10) == "attribute:" then
                    local attr = string.sub(key, 11)
                    local okV, value = native.pcall(function() return instance:GetAttribute(attr) end)
                    if okV and not propertyEquals(state.values[key], value) then fireSignal(sig) end
                    if okV then state.values[key] = value end
                end
            end
        end
    end)
    table.insert(ctx.threads, thread)
end

local function collectionInstances(ctx)
    local out, seen = {}, {}
    for _, inst in ipairs(ctx.instances) do if not seen[inst] then seen[inst] = true; table.insert(out, inst) end end
    for _, inst in ipairs(ctx.game:GetDescendants()) do if not seen[inst] then seen[inst] = true; table.insert(out, inst) end end
    return out
end

v8.collectionTag = {}
v8.collectionTag.localTags = function(ctx, instance, create)
    ctx.instanceTags = ctx.instanceTags or setmetatable({}, { __mode = "k" })
    local tags = ctx.instanceTags[instance]
    if not tags and create then tags = {}; ctx.instanceTags[instance] = tags end
    return tags
end

v8.collectionTag.list = function(ctx, instance)
    local out, seen = {}, {}
    local ok, tags = native.pcall(function() return instance:GetTags() end)
    if ok and native.type(tags) == "table" then for _, tag in ipairs(tags) do if native.type(tag) == "string" and not seen[tag] then seen[tag] = true; table.insert(out, tag) end end end
    local localTags = v8.collectionTag.localTags(ctx, instance)
    if localTags then for _, tag in ipairs(localTags) do if not seen[tag] then seen[tag] = true; table.insert(out, tag) end end end
    return out
end

v8.collectionTag.has = function(ctx, instance, tag)
    local tags = v8.collectionTag.localTags(ctx, instance)
    if tags and table.find(tags, tag) then return true end
    local ok, has = native.pcall(function() return instance:HasTag(tag) end)
    return ok and has == true or false
end

v8.collectionTag.tagged = function(ctx, tag)
    local out = {}; for _, inst in ipairs(collectionInstances(ctx)) do if v8.collectionTag.has(ctx, inst, tag) then table.insert(out, inst) end end; return out
end

v8.collectionTag.fallback = function(ctx, instance, method, tag, err)
    emit(ctx, "collection.tag.fallback", { method = method, instance = eventValue(ctx, instance), tag = tag, error = safeString(err), reason = "native tag method failed; local CollectionService compatibility state used" })
end

local function startTagWatcher(ctx)
    if ctx.tagThread or ctx.stopped then return end
    local service = ctx.game:GetService("CollectionService"); local previous = {}
    local function snapshot()
        local nowTags = {}
        for _, inst in ipairs(collectionInstances(ctx)) do local tags = v8.collectionTag.list(ctx, inst); local set = {}; for _, tag in ipairs(tags) do set[tag] = true end; nowTags[inst] = set end
        return nowTags
    end
    previous = snapshot()
    ctx.tagThread = hostTask.spawn(function()
        while not ctx.stopped do
            hostTask.wait(0.05); if ctx.stopped then break end
            local current = snapshot()
            for inst, tags in native.pairs(current) do
                local old = previous[inst] or {}
                for tag in native.pairs(tags) do if not old[tag] then fireSignal(signalFor(service, "tagAdded:" .. tag), inst); fireSignal(signalFor(service, "ItemAdded"), tag, inst) end end
                for tag in native.pairs(old) do if not tags[tag] then fireSignal(signalFor(service, "tagRemoved:" .. tag), inst); fireSignal(signalFor(service, "ItemRemoved"), tag, inst) end end
            end
            for inst, tags in native.pairs(previous) do if not current[inst] then for tag in native.pairs(tags) do fireSignal(signalFor(service, "tagRemoved:" .. tag), inst); fireSignal(signalFor(service, "ItemRemoved"), tag, inst) end end end
            previous = current
        end
    end)
    table.insert(ctx.threads, ctx.tagThread)
end

local function propertySignal(instance, property)
    local ctx = contextOf(instance)
    if not ctx then error("no runtime context", 2) end
    local ok = nativeProperty(instance, property)
    if not ok and propertyImplementation(instance, property, false) then ok = true end
    if not ok then
        local db = roblox.getReflectionDatabase(); local found, class = native.pcall(function() return db:GetClass(instance.ClassName) end)
        if found and class then
            local current = class
            while current and not ok do
                if current.Properties and current.Properties[property] then ok = true; break end
                if not current.Superclass or current.Superclass == "" then break end
                local parentOK, parent = native.pcall(function() return db:GetClass(current.Superclass) end); if not parentOK then break end; current = parent
            end
        end
        if not ok then error(property .. " is not a valid member of " .. instance.ClassName, 2) end
    end
    local sig = signalFor(instance, "property:" .. property)
    startWatcher(ctx, instance)
    local state = ctx.watchers[instance]
    local _, value = nativeProperty(instance, property)
    state.values["property:" .. property] = value
    return sig
end

local function propertyChanged(instance, property)
    local ctx = contextOf(instance)
    if not ctx then return end
    local state = ctx.watchers[instance]
    if state then local getter = propertyImplementation(instance, property, false); local ok, value; if getter then ok, value = native.pcall(getter, instance) else ok, value = nativeProperty(instance, property) end; if ok then state.values["property:" .. property] = value; state.values["changed:" .. property] = value end end
    local sig = ctx.signals[instance] and ctx.signals[instance]["property:" .. property]
    if sig then fireSignal(sig) end
end

ANTI_TAMPER = {
    getfenv = true, setfenv = true, getinfo = true, rawequal = true, getmetatable = true, setmetatable = true, getrawmetatable = true, setrawmetatable = true, iscclosure = true, islclosure = true,
    isexecutorclosure = true, is_our_closure = true, isourclosure = true, identifyexecutor = true, getexecutorname = true,
    getexecutorversion = true, getcallingscript = true, getscriptclosure = true, getscriptfromthread = true,
    hookfunction = true, hookmetamethod = true, getnamecallmethod = true, setnamecallmethod = true, checkcaller = true,
    getthreadidentity = true, getidentity = true, gethwid = true, get_hwid = true, getgenv = true, getrenv = true, getreg = true, getgc = true, filtergc = true, getconnections = true, firesignal = true, getnilinstances = true, getrunningscripts = true, getloadedmodules = true, getscriptbytecode = true, gethiddenproperty = true, gethiddenpropertylist = true, sethiddenproperty = true, gethui = true, isrbxactive = true, isgameactive = true, iswindowactive = true, getplatform = true, getrobloxversion = true, getnamecallmethod = true, setnamecallmethod = true,
}
local ANTI_MESSAGES = { "anti%-tamper", "anti tamper", "tampering", "tamper", "env logger", "suspicious", "%f[%a]dtc%f[%A]", "detected by", "debugger", "sandbox", "virtual machine", "integrity", "signature mismatch", "invalid lua signature", "invalid lua version", "invalid lua format", "invalid bytecode", "lph_crash", "lph crash" }

antiMessage = function(message)
    if native.type(message) ~= "string" then return false end
    local lower = string.lower(message)
    for _, pattern in ipairs(ANTI_MESSAGES) do if string.find(lower, pattern) then return true end end
    return false
end

local function auditProbe(ctx, name, detail)
    if not ctx or not ctx.audit then return end
    if ANTI_TAMPER[name] or name == "debug.info" or name == "debug.traceback" or name == "os.clock" or name == "os.time" or name == "DateTime.now" or name == "tick" or name == "time" or name == "elapsedTime" or name == "workspace:GetServerTimeNow" or name == "Workspace:GetServerTimeNow" or name == "game.PlaceId" or name == "game.GameId" or name == "game.JobId" or name == "game.CreatorId" or name == "RunService:IsStudio" or name == "RunService:IsRunning" then
        local category = "probe"; local lower = string.lower(name)
        if string.find(lower, "metatable", 1, true) or name == "rawequal" then category = "metatable"
        elseif string.find(lower, "hook", 1, true) then category = "hook"
        elseif string.find(lower, "debug", 1, true) or string.find(lower, "stack", 1, true) or string.find(lower, "upvalue", 1, true) then category = "debug"
        elseif string.find(lower, "fenv", 1, true) or string.find(lower, "genv", 1, true) or string.find(lower, "renv", 1, true) or name == "getreg" then category = "environment"
        elseif string.find(lower, "clock", 1, true) or string.find(lower, "time", 1, true) or name == "tick" then category = "timing"
        elseif string.find(lower, "identity", 1, true) or string.find(lower, "executor", 1, true) or string.find(lower, "platform", 1, true) or string.find(lower, "hwid", 1, true) or string.find(lower, "placeid", 1, true) or string.find(lower, "gameid", 1, true) or string.find(lower, "jobid", 1, true) or string.find(lower, "creatorid", 1, true) then category = "identity"
        elseif string.find(lower, "closure", 1, true) or name == "checkcaller" then category = "closure" end
        emit(ctx, "anti_tamper.probe", { name = name, detail = detail, category = category, scope = "runtime", confidence = "observed", compatibility = ctx.options.antiTamper == true })
    end
end

local function auditBudget(ctx, name)
    if not ctx or not ctx.audit then return end
    if native.type(name) ~= "string" then name = safeString(name) end
    ctx.auditCalls = (ctx.auditCalls or 0) + 1
    if ctx.probingUI then
        ctx.probeCalls = (ctx.probeCalls or 0) + 1
        if ctx.probeCalls > 50000 then
            if not ctx.probeLimitHit then ctx.probeLimitHit = true; emit(ctx, "ui.probe.limit", { button = ctx.probingUI, limit = 50000 }) end
            error("UI probe audit budget reached", 2)
        end
    end
    if ctx.options.maxCalls and ctx.options.maxCalls > 0 and ctx.auditCalls > ctx.options.maxCalls then
        if not ctx.callLimitHit then ctx.callLimitHit = true; emit(ctx, "security.limit", { kind = "audit-calls", max = ctx.options.maxCalls, name = name }) end
        error("audit call limit reached (" .. tostring(ctx.options.maxCalls) .. ")", 2)
    end
    local counts = ctx.auditCounts or {}; ctx.auditCounts = counts
    counts[name] = (counts[name] or 0) + 1
    local recent = ctx.recentCalls or {}; ctx.recentCalls = recent
    if ctx.recentLast ~= name then local index = (ctx.recentIndex or 0) % 12 + 1; ctx.recentIndex = index; recent[index] = name; ctx.recentLast = name end
end

local function transformValue(value, fn)
    local direct = fn(value)
    if not native.rawequal(direct, value) then return direct end
    if native.type(value) ~= "table" then return value end
    local seen, stack, changed = {}, { value }, false
    while #stack > 0 do
        local current = table.remove(stack)
        if not seen[current] then
            seen[current] = true
            for k, v in native.next, current do
                for _, item in ipairs({ k, v }) do
                    local result = fn(item)
                    if not native.rawequal(result, item) then changed = true
                    elseif native.type(item) == "table" and not seen[item] then table.insert(stack, item) end
                end
            end
        end
    end
    if not changed then return value end
    local copies, queue = {}, { value }; copies[value] = {}; local head = 1
    local function converted(item)
        local result = fn(item); if not native.rawequal(result, item) then return result end
        if native.type(item) ~= "table" then return item end
        if not copies[item] then copies[item] = {}; table.insert(queue, item) end
        return copies[item]
    end
    while head <= #queue do
        local current = queue[head]; head += 1; local copy = copies[current]
        for k, v in native.next, current do native.rawset(copy, converted(k), converted(v)) end
        local mt = native.getmetatable(current); if native.type(mt) == "table" then native.pcall(native.setmetatable, copy, mt) end
        if typeTags[current] then typeTags[copy] = typeTags[current] end
        if table.isfrozen(current) then table.freeze(copy) end
    end
    return copies[value]
end

local function unwrapValue(value)
    return transformValue(value, function(item) return proxyInstances[item] or enumMaps.values[item] or item end)
end

local function ancestorList(instance)
    local out = {}; local current = instance
    while current do table.insert(out, current); local ok, parent = native.pcall(function() return current.Parent end); if not ok then break end; current = parent end
    return out
end

local function refreshHierarchy(ctx, instance)
    local state = ctx.watchers[instance]; if not state then return end
    local okP, parent = native.pcall(function() return instance.Parent end); if okP then state.parent = parent end
    local okC, children = native.pcall(function() return instance:GetChildren() end); if okC then state.children = {}; for _, child in ipairs(children) do state.children[child] = true end end
    local okD, descendants = native.pcall(function() return instance:GetDescendants() end); if okD then state.descendants = {}; for _, child in ipairs(descendants) do state.descendants[child] = true end end
end

local function setInstanceParent(ctx, instance, parent)
    local oldOK, old = native.pcall(function() return instance.Parent end); if not oldOK then error(old, 2) end
    if old == parent then return end
    local descendants = {}; local okD, values = native.pcall(function() return instance:GetDescendants() end); if okD then descendants = values end
    local oldAncestors, newAncestors = old and ancestorList(old) or {}, parent and ancestorList(parent) or {}
    if old then
        for _, a in ipairs(oldAncestors) do
            local sig = ctx.signals[a] and ctx.signals[a].DescendantRemoving
            if sig then fireSignal(sig, instance) end
            for _, child in ipairs(descendants) do if sig then fireSignal(sig, child) end end
        end
        local removed = ctx.signals[old] and ctx.signals[old].ChildRemoved; if removed then fireSignal(removed, instance) end
    end
    instance.Parent = parent
    local cache = ctx.instanceInfo and ctx.instanceInfo[instance]; if cache then local ok, full = native.pcall(function() return instance:GetFullName() end); if ok then cache.path = full end end
    if parent then
        local added = ctx.signals[parent] and ctx.signals[parent].ChildAdded; if added then fireSignal(added, instance) end
        for _, a in ipairs(newAncestors) do
            local sig = ctx.signals[a] and ctx.signals[a].DescendantAdded
            if sig then fireSignal(sig, instance); for _, child in ipairs(descendants) do fireSignal(sig, child) end end
        end
    end
    local ancestry = ctx.signals[instance] and ctx.signals[instance].AncestryChanged; if ancestry then fireSignal(ancestry, instance, old, parent) end
    for _, a in ipairs(oldAncestors) do refreshHierarchy(ctx, a) end
    for _, a in ipairs(newAncestors) do refreshHierarchy(ctx, a) end
    refreshHierarchy(ctx, instance)
    emit(ctx, "instance.parent", { instance = eventValue(ctx, instance), old = old and eventValue(ctx, old) or nil, parent = parent and eventValue(ctx, parent) or nil })
end

local function destroyInstance(ctx, instance)
    if ctx.destroyed[instance] then return end
    local info = eventValue(ctx, instance)
    local ok, descendants = native.pcall(function() return instance:GetDescendants() end); if not ok then descendants = {} end
    ctx.instanceAttributes = ctx.instanceAttributes or setmetatable({}, { __mode = "k" })
    local function snapshot(item) local attrOK, attributes = native.pcall(function() return item:GetAttributes() end); if attrOK and native.type(attributes) == "table" then ctx.instanceAttributes[item] = copyTable(attributes) end end
    snapshot(instance); for _, child in ipairs(descendants) do snapshot(child) end
    for i = #descendants, 1, -1 do local d = descendants[i]; local sig = ctx.signals[d] and ctx.signals[d].Destroying; if sig then fireSignal(sig) end end
    local sig = ctx.signals[instance] and ctx.signals[instance].Destroying; if sig then fireSignal(sig) end
    local parentOK, parent = native.pcall(function() return instance.Parent end); if parentOK and parent then setInstanceParent(ctx, instance, nil) end
    ctx.destroyed[instance] = true
    for _, child in ipairs(descendants) do ctx.destroyed[child] = true end
    local okDestroy, errDestroy = native.pcall(function() instance:Destroy() end); if not okDestroy then emit(ctx, "instance.destroy.error", { instance = info, error = safeString(errDestroy) }); error(errDestroy, 2) end
    emit(ctx, "instance.destroy", { instance = info, descendants = #descendants })
end

local instanceProxy
exposeValue = function(ctx, value)
    if not ctx or not ctx.audit then return value end
    return transformValue(value, function(item)
        if native.typeof(item) == "Instance" then return instanceProxy(ctx, item) end
        if ctx.options.antiTamper and (native.typeof(item) == "Enums" or native.typeof(item) == "Enum" or native.typeof(item) == "EnumItem") then return labEnum.proxy(item) end
        return item
    end)
end

local function packExposed(ctx, packed)
    for i = 1, packed.n do packed[i] = exposeValue(ctx, packed[i]) end
    return packed
end

local function auditSummary(ctx)
    local out, counts = {}, {}; for name, count in native.pairs(ctx.auditCounts or {}) do table.insert(out, { name = name, count = count }); counts[name] = count end
    local unique = #out
    table.sort(out, function(a, b) return a.count > b.count or a.count == b.count and a.name < b.name end)
    local top = {}; for i = 1, math.min(#out, 20) do top[i] = out[i] end
    return { enabled = ctx.audit == true, mode = ctx.options.auditMode or "dedup", stringReferences = ctx.stringRefCount or 0, calls = ctx.auditCalls or 0, unique = unique, limit = ctx.options.maxCalls, limitHit = ctx.callLimitHit == true, top = top, counts = counts, recent = v8.recent(ctx) }
end

local function implementationChain(instance)
    local classOK, class = native.pcall(function() return instance.ClassName end); if not classOK then local ctx = contextOf(instance); class = ctx and ctx.instanceInfo and ctx.instanceInfo[instance] and ctx.instanceInfo[instance].class or "Instance" end; local chain = propertyClassChains[class]
    if not chain then
        chain = {}; local current = class; local seen = {}; local db = roblox.getReflectionDatabase()
        while current and not seen[current] do
            seen[current] = true; table.insert(chain, current)
            local ok, data = native.pcall(function() return db:GetClass(current) end)
            if not ok or not data or not data.Superclass or data.Superclass == "" then break end
            current = data.Superclass
        end
        propertyClassChains[class] = chain
    end
    return chain
end

propertyImplementation = function(instance, key, setter)
    for _, owner in ipairs(implementationChain(instance)) do local fn = (setter and emulatedPropertySetters or emulatedPropertyGetters)[owner .. "." .. key]; if fn then return fn end end
    return nil
end

methodImplementation = function(instance, key)
    for _, owner in ipairs(implementationChain(instance)) do local fn = emulatedMethodFunctions[owner .. "." .. key]; if fn then return fn end end
    return nil
end

v8.reflectionReadOnly = function(instance, key)
    local chain = implementationChain(instance); local class = chain[1] or "Instance"; local cacheKey = class .. "." .. key
    v8.readOnlyProperties = v8.readOnlyProperties or {}; local cached = v8.readOnlyProperties[cacheKey]
    if cached ~= nil then return cached end
    local db = roblox.getReflectionDatabase(); local found = false
    for _, owner in ipairs(chain) do
        local ok, data = native.pcall(function() return db:GetClass(owner) end)
        if ok and data and data.Properties then
            local prop = data.Properties[key]
            if prop then
                local tagOK, tags = native.pcall(function() return prop.Tags end)
                if tagOK and native.type(tags) == "table" then found = table.find(tags, "ReadOnly") ~= nil end
                break
            end
        end
    end
    v8.readOnlyProperties[cacheKey] = found; return found
end

v10.errorArgs = function(packed)
    local result = {}; for i = 1, math.min(packed.n, 4) do local value = packed[i]; local kind = native.type(value); if kind == "string" then result[i] = clip(value, 256) elseif kind == "number" or kind == "boolean" then result[i] = value elseif value == nil then result[i] = { type = "nil" } else result[i] = { type = kind } end end; return result
end

v10.traceTargetError = function(ctx, name, value, detail)
    if not ctx or not ctx.options.traceErrors then return end
    local key = name .. ":" .. native.type(value) .. ":" .. (native.type(value) == "string" and string.sub(value, 1, 300) or "")
    ctx.errorKeys = ctx.errorKeys or {}; if ctx.errorKeys[key] then return end; ctx.errorKeys[key] = true
    if ctx.errorTraceCount and ctx.errorTraceCount >= 64 then return end; ctx.errorTraceCount = (ctx.errorTraceCount or 0) + 1
    local stack = native.debug.traceback("", 2); local lines, current = {}, nil
    for line in string.gmatch(stack, "[^\n]+") do
        if not string.find(line, "lune-roblox-lab", 1, true) and not string.find(line, "__mlua", 1, true) then table.insert(lines, line) end
        if #lines >= 14 then break end
    end
    if ctx.vmTrace and #ctx.vmTrace > 0 then current = ctx.vmTrace[#ctx.vmTrace] end
    emit(ctx, "error.trace", { name = name, error = safeString(value, 2048), errorType = native.type(value), errorValue = native.type(value) ~= "string" and eventValue(ctx, value) or nil, stack = table.concat(lines, "\n"), vm = current, detail = detail })
end

local function auditFunction(ctx, name, fn, transform, nativeFn)
    if native.type(fn) ~= "function" then return fn end
    if not ctx.audit then return fn end
    local wrapper
    wrapper = function(...)
        auditBudget(ctx, name)
        if transform == false and (nativeFn == true or string.sub(name, 1, 4) == "bit.") and v8.compact(ctx, "global.call") and not (ctx.hooks and ctx.hooks[wrapper]) then
            local single, zero = v8.fastSingle[name], v8.fastZero[name]
            if not single and not zero then auditProbe(ctx, name) end
            ctx.totalEvents += 1; ctx.dropped += 1
            if single or zero then
                local ok, value = native.pcall(fn, ...)
                if not ok then local args = table.pack(...); emit(ctx, "global.error", { name = name, error = safeString(value), args = v10.errorArgs(args) }); error(v8.errorValue(value), 2) end
                ctx.totalEvents += 1; ctx.dropped += 1; v8.progress(ctx); if zero then return end; return value
            end
            local result = table.pack(native.pcall(fn, ...))
            if not result[1] then local args = table.pack(...); emit(ctx, "global.error", { name = name, error = safeString(result[2]), args = v10.errorArgs(args) }); error(v8.errorValue(result[2]), 2) end
            if (name == "pcall" or name == "xpcall") and result[2] == false and ctx.options.traceErrors then
                v10.traceTargetError(ctx, name, result[3], "target caught this failure")
                ctx.callFailures = ctx.callFailures or {}; local key = name .. ":" .. native.type(result[3]) .. ":" .. (native.type(result[3]) == "string" and string.sub(result[3], 1, 300) or "")
                if not ctx.callFailures[key] and (ctx.callFailureCount or 0) < 64 then ctx.callFailures[key] = true; ctx.callFailureCount = (ctx.callFailureCount or 0) + 1; emit(ctx, "call.failure", { name = name, error = safeString(result[3], 2048), errorType = native.type(result[3]), errorValue = native.type(result[3]) ~= "string" and eventValue(ctx, result[3]) or nil }) end
            end
            ctx.totalEvents += 1; ctx.dropped += 1; v8.progress(ctx); return table.unpack(result, 2, result.n)
        end
        auditProbe(ctx, name)
        local args = table.pack(...)
        v8.emitGlobal(ctx, "global.call", name, args)
        local hook = ctx.hooks and ctx.hooks[wrapper]
        if hook and hook.replacement and hook.replacement ~= wrapper then
            emit(ctx, "hook.call", { name = name, replacement = eventValue(ctx, hook.replacement) })
            local hooked = table.pack(native.pcall(hook.replacement, table.unpack(args, 1, args.n)))
            if not hooked[1] then emit(ctx, "global.error", { name = name, error = safeString(hooked[2]) }); error(hooked[2], 2) end
            v8.emitGlobal(ctx, "global.return", name, hooked, 2); return table.unpack(hooked, 2, hooked.n)
        end
        if transform ~= false then for i = 1, args.n do args[i] = unwrapValue(args[i]) end end
        local result = table.pack(native.pcall(fn, table.unpack(args, 1, args.n)))
        if not result[1] then emit(ctx, "global.error", { name = name, error = safeString(result[2]), args = v10.errorArgs(args) }); v10.traceTargetError(ctx, name, result[2]); error(v8.errorValue(result[2]), 2) end
        if (name == "pcall" or name == "xpcall") and result[2] == false then
            v10.traceTargetError(ctx, name, result[3], "target caught this failure")
            if ctx.options.traceErrors then
                ctx.callFailures = ctx.callFailures or {}; local key = name .. ":" .. native.type(result[3]) .. ":" .. (native.type(result[3]) == "string" and string.sub(result[3], 1, 300) or "")
                if not ctx.callFailures[key] and (ctx.callFailureCount or 0) < 64 then
                    ctx.callFailures[key] = true; ctx.callFailureCount = (ctx.callFailureCount or 0) + 1
                    emit(ctx, "call.failure", { name = name, error = safeString(result[3], 2048), errorType = native.type(result[3]), errorValue = native.type(result[3]) ~= "string" and eventValue(ctx, result[3]) or nil })
                end
            end
        end
        v8.emitGlobal(ctx, "global.return", name, result, 2)
        if transform ~= false then for i = 2, result.n do result[i] = exposeValue(ctx, result[i]) end end
        return table.unpack(result, 2, result.n)
    end
    auditWrappers[wrapper] = true; if nativeFn or nativeWrappers[fn] then nativeWrappers[wrapper] = true; v8.auditIdentities[wrapper] = v8.auditIdentities[fn] or fn end
    nativeFunctionNames[wrapper] = nativeFunctionNames[fn] or string.match(name, "([^%.]+)$") or name
    if ctx.executorFunctions and (ctx.executorFunctions[fn] or nativeFn ~= true) then ctx.executorFunctions[wrapper] = true end
    return wrapper
end

instanceProxy = function(ctx, instance)
    if not ctx or not ctx.audit or native.typeof(instance) ~= "Instance" then return instance end
    if proxyInstances[instance] then return instance end
    if instanceProxies[instance] then return instanceProxies[instance] end
    trackInstance(ctx, instance)
    local proxy = native.newproxy(true); local mt = native.getmetatable(proxy); local methods = {}
    local className = ctx.instanceInfo[instance] and ctx.instanceInfo[instance].class or instance.ClassName
    instanceProxies[instance] = proxy; proxyInstances[proxy] = instance; typeTags[proxy] = "Instance"
    mt.__index = function(_, key)
        if native.type(key) ~= "string" then return nil end
        if ctx.destroyed[instance] then
            if key == "ClassName" then return ctx.instanceInfo[instance] and ctx.instanceInfo[instance].class or "Instance" end
            if key == "Name" then return ctx.instanceInfo[instance] and ctx.instanceInfo[instance].name or "Instance" end
            if key == "Parent" then return nil end
            if ctx.propertyCache[instance] and ctx.propertyCache[instance][key] ~= nil then return ctx.propertyCache[instance][key] end
        end
        local getter = propertyImplementation(instance, key, false)
        local method = methodImplementation(instance, key)
        local ok, value
        if method then value = method; ok = true
        elseif getter then ok, value = native.pcall(getter, instance)
        else ok, value = native.pcall(function() return instance[key] end) end
        if not ok or (value == nil and not getter) then
            local childOK, child = native.pcall(function() return instance:FindFirstChild(key) end)
            if childOK and child then value = child; ok = true; emit(ctx, "instance.child", { receiver = labelInstance(instance), name = key, child = eventValue(ctx, child) }) end
        end
        if not ok then
            emit(ctx, "instance.missing", { receiver = labelInstance(instance), class = className, key = key, error = safeString(value), errorType = native.type(value), normalized = native.type(value) == "userdata" })
            error(v8.errorValue(value), 2)
        end
        if native.type(value) == "function" then
            if not methods[key] then
                local fn = function(...)
                    local methodName = className .. ":" .. key
                    auditBudget(ctx, methodName); auditProbe(ctx, methodName)
                    local args = table.pack(...); local start = 1
                    if args.n > 0 and (native.rawequal(args[1], proxy) or native.rawequal(args[1], instance)) then start = 2 end
                    if ctx.options.antiTamper and start == 1 then error("Expected ':' not '.' calling member function " .. key, 2) end
                    local callArgs = { n = args.n - start + 1 }; for i = start, args.n do callArgs[i - start + 1] = unwrapValue(args[i]) end
                    local lookup = ({ WaitForChild = true, FindFirstChild = true, FindFirstChildOfClass = true, FindFirstChildWhichIsA = true, FindFirstAncestor = true, FindFirstAncestorOfClass = true, FindFirstAncestorWhichIsA = true, FindFirstDescendant = true, GetService = true })[key]
                    if lookup then emit(ctx, "instance.lookup", { receiver = labelInstance(instance), method = key, name = callArgs[1], recursive = callArgs[2], timeout = key == "WaitForChild" and callArgs[2] or nil }) end
                    emit(ctx, "instance.call", { class = className, method = key, receiver = labelInstance(instance), args = packedValues(callArgs), argsCount = callArgs.n })
                    local nativeArgs = callArgs
                    if className == "DataModel" and key == "FindService" and native.type(callArgs[1]) == "string" then
                        local at = string.find(callArgs[1], "\0", 1, true)
                        if at and at > 1 then
                            local normalized = string.sub(callArgs[1], 1, at - 1); nativeArgs = { n = callArgs.n }; for i = 1, callArgs.n do nativeArgs[i] = callArgs[i] end; nativeArgs[1] = normalized
                            emit(ctx, "service.name.normalized", { method = key, raw = callArgs[1], normalized = normalized, reason = "embedded NUL; offline C-string service lookup compatibility" })
                        end
                    end
                    local previous = ctx.namecallMethod; ctx.namecallMethod = key
                    local result
                    if ctx.destroyed[instance] and (key == "GetAttribute" or key == "GetAttributes") then
                        local attributes = ctx.instanceAttributes and ctx.instanceAttributes[instance] or {}
                        if key == "GetAttribute" then result = table.pack(true, attributes[nativeArgs[1]]) else result = table.pack(true, copyTable(attributes)) end
                    else result = table.pack(native.pcall(value, instance, table.unpack(nativeArgs, 1, nativeArgs.n))) end
                    ctx.namecallMethod = previous
                    if not result[1] then emit(ctx, "instance.error", { class = className, method = key, receiver = labelInstance(instance), args = packedValues(callArgs), argsCount = callArgs.n, error = safeString(result[2]), errorType = native.type(result[2]), normalized = native.type(result[2]) == "userdata" }); error(v8.errorValue(result[2]), 2) end
                    if lookup then
                        local found = result[2]; local remote = native.typeof(found) == "Instance" and (found.ClassName == "RemoteEvent" or found.ClassName == "RemoteFunction" or found.ClassName == "UnreliableRemoteEvent")
                        emit(ctx, "instance.lookup.result", { receiver = labelInstance(instance), method = key, name = callArgs[1], found = found ~= nil, instance = found ~= nil and eventValue(ctx, found) or nil })
                        if remote or (native.type(callArgs[1]) == "string" and string.find(string.lower(callArgs[1]), "remote", 1, true)) then emit(ctx, "remote.lookup", { receiver = labelInstance(instance), method = key, name = callArgs[1], found = found ~= nil, instance = found ~= nil and eventValue(ctx, found) or nil }) end
                    end
                    emit(ctx, "instance.return", { class = className, method = key, receiver = labelInstance(instance), values = packedValues(result, 2), returnCount = result.n - 1 })
                    for i = 2, result.n do result[i] = exposeValue(ctx, result[i]) end
                    return table.unpack(result, 2, result.n)
                end
                methods[key] = fn; auditWrappers[fn] = true; nativeFunctionNames[fn] = key
            end
            return methods[key]
        end
        auditBudget(ctx, className .. "." .. key)
        if className == "DataModel" and ({ PlaceId = true, GameId = true, JobId = true, CreatorId = true })[key] then auditProbe(ctx, "game." .. key) end
        ctx.propertyCache[instance] = ctx.propertyCache[instance] or {}; ctx.propertyCache[instance][key] = value
        emit(ctx, "instance.read", { class = className, property = key, receiver = labelInstance(instance), value = value })
        return exposeValue(ctx, value)
    end
    mt.__newindex = function(_, key, value)
        if native.type(key) ~= "string" then error("Instance property name must be a string", 2) end
        auditBudget(ctx, className .. "." .. key .. "=")
        local oldOK, old = nativeProperty(instance, key); local raw = unwrapValue(value)
        local setter = propertyImplementation(instance, key, true); local reflectionReadOnly = false
        local ok, err
        if key == "Parent" then ok, err = native.pcall(function() setInstanceParent(ctx, instance, raw) end)
        elseif setter then ok, err = native.pcall(setter, instance, raw)
        elseif key ~= "ClassName" and v8.reflectionReadOnly(instance, key) then reflectionReadOnly = true; ok, err = false, "Unable to assign property " .. key .. ". Property is read only"
        else ok, err = native.pcall(function() instance[key] = raw end) end
        if not ok then
            local nativeKind = native.type(err); local normalized = v8.errorValue(err)
            emit(ctx, "instance.write.error", { class = className, property = key, receiver = labelInstance(instance), error = safeString(err), errorType = nativeKind, normalized = nativeKind == "userdata", reflectionReadOnly = reflectionReadOnly })
            error(normalized, 2)
        end
        ctx.propertyCache[instance] = ctx.propertyCache[instance] or {}; ctx.propertyCache[instance][key] = raw
        if key == "Name" and ctx.instanceInfo[instance] then ctx.instanceInfo[instance].name = raw end
        if key == "Source" and native.type(raw) == "string" then emit(ctx, "script.source", { script = eventValue(ctx, instance), source = sourceInfo(raw, ctx.options.captureSource), bytes = #raw }) end
        emit(ctx, "instance.write", { class = className, property = key, receiver = labelInstance(instance), old = oldOK and old, value = raw })
        propertyChanged(instance, key)
        local changed = ctx.signals[instance] and ctx.signals[instance].Changed
        if changed and oldOK and not propertyEquals(old, raw) then fireSignal(changed, key) end
    end
    mt.__eq = function(a, b) return (proxyInstances[a] or a) == (proxyInstances[b] or b) end
    mt.__tostring = function() local ok, name = native.pcall(function() return instance.Name end); return ok and name or (ctx.instanceInfo[instance] and ctx.instanceInfo[instance].name) or "Instance" end
    mt.__metatable = "The metatable is locked"
    return proxy
end

-- Unicode 15.1 canonical decompositions and combining classes (generated offline).
labUnicodeData = [=[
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
]=]
labUnicode = {}
labUnicode.load = function()
    if labUnicode.decomp then return end
    local raw = serde.decompress("brotli", base64Decode(labUnicodeData)); local d, c, reverse, excluded = {}, {}, {}, {}
    for value in string.gmatch("344 958 959 95a 95b 95c 95d 95e 95f 9dc 9dd 9df a33 a36 a59 a5a a5b a5e b5c b5d f43 f4d f52 f57 f5c f69 f73 f75 f76 f78 f81 f93 f9d fa2 fa7 fac fb9 2adc fb1d fb1f fb2a fb2b fb2c fb2d fb2e fb2f fb30 fb31 fb32 fb33 fb34 fb35 fb36 fb38 fb39 fb3a fb3b fb3c fb3e fb40 fb41 fb43 fb44 fb46 fb47 fb48 fb49 fb4a fb4b fb4c fb4d fb4e 1d15e 1d15f 1d160 1d161 1d162 1d163 1d164 1d1bb 1d1bc 1d1bd 1d1be 1d1bf 1d1c0", "[^ ]+") do excluded[tonumber(value, 16)] = true end
    local section = string.match(raw, "D=([^\n]+)"); local classes = string.match(raw, "C=([^\n]+)")
    for row in string.gmatch(section, "[^;]+") do local key, values = string.match(row, "([^:]+):(.+)"); local list = {}; for value in string.gmatch(values, "[^,]+") do table.insert(list, tonumber(value, 16)) end; local cp = tonumber(key, 16); d[cp] = list; if #list == 2 and not excluded[cp] then reverse[list[1] * 0x110000 + list[2]] = cp end end
    for row in string.gmatch(classes, "[^;]+") do local key, value = string.match(row, "([^:]+):(.+)"); c[tonumber(key, 16)] = tonumber(value) end
    labUnicode.decomp = d; labUnicode.classes = c; labUnicode.reverse = reverse
end
labUnicode.encode = function(points)
    local chunks = {}; for i = 1, #points, 512 do local stop = math.min(i + 511, #points); table.insert(chunks, utf8.char(table.unpack(points, i, stop))) end; return table.concat(chunks)
end
labUnicode.hangul = function(cp)
    if cp >= 0xAC00 and cp <= 0xD7A3 then local s = cp - 0xAC00; local l = 0x1100 + math.floor(s / 588); local v = 0x1161 + math.floor((s % 588) / 28); local t = s % 28; if t > 0 then return { l, v, 0x11A7 + t } end; return { l, v } end
    return nil
end
labUnicode.decompose = function(cp, out)
    local h = labUnicode.hangul(cp); if h then for _, v in ipairs(h) do table.insert(out, v) end; return end
    local d = labUnicode.decomp[cp]; if not d then table.insert(out, cp); return end
    for _, v in ipairs(d) do labUnicode.decompose(v, out) end
end
labUnicode.normalize = function(text, form)
    if native.type(text) ~= "string" then error("utf8 normalization expects a string", 2) end
    local valid, count = native.pcall(utf8.len, text); if not valid or count == nil then error("invalid UTF-8 string", 2) end
    labUnicode.load(); local decomposed = {}
    for _, cp in utf8.codes(text) do labUnicode.decompose(cp, decomposed) end
    local ordered = {}; for _, cp in ipairs(decomposed) do table.insert(ordered, cp); local j = #ordered; while j > 1 do local a = labUnicode.classes[ordered[j - 1]] or 0; local b = labUnicode.classes[ordered[j]] or 0; if a == 0 or b == 0 or a <= b then break end; ordered[j - 1], ordered[j] = ordered[j], ordered[j - 1]; j -= 1 end end
    if form == "nfd" then return labUnicode.encode(ordered) end
    local out, starter, lastClass = {}, nil, 0
    for _, cp in ipairs(ordered) do
        local cc = labUnicode.classes[cp] or 0; local prev = starter and out[starter] or nil; local composite = nil
        if prev and (lastClass < cc or lastClass == 0) then
            if prev >= 0x1100 and prev <= 0x1112 and cp >= 0x1161 and cp <= 0x1175 then composite = 0xAC00 + ((prev - 0x1100) * 21 + (cp - 0x1161)) * 28
            elseif prev >= 0xAC00 and prev <= 0xD7A3 and (prev - 0xAC00) % 28 == 0 and cp >= 0x11A8 and cp <= 0x11C2 then composite = prev + cp - 0x11A7
            else composite = labUnicode.reverse[prev * 0x110000 + cp] end
        end
        if composite then out[starter] = composite
        else table.insert(out, cp); if cc == 0 then starter = #out end; lastClass = cc end
    end
    return labUnicode.encode(out)
end
labUnicode.control = function(cp) return cp <= 0x1F or cp >= 0x7F and cp <= 0x9F or cp == 0xAD or cp == 0x061C or cp == 0x200B or cp == 0x200E or cp == 0x200F or cp == 0x2028 or cp == 0x2029 or cp >= 0x2060 and cp <= 0x206F or cp >= 0xFFF0 and cp <= 0xFFF8 or cp >= 0xE0000 and cp <= 0xE001F or cp >= 0xE0080 and cp <= 0xE00FF or cp >= 0xE01F0 and cp <= 0xE0FFF end
labUnicode.extend = function(cp) return (labUnicode.classes[cp] or 0) > 0 or cp == 0x200C or cp == 0x200D or cp >= 0xFE00 and cp <= 0xFE0F or cp >= 0xE0100 and cp <= 0xE01EF or cp >= 0x1F3FB and cp <= 0x1F3FF or cp >= 0xE0020 and cp <= 0xE007F or cp == 0xFF9E or cp == 0xFF9F end
labUnicode.prepend = function(cp) return cp >= 0x0600 and cp <= 0x0605 or cp == 0x06DD or cp == 0x070F or cp == 0x08E2 or cp == 0x0D4E or cp == 0x110BD or cp == 0x111C2 or cp == 0x111C3 or cp == 0x1193F or cp == 0x11941 or cp == 0x11A3A or cp >= 0x11A84 and cp <= 0x11A89 or cp == 0x11D46 or cp == 0x11F02 or cp >= 0x13430 and cp <= 0x1343F end
labUnicode.spacing = function(cp) return cp == 0x09BE or cp == 0x09D7 or cp == 0x0B3E or cp == 0x0B57 or cp == 0x0BBE or cp == 0x0BD7 or cp == 0x0CC2 or cp == 0x0CD5 or cp == 0x0CD6 or cp == 0x0D3E or cp == 0x0D57 or cp == 0x0DCF or cp == 0x0DDF or cp == 0x102B or cp == 0x102C or cp == 0x1038 or cp == 0x17B6 or cp >= 0x11720 and cp <= 0x11726 end
labUnicode.hangulType = function(cp)
    if cp >= 0x1100 and cp <= 0x115F or cp >= 0xA960 and cp <= 0xA97C then return "L" end
    if cp >= 0x1160 and cp <= 0x11A7 or cp >= 0xD7B0 and cp <= 0xD7C6 then return "V" end
    if cp >= 0x11A8 and cp <= 0x11FF or cp >= 0xD7CB and cp <= 0xD7FB then return "T" end
    if cp >= 0xAC00 and cp <= 0xD7A3 then return (cp - 0xAC00) % 28 == 0 and "LV" or "LVT" end
    return nil
end
labUnicode.pictographic = function(cp) return cp >= 0x1F000 and cp <= 0x1FAFF or cp >= 0x2600 and cp <= 0x27BF or cp >= 0x2300 and cp <= 0x23FF or cp == 0x00A9 or cp == 0x00AE or cp == 0x203C or cp == 0x2049 or cp == 0x2122 or cp == 0x2139 or cp >= 0x2194 and cp <= 0x2199 or cp >= 0x21A9 and cp <= 0x21AA or cp == 0x3030 or cp == 0x303D or cp == 0x3297 or cp == 0x3299 end
labUnicode.graphemes = function(text)
    if native.type(text) ~= "string" then error("utf8.graphemes expects a string", 2) end
    if not utf8Valid(text) then error("invalid UTF-8 string", 2) end
    labUnicode.load(); local out, i, previous, start, ri, pict, zwj = {}, 1, nil, 1, 0, false, false
    while i <= #text do
        local cp = utf8.codepoint(text, i); local nextPos = utf8.offset(text, 2, i) or (#text + 1); local isRI = cp >= 0x1F1E6 and cp <= 0x1F1FF
        local join = false
        if previous ~= nil then
            local a, b = labUnicode.hangulType(previous), labUnicode.hangulType(cp)
            if previous == 0x0D and cp == 0x0A then join = true
            elseif labUnicode.control(previous) or labUnicode.control(cp) then join = false
            elseif labUnicode.extend(cp) or labUnicode.spacing(cp) then join = true
            elseif labUnicode.prepend(previous) then join = true
            elseif a == "L" and (b == "L" or b == "V" or b == "LV" or b == "LVT") or (a == "LV" or a == "V") and (b == "V" or b == "T") or (a == "LVT" or a == "T") and b == "T" then join = true
            elseif previous >= 0x1F1E6 and previous <= 0x1F1FF and isRI and ri % 2 == 1 then join = true
            elseif previous == 0x200D and zwj and labUnicode.pictographic(cp) then join = true end
        end
        if previous ~= nil and not join then table.insert(out, { start, i - 1 }); start = i; ri = 0; pict = false; zwj = false end
        if isRI then ri += 1 else ri = 0 end
        if labUnicode.pictographic(cp) then pict = true; zwj = false elseif cp == 0x200D then zwj = pict elseif not labUnicode.extend(cp) then pict = false; zwj = false end
        previous = cp; i = nextPos
    end
    if #text > 0 then table.insert(out, { start, #text }) end
    local index = 0; return function() index += 1; if out[index] then return out[index][1], out[index][2] end; return nil end
end

-- Datatypes not bundled by Lune are explicit, bounded shims.
labPath2D = {}
labPath2D.point = function(...)
    local args = table.pack(...); local position, left, right = args[1], args[2], args[3]
    if args.n > 0 and position == nil then error("invalid argument #1 to 'new' (UDim2 expected, got nil)", 2) end
    local value = native.newproxy(true); typeTags[value] = "Path2DControlPoint"
    position = position or roblox.UDim2.new(); left = left or roblox.UDim2.new(); right = right or roblox.UDim2.new()
    if native.typeof(position) ~= "UDim2" or native.typeof(left) ~= "UDim2" or native.typeof(right) ~= "UDim2" then error("invalid argument #1 to 'new' (UDim2 expected, got " .. native.typeof(position) .. ")", 2) end
    local mt = native.getmetatable(value); mt.__index = function(_, key) if key == "Position" then return position elseif key == "LeftTangent" then return left elseif key == "RightTangent" then return right end; return nil end
    mt.__newindex = function(_, key) error("Path2DControlPoint." .. safeString(key, 40) .. " is read-only", 2) end
    mt.__metatable = "The metatable is locked"; mt.__tostring = function() return "Path2DControlPoint" end
    return value
end
nativeWrappers[labPath2D.point] = true; nativeFunctionNames[labPath2D.point] = "new"
labPath2D.ControlPoint = table.freeze({ new = labPath2D.point })
labPath2D.state = function(self)
    local ctx = contextOf(self); ctx.path2d = ctx.path2d or {}
    if not ctx.path2d[self] then ctx.path2d[self] = { points = {}, selected = 1, dirty = true } end
    return ctx.path2d[self]
end
labPath2D.size = function(self)
    local parent = self.Parent; if not parent then return roblox.Vector2.new(100, 100) end
    local ctx = contextOf(self); local viewport = ctx and ctx.input and ctx.input.viewport or roblox.Vector2.new(1920, 1080)
    local function container(instance)
        if not instance then return viewport end
        local ok, size = native.pcall(function() return instance.AbsoluteSize end); if ok and size and size.X > 0 and size.Y > 0 then return size end
        local ok2, value = native.pcall(function() return instance.Size end); if ok2 and native.typeof(value) == "UDim2" then local outer = container(instance.Parent); return roblox.Vector2.new(value.X.Scale * outer.X + value.X.Offset, value.Y.Scale * outer.Y + value.Y.Offset) end
        return viewport
    end
    return container(parent)
end
labPath2D.xy = function(value, size) return { value.X.Scale * size.X + value.X.Offset, value.Y.Scale * size.Y + value.Y.Offset } end
labPath2D.pointXY = function(point, size)
    return { p = labPath2D.xy(point.Position, size), l = labPath2D.xy(point.LeftTangent, size), r = labPath2D.xy(point.RightTangent, size) }
end
labPath2D.controls = function(self)
    local state = labPath2D.state(self); local size = labPath2D.size(self); local points = {}
    for _, point in ipairs(state.points) do table.insert(points, labPath2D.pointXY(point, size)) end
    return points, size
end
labPath2D.segment = function(points, i, closed)
    local a = points[i]; local b = points[i + 1] or (closed and points[1])
    if not a or not b then return nil end
    return a.p, { a.p[1] + a.r[1], a.p[2] + a.r[2] }, { b.p[1] + b.l[1], b.p[2] + b.l[2] }, b.p
end
labPath2D.evaluate = function(a, b, c, d, t)
    local u = 1 - t; return { u*u*u*a[1] + 3*u*u*t*b[1] + 3*u*t*t*c[1] + t*t*t*d[1], u*u*u*a[2] + 3*u*u*t*b[2] + 3*u*t*t*c[2] + t*t*t*d[2] }
end
labPath2D.derivative = function(a, b, c, d, t)
    local u = 1 - t; return { 3*u*u*(b[1]-a[1]) + 6*u*t*(c[1]-b[1]) + 3*t*t*(d[1]-c[1]), 3*u*u*(b[2]-a[2]) + 6*u*t*(c[2]-b[2]) + 3*t*t*(d[2]-c[2]) }
end
labPath2D.parameter = function(self, t)
    if native.type(t) ~= "number" or t ~= t or t < 0 or t > 1 then error("Path2D parameter must be between 0 and 1", 2) end
    local state = labPath2D.state(self); if #state.points < 2 then error("Path2D requires at least two control points", 2) end
    local closed = self.Closed == true and #state.points >= 3; local n = #state.points - (closed and 0 or 1); local scaled = t * n
    local index = math.min(math.floor(scaled) + 1, n); local localT = scaled - (index - 1)
    if t == 1 then index = n; localT = 1 end
    local points, size = labPath2D.controls(self); local a, b, c, d = labPath2D.segment(points, index, closed)
    return a, b, c, d, localT, size
end
labPath2D.position = function(self, t)
    local a, b, c, d, localT, size = labPath2D.parameter(self, t); local p = labPath2D.evaluate(a, b, c, d, localT)
    return roblox.UDim2.new(size.X > 0 and p[1] / size.X or 0, 0, size.Y > 0 and p[2] / size.Y or 0, 0)
end
labPath2D.tangent = function(self, t)
    local a, b, c, d, localT = labPath2D.parameter(self, t); local p = labPath2D.derivative(a, b, c, d, localT)
    return roblox.Vector2.new(p[1], p[2])
end
labPath2D.table = function(self)
    local state = labPath2D.state(self); local size = labPath2D.size(self); local key = tostring(size.X) .. ":" .. tostring(size.Y) .. ":" .. tostring(self.Closed)
    if not state.dirty and state.key == key then return state.arc, state.length end
    local points = labPath2D.controls(self); local closed = self.Closed == true and #points >= 3; local n = #points - (closed and 0 or 1); local arc, length = {}, 0
    for i = 1, n do
        local a, b, c, d = labPath2D.segment(points, i, closed); local previous = a
        for j = 1, 128 do
            local t = j / 128; local current = labPath2D.evaluate(a, b, c, d, t); local dx, dy = current[1] - previous[1], current[2] - previous[2]; length += math.sqrt(dx*dx + dy*dy)
            table.insert(arc, { length = length, t = (i - 1 + t) / n }); previous = current
        end
    end
    state.arc = arc; state.length = length; state.key = key; state.dirty = false
    return arc, length
end
labPath2D.arc = function(self, t)
    if native.type(t) ~= "number" or t ~= t or t < 0 or t > 1 then error("Path2D parameter must be between 0 and 1", 2) end
    local state = labPath2D.state(self); if #state.points < 2 then error("Path2D requires at least two control points", 2) end
    if t == 0 then return 0 end; if t == 1 then return 1 end
    local arc, length = labPath2D.table(self); if length <= 0 then return t end; local target = length * t; local previous = { length = 0, t = 0 }
    for _, row in ipairs(arc) do if row.length >= target then if row.length == previous.length then return row.t end; local f = (target - previous.length) / (row.length - previous.length); return previous.t + (row.t - previous.t) * f end; previous = row end
    return 1
end
labPath2D.bounds = function(self)
    local state = labPath2D.state(self); if #state.points == 0 then return roblox.Rect.new(0, 0, 0, 0) end
    local points = labPath2D.controls(self); local closed = self.Closed == true and #points >= 3; local n = #points - (closed and 0 or 1); local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
    local function add(p) minX = math.min(minX, p[1]); minY = math.min(minY, p[2]); maxX = math.max(maxX, p[1]); maxY = math.max(maxY, p[2]) end
    for _, p in ipairs(points) do add(p.p) end
    for i = 1, n do
        local a, b, c, d = labPath2D.segment(points, i, closed)
        for axis = 1, 2 do
            local x = b[axis] - a[axis]; local y = c[axis] - b[axis]; local z = d[axis] - c[axis]
            local aa = x - 2*y + z; local bb = 2*(y - x); local cc = x
            local function root(t) if t > 0 and t < 1 then add(labPath2D.evaluate(a, b, c, d, t)) end end
            if math.abs(aa) < 1e-10 then if math.abs(bb) > 1e-10 then root(-cc / bb) end
            else local disc = bb*bb - 4*aa*cc; if disc >= 0 then local sq = math.sqrt(disc); root((-bb + sq)/(2*aa)); root((-bb - sq)/(2*aa)) end end
        end
    end
    local thickness = native.type(self.Thickness) == "number" and math.clamp(self.Thickness, 0, 100) / 2 or 0
    return roblox.Rect.new(minX - thickness, minY - thickness, maxX + thickness, maxY + thickness)
end
labPath2D.validate = function(point) if typeTags[point] ~= "Path2DControlPoint" then error("Path2D expects Path2DControlPoint", 2) end; return point end
labPath2D.set = function(self, points)
    if native.type(points) ~= "table" or #points > 100 then error("Path2D supports at most 100 control points", 2) end
    local state = labPath2D.state(self); state.points = {}; for i = 1, #points do state.points[i] = labPath2D.validate(points[i]) end; state.dirty = true; state.selected = math.clamp(state.selected, 1, math.max(1, #state.points))
    fireSignal(signalFor(self, "ControlPointChanged"))
end
local function tagged(value, tag)
    typeTags[value] = tag
    return value
end

labEnum = {}
labEnum.fontAlias = function(value, name)
    if not native.rawequal(value, roblox.Enum.Font) or name ~= "GothamSemibold" then return nil end
    local replacement = value.GothamMedium
    if replacement then emit(activeContext, "enum.alias", { enum = "Font", requested = name, mapped = "GothamMedium", approximation = true, reason = "native Lune reflection lacks GothamSemibold" }); return replacement end
    return nil
end
labEnum.proxy = function(value)
    if value == nil then return nil end
    if enumMaps.values[value] then return value end
    if enumMaps.proxies[value] then return enumMaps.proxies[value] end
    local kind = native.typeof(value); if kind ~= "Enums" and kind ~= "Enum" and kind ~= "EnumItem" then return value end
    local proxy = native.newproxy(true); enumMaps.proxies[value] = proxy; enumMaps.values[proxy] = value; typeTags[proxy] = kind
    local mt = native.getmetatable(proxy)
    local function alias(name)
        if kind == "Enum" then return labEnum.fontAlias(value, name) end
        return nil
    end
    mt.__index = function(_, key)
        if kind == "Enums" and key == "GetEnums" or kind == "Enum" and (key == "FromName" or key == "FromValue" or key == "GetEnumItems") then
            local fn = function(self, ...)
                if self ~= proxy and self ~= value then error("invalid argument #1 to '" .. key .. "' (" .. kind .. " expected, got " .. native.type(self) .. ")", 2) end
                local args = table.pack(...); for i = 1, args.n do args[i] = unwrapValue(args[i]) end
                if key == "FromName" then local replacement = alias(args[1]); if replacement then return labEnum.proxy(replacement) end end
                local result = table.pack(native.pcall(value[key], value, table.unpack(args, 1, args.n)))
                if not result[1] then error(result[2], 2) end
                if key == "GetEnums" or key == "GetEnumItems" then local list = {}; for _, item in ipairs(result[2]) do table.insert(list, labEnum.proxy(item)) end; return list end
                return labEnum.proxy(result[2])
            end
            nativeWrappers[fn] = true; nativeFunctionNames[fn] = key; return fn
        end
        local replacement = alias(key); if replacement then return labEnum.proxy(replacement) end
        local result = value[key]; return labEnum.proxy(result)
    end
    mt.__newindex = function(_, key) error(kind .. "." .. safeString(key, 40) .. " is read-only", 2) end
    mt.__eq = function(a, b) return native.rawequal(enumMaps.values[a] or a, enumMaps.values[b] or b) end
    mt.__tostring = function() return native.tostring(value) end
    mt.__metatable = "The metatable is locked"
    return proxy
end
labEnum.compatibilityEnums = function()
    if labEnum.compatEnum then return labEnum.compatEnum end
    local nativeFont = roblox.Enum.Font
    local compatFont = native.newproxy(true); typeTags[compatFont] = "Enum"; enumMaps.values[compatFont] = nativeFont
    local fm = native.getmetatable(compatFont)
    fm.__index = function(_, key)
        local alias = labEnum.fontAlias(nativeFont, key); if alias then return alias end
        if key == "FromName" then return function(self, name) if self ~= compatFont and self ~= nativeFont then error("invalid Font receiver", 2) end; local replacement = labEnum.fontAlias(nativeFont, name); if replacement then return replacement end; return nativeFont:FromName(name) end end
        return nativeFont[key]
    end
    fm.__newindex = function(_, key) error("Enum.Font." .. safeString(key, 40) .. " is read-only", 2) end
    fm.__eq = function(a, b) return native.rawequal(enumMaps.values[a] or a, enumMaps.values[b] or b) end
    fm.__tostring = function() return native.tostring(nativeFont) end; fm.__metatable = native.getmetatable(nativeFont)
    local compatEnum = native.newproxy(true); typeTags[compatEnum] = "Enums"; enumMaps.values[compatEnum] = roblox.Enum
    local em = native.getmetatable(compatEnum)
    em.__index = function(_, key) if key == "Font" then return compatFont end; return roblox.Enum[key] end
    em.__newindex = function(_, key) error("Enums." .. safeString(key, 40) .. " is read-only", 2) end
    em.__eq = function(a, b) return native.rawequal(enumMaps.values[a] or a, enumMaps.values[b] or b) end
    em.__tostring = function() return native.tostring(roblox.Enum) end; em.__metatable = native.getmetatable(roblox.Enum)
    labEnum.compatEnum = compatEnum; return compatEnum
end
local function enumValue(group, item)
    local ok, value = native.pcall(function() return roblox.Enum[group][item] end)
    if ok then return value end
    return nil
end

local TweenInfo = {}
TweenInfo.new = function(time, style, direction, repeatCount, reverses, delayTime)
    local out = {
        Time = time or 1, EasingStyle = style or enumValue("EasingStyle", "Quad"),
        EasingDirection = direction or enumValue("EasingDirection", "Out"),
        RepeatCount = repeatCount or 0, Reverses = reverses == true, DelayTime = delayTime or 0,
    }
    return tagged(table.freeze(out), "TweenInfo")
end
TweenInfo = table.freeze(TweenInfo)

local function paramObject(tag, defaults)
    local out = copyTable(defaults)
    out.AddToFilter = function(self, value)
        if native.type(value) == "table" then
            for _, v in ipairs(value) do table.insert(self.FilterDescendantsInstances, unwrapValue(v)) end
        else table.insert(self.FilterDescendantsInstances, unwrapValue(value)) end
    end
    return tagged(out, tag)
end

local RaycastParams = table.freeze({ new = function()
    return paramObject("RaycastParams", { FilterDescendantsInstances = {}, FilterType = enumValue("RaycastFilterType", "Exclude"), IgnoreWater = false, CollisionGroup = "Default", RespectCanCollide = false, BruteForceAllSlow = false })
end })
local OverlapParams = table.freeze({ new = function()
    return paramObject("OverlapParams", { FilterDescendantsInstances = {}, FilterType = enumValue("RaycastFilterType", "Exclude"), MaxParts = 0, CollisionGroup = "Default", RespectCanCollide = false, BruteForceAllSlow = false })
end })

-- PCG32 XSH-RR. State is split into two 32-bit limbs: Luau doubles cannot
-- multiply full 64-bit integers exactly. Seed transition is (seed+105)*M+105.
function randomAdd(a, b, c, d)
    local lo = a + c; local carry = math.floor(lo / 4294967296)
    return lo % 4294967296, (b + d + carry) % 4294967296
end
function randomMultiply(lo, hi)
    local a, b, c, d = lo % 65536, math.floor(lo / 65536), hi % 65536, math.floor(hi / 65536)
    local m0, m1, m2 = 0x7f2d, 0x4c95, 0xf42d
    local p = a * m0; local q = a * m1 + b * m0 + math.floor(p / 65536)
    local r = a * m2 + b * m1 + c * m0 + math.floor(q / 65536)
    local s = a * 0x5851 + b * m2 + c * m1 + d * m0 + math.floor(r / 65536)
    local low = (p % 65536) + (q % 65536) * 65536
    local high = (r % 65536) + (s % 65536) * 65536
    return low, high
end
function randomAdvance(state)
    local oldLo, oldHi = state.lo, state.hi
    local low, high = randomMultiply(oldLo, oldHi)
    state.lo, state.hi = randomAdd(low, high, 105, 0)
    return oldLo, oldHi
end
local function randomNext(state)
    local lo, hi = randomAdvance(state)
    local x = bit32.bxor(bit32.bor(bit32.rshift(lo, 27), bit32.lshift(hi, 5)), bit32.rshift(hi, 13))
    local rotation = bit32.rshift(hi, 27)
    return bit32.rrotate(x, rotation)
end
function randomSeed(seed)
    if seed == nil then seed = math.floor(native.time()) % 4294967296 end
    if native.type(seed) ~= "number" then error("invalid argument #1 to 'new' (number expected, got " .. native.type(seed) .. ")", 2) end
    if seed ~= seed or seed < -9007199254740991 or seed > 9007199254740991 then seed = 0 end
    seed = seed < 0 and math.ceil(seed) or math.floor(seed)
    local lo, hi = seed % 4294967296, math.floor(seed / 4294967296) % 4294967296
    lo, hi = randomAdd(lo, hi, 105, 0)
    local state = { lo = lo, hi = hi }; local low, high = randomMultiply(lo, hi); state.lo, state.hi = randomAdd(low, high, 105, 0)
    return state
end
function randomInteger(state, min, max)
    if native.type(min) ~= "number" or native.type(max) ~= "number" then error("Random:NextInteger expects numbers", 2) end
    min = min < 0 and math.ceil(min) or math.floor(min); max = max < 0 and math.ceil(max) or math.floor(max)
    if min > max then min, max = max, min end
    local range = max - min + 1
    if range <= 0 or range > 4294967295 then error("Random integer range is too large", 2) end
    return min + math.floor(randomNext(state) * range / 4294967296)
end
function randomNumber(state, min, max)
    if min == nil then min = 0 end; if max == nil then max = 1 end
    if native.type(min) ~= "number" or native.type(max) ~= "number" then error("Random:NextNumber expects numbers", 2) end
    if min > max then min, max = max, min end
    local low, high = randomNext(state), randomNext(state)
    return min + (high / 4294967296 + low / 18446744073709551616) * (max - min)
end
local Random = {}
function randomObject(state)
    local value = native.newproxy(true); randomStates[value] = state; typeTags[value] = "Random"
    local mt = native.getmetatable(value)
    local function method(name, fn)
        nativeWrappers[fn] = true; nativeFunctionNames[fn] = name; return fn
    end
    mt.__index = function(_, key)
        if key == "NextNumber" then return method(key, function(self, min, max) if self ~= value then error("invalid argument #1 to 'NextNumber' (Random expected)", 2) end; return randomNumber(state, min, max) end) end
        if key == "NextInteger" then return method(key, function(self, min, max) if self ~= value then error("invalid argument #1 to 'NextInteger' (Random expected)", 2) end; return randomInteger(state, min, max) end) end
        if key == "Clone" then return method(key, function(self) if self ~= value then error("invalid argument #1 to 'Clone' (Random expected)", 2) end; return randomObject({ lo = state.lo, hi = state.hi }) end) end
        if key == "NextUnitVector" then return method(key, function(self) if self ~= value then error("invalid argument #1 to 'NextUnitVector' (Random expected)", 2) end; local z = randomNumber(state, -1, 1); local a = randomNumber(state, 0, 2 * math.pi); local r = math.sqrt(math.max(0, 1 - z * z)); return roblox.Vector3.new(r * math.cos(a), r * math.sin(a), z) end) end
        if key == "Shuffle" then return method(key, function(self, list)
            if self ~= value then error("invalid argument #1 to 'Shuffle' (Random expected)", 2) end
            if native.type(list) ~= "table" then error("Random:Shuffle expects a table", 2) end
            local n = #list; for i = 1, n do if native.rawget(list, i) == nil then error("Random:Shuffle cannot shuffle a table with holes", 2) end end
            for i = n, 2, -1 do local j = randomInteger(state, 1, i); local a, b = native.rawget(list, i), native.rawget(list, j); native.rawset(list, i, b); native.rawset(list, j, a) end
        end) end
        return nil
    end
    mt.__newindex = function(_, key) error("Random." .. safeString(key, 40) .. " is read-only", 2) end
    mt.__metatable = "The metatable is locked"; mt.__tostring = function() return "Random" end
    return value
end
Random.new = function(seed) return randomObject(randomSeed(seed)) end
nativeWrappers[Random.new] = true; nativeFunctionNames[Random.new] = "new"
Random = table.freeze(Random)

local DateTime = {}
local function dateObject(value)
    local out = { UnixTimestamp = value.unixTimestamp, UnixTimestampMillis = value.unixTimestampMillis }
    out.ToUniversalTime = function() return value:toUniversalTime() end
    out.ToLocalTime = function() return value:toLocalTime() end
    out.ToIsoDate = function() return value:toRfc3339() end
    out.FormatUniversalTime = function(_, format, locale) return value:formatUniversalTime(format or "%Y-%m-%d %H:%M:%S", locale or "en") end
    out.FormatLocalTime = function(_, format, locale) return value:formatLocalTime(format or "%Y-%m-%d %H:%M:%S", locale or "en") end
    return tagged(table.freeze(out), "DateTime")
end
DateTime.now = function() return dateObject(datetime.now()) end
DateTime.fromUnixTimestamp = function(n) return dateObject(datetime.fromUnixTimestamp(n)) end
DateTime.fromUnixTimestampMillis = function(n) return dateObject(datetime.fromUnixTimestamp(n / 1000)) end
local function dateValues(year, month, day, hour, minute, second, millisecond)
    if native.type(year) == "table" then return year end
    return { year = year or 1970, month = month or 1, day = day or 1, hour = hour or 0, minute = minute or 0, second = second or 0, millisecond = millisecond or 0 }
end
DateTime.fromUniversalTime = function(...) return dateObject(datetime.fromUniversalTime(dateValues(...))) end
DateTime.fromLocalTime = function(...) return dateObject(datetime.fromLocalTime(dateValues(...))) end
DateTime.fromIsoDate = function(s) return dateObject(datetime.fromRfc3339(s)) end
DateTime = table.freeze(DateTime)

local function virtualFS(ctx)
    local files, dirs = {}, { [""] = true }
    local total = 0
    local function ensureParent(path)
        local parent = parentPath(path)
        if parent == "" then return end
        local parts = {}
        for part in string.gmatch(parent, "[^/]+") do
            table.insert(parts, part)
            dirs[table.concat(parts, "/")] = true
        end
    end
    local function read(path)
        path = virtualPath(path)
        if files[path] == nil then error("virtual file not found: " .. path, 2) end
        emit(ctx, "vfs.read", { path = path, bytes = #files[path], sha256 = sha256(files[path]), value = files[path] })
        return files[path]
    end
    local function write(path, value)
        path = virtualPath(path)
        if path == "" then error("invalid virtual file path", 2) end
        if native.type(value) ~= "string" then error("writefile expects a string", 2) end
        local previous = files[path]; local old = previous and #previous or 0
        ensureParent(path)
        files[path] = value
        total = total - old + #value
        emit(ctx, "vfs.write", { path = path, bytes = #value, sha256 = sha256(value), value = value, old = previous, created = previous == nil })
    end
    local function list(path)
        path = path and virtualPath(path) or ""
        if path ~= "" and not dirs[path] then error("virtual folder not found: " .. path, 2) end
        local out = {}
        for name in native.pairs(files) do if path == "" or string.sub(name, 1, #path + 1) == path .. "/" then table.insert(out, name) end end
        for name in native.pairs(dirs) do if name ~= "" and (path == "" or string.sub(name, 1, #path + 1) == path .. "/") then table.insert(out, name) end end
        table.sort(out)
        return out
    end
    return {
        read = read, write = write, list = list,
        exists = function(path) path = virtualPath(path); return files[path] ~= nil end,
        folder = function(path) path = virtualPath(path); return dirs[path] == true end,
        mkdir = function(path) path = virtualPath(path); if path ~= "" then ensureParent(path .. "/x"); dirs[path] = true; emit(ctx, "vfs.mkdir", { path = path }) end end,
        delete = function(path) path = virtualPath(path); if files[path] == nil then error("virtual file not found: " .. path, 2) end; local previous = files[path]; total -= #previous; files[path] = nil; emit(ctx, "vfs.delete", { path = path, value = previous }) end,
        deleteDir = function(path)
            path = virtualPath(path)
            if path == "" or not dirs[path] then error("virtual folder not found: " .. path, 2) end
            local removed = {}
            for name in native.pairs(files) do if string.sub(name, 1, #path + 1) == path .. "/" then removed[name] = files[name]; total -= #files[name]; files[name] = nil end end
            for name in native.pairs(dirs) do if name == path or string.sub(name, 1, #path + 1) == path .. "/" then dirs[name] = nil end end
            emit(ctx, "vfs.deleteDir", { path = path, removed = removed })
        end,
        append = function(path, value) local normalized = virtualPath(path); local old = files[normalized] or ""; if native.type(value) ~= "string" then error("appendfile expects a string", 2) end; emit(ctx, "vfs.append", { path = normalized, value = value, bytes = #value }); write(path, old .. value) end,
        snapshot = function() return copyTable(files) end,
    }
end

redactURL = function(url)
    if native.type(url) ~= "string" then return "<invalid>" end
    url = string.gsub(url, "(https?://)[^/@]+@", "%1<redacted>@")
    url = string.gsub(url, "([?&])([^=&#]+)=([^&#]+)", function(prefix, key, value)
        local lower = string.lower(key)
        if lower == "token" or lower == "key" or lower == "auth" or lower == "session" or lower == "cookie" or lower == "signature" or lower == "password" then return prefix .. key .. "=<redacted>" end
        return prefix .. key .. "=" .. value
    end)
    return url
end

local function loadFixtures(path)
    if not path then return {} end
    local data = readHost(path, 0)
    local ok, decoded = native.pcall(function() return serde.decode("json", data) end)
    if not ok or native.type(decoded) ~= "table" then error("invalid HTTP fixture JSON: " .. safeString(decoded, 256), 2) end
    return decoded
end

local function responseObject(entry, method, url)
    local data = native.type(entry) == "string" and { body = entry } or entry
    if native.type(data) ~= "table" then error("invalid HTTP fixture entry", 2) end
    local status = data.status or data.StatusCode or 200
    local body = data.body or data.Body or ""
    if native.type(body) ~= "string" then body = serde.encode("json", body) end
    local headers = data.headers or data.Headers or {}
    return {
        Success = status >= 200 and status < 300, StatusCode = status,
        StatusMessage = data.statusMessage or data.StatusMessage or (status == 200 and "OK" or "Fixture"),
        Headers = headers, Body = body, Url = url, Method = method,
        success = status >= 200 and status < 300, status = status, body = body, headers = headers,
    }
end

local function httpRequest(ctx, options)
    if native.type(options) == "string" then options = { Url = options, Method = "GET" } end
    if native.type(options) ~= "table" then error("request expects a URL or options table", 2) end
    local url = options.Url or options.url
    local method = string.upper(options.Method or options.method or "GET")
    if native.type(url) ~= "string" or not string.match(url, "^https?://") then error("only http(s) fixture URLs are accepted", 2) end
    local key = method .. " " .. url
    local entry = ctx.fixtures[key] or ctx.fixtures[url]
    local body = options.Body or options.body
    local headerNames = {}
    local headers = options.Headers or options.headers
    if native.type(headers) == "table" then for k in native.pairs(headers) do if native.type(k) == "string" then table.insert(headerNames, k) end end end
    ctx.httpAttempts = (ctx.httpAttempts or 0) + 1
    emit(ctx, "http.request", { method = method, url = redactURL(url), urlRaw = url, fixture = entry ~= nil, network = false, body = body, bodyBytes = native.type(body) == "string" and #body or 0, bodyHash = native.type(body) == "string" and sha256(body) or nil, headers = headers, headerNames = headerNames })
    if entry == nil then
        emit(ctx, "http.blocked", { method = method, url = redactURL(url), urlRaw = url, reason = "no offline fixture; network disabled" })
        return { Success = false, StatusCode = 0, StatusMessage = "OFFLINE_FIXTURE_MISSING", Headers = {}, Body = "", success = false, status = 0, body = "", headers = {} }
    end
    local response = responseObject(entry, method, url); emit(ctx, "http.response", { method = method, url = redactURL(url), urlRaw = url, status = response.StatusCode, headers = response.Headers, body = response.Body, network = false }); return response
end

local AES_SBOX = hexDecode("637c777bf26b6fc53001672bfed7ab76ca82c97dfa5947f0add4a2af9ca472c0b7fd9326363ff7cc34a5e5f171d8311504c723c31896059a071280e2eb27b27509832c1a1b6e5aa0523bd6b329e32f8453d100ed20fcb15b6acbbe394a4c58cfd0efaafb434d338545f9027f503c9fa851a3408f929d38f5bcb6da2110fff3d2cd0c13ec5f974417c4a77e3d645d197360814fdc222a908846eeb814de5e0bdbe0323a0a4906245cc2d3ac629195e479e7c8376d8dd54ea96c56f4ea657aae08ba78252e1ca6b4c6e8dd741f4bbd8b8a703eb5664803f60e613557b986c11d9ee1f8981169d98e949b1e87e9ce5528df8ca1890dbfe6426841992d0fb054bb16")
local AES_INV = {}; for i = 1, 256 do AES_INV[string.byte(AES_SBOX, i)] = i - 1 end
local function aesMul(a, b)
    local out = 0
    for _ = 1, 8 do if bit32.band(b, 1) ~= 0 then out = bit32.bxor(out, a) end; b = bit32.rshift(b, 1); local high = bit32.band(a, 128) ~= 0; a = bit32.band(bit32.lshift(a, 1), 255); if high then a = bit32.bxor(a, 0x1b) end end
    return out
end
local function aesXor(a, b) local out = {}; for i = 1, #a do out[i] = bit32.bxor(a[i], b[i]) end; return out end
local function aesBytes(text) local out = {}; for i = 1, #text do out[i] = string.byte(text, i) end; return out end
local function aesString(bytes) local out = {}; for i = 1, #bytes do out[i] = string.char(bytes[i]) end; return table.concat(out) end
local function aesSchedule(key)
    if #key ~= 16 and #key ~= 24 and #key ~= 32 then error("AES key must be 16, 24 or 32 raw bytes", 2) end
    local nk, rounds, words, rcon = #key / 4, #key / 4 + 6, {}, 1
    for i = 0, nk - 1 do words[i] = { string.byte(key, i * 4 + 1, i * 4 + 4) } end
    for i = nk, 4 * (rounds + 1) - 1 do
        local temp = { table.unpack(words[i - 1]) }
        if i % nk == 0 then temp = { temp[2], temp[3], temp[4], temp[1] }; for j = 1, 4 do temp[j] = string.byte(AES_SBOX, temp[j] + 1) end; temp[1] = bit32.bxor(temp[1], rcon); rcon = aesMul(rcon, 2)
        elseif nk == 8 and i % nk == 4 then for j = 1, 4 do temp[j] = string.byte(AES_SBOX, temp[j] + 1) end end
        words[i] = aesXor(words[i - nk], temp)
    end
    local schedule = {}; for r = 0, rounds do local keyBytes = {}; for c = 0, 3 do for j = 1, 4 do keyBytes[c * 4 + j] = words[r * 4 + c][j] end end; schedule[r] = keyBytes end
    return schedule, rounds
end
local function aesShift(state, inverse)
    local out = {}; for c = 0, 3 do for r = 0, 3 do local from = inverse and (c - r) % 4 or (c + r) % 4; out[1 + r + 4 * c] = state[1 + r + 4 * from] end end; return out
end
local function aesMix(state, inverse)
    local out = {}
    for c = 0, 3 do
        local a, b, d, e = state[1 + 4*c], state[2 + 4*c], state[3 + 4*c], state[4 + 4*c]
        if inverse then
            out[1+4*c] = bit32.bxor(aesMul(a,14),aesMul(b,11),aesMul(d,13),aesMul(e,9)); out[2+4*c] = bit32.bxor(aesMul(a,9),aesMul(b,14),aesMul(d,11),aesMul(e,13)); out[3+4*c] = bit32.bxor(aesMul(a,13),aesMul(b,9),aesMul(d,14),aesMul(e,11)); out[4+4*c] = bit32.bxor(aesMul(a,11),aesMul(b,13),aesMul(d,9),aesMul(e,14))
        else
            out[1+4*c] = bit32.bxor(aesMul(a,2),aesMul(b,3),d,e); out[2+4*c] = bit32.bxor(a,aesMul(b,2),aesMul(d,3),e); out[3+4*c] = bit32.bxor(a,b,aesMul(d,2),aesMul(e,3)); out[4+4*c] = bit32.bxor(aesMul(a,3),b,d,aesMul(e,2))
        end
    end
    return out
end
local function aesBlock(block, schedule, rounds, decrypt)
    local state = aesBytes(block); state = aesXor(state, schedule[decrypt and rounds or 0])
    if not decrypt then
        for r = 1, rounds do
            for i = 1, 16 do state[i] = string.byte(AES_SBOX, state[i] + 1) end
            state = aesShift(state, false); if r ~= rounds then state = aesMix(state, false) end; state = aesXor(state, schedule[r])
        end
    else
        for r = rounds - 1, 0, -1 do
            state = aesShift(state, true); for i = 1, 16 do state[i] = AES_INV[state[i]] end; state = aesXor(state, schedule[r]); if r ~= 0 then state = aesMix(state, true) end
        end
    end
    return aesString(state)
end
local function aesIncrement(counter)
    for i = #counter, 1, -1 do if counter[i] < 255 then counter[i] += 1; break end; counter[i] = 0 end
end
local function aesCipher(data, key, iv, mode, decrypt)
    if native.type(data) ~= "string" or native.type(key) ~= "string" then error("AES expects data and key strings", 2) end
    mode = string.upper(mode or "CBC"); mode = string.gsub(mode, "^AES%-", ""); if mode == "AES" then mode = "CBC" end
    if mode ~= "CBC" and mode ~= "CTR" then error("unsupported AES mode: " .. mode, 2) end
    if iv == nil then iv = string.rep("\0", 16) end
    if native.type(iv) ~= "string" or #iv ~= 16 then error("AES IV must be 16 raw bytes", 2) end
    local schedule, rounds = aesSchedule(key); local out = {}; local blockCount = math.ceil(#data / 16)
    if mode == "CBC" and not decrypt then local pad = 16 - (#data % 16); data ..= string.rep(string.char(pad), pad); blockCount = #data / 16 end
    if mode == "CBC" and decrypt and #data % 16 ~= 0 then error("AES-CBC ciphertext must be a multiple of 16 bytes", 2) end
    if mode == "CBC" then
        local previous = iv
        for i = 0, blockCount - 1 do local block = string.sub(data, i*16+1, i*16+16); if decrypt then local plain = aesXor(aesBytes(aesBlock(block, schedule, rounds, true)), aesBytes(previous)); table.insert(out, aesString(plain)); previous = block else local mixed = aesXor(aesBytes(block), aesBytes(previous)); previous = aesBlock(aesString(mixed), schedule, rounds, false); table.insert(out, previous) end end
        local result = table.concat(out)
        if decrypt then local pad = string.byte(result, -1); if not pad or pad < 1 or pad > 16 then error("invalid AES-CBC PKCS7 padding", 2) end; for i = #result - pad + 1, #result do if string.byte(result, i) ~= pad then error("invalid AES-CBC PKCS7 padding", 2) end end; result = string.sub(result, 1, #result - pad) end
        return result
    end
    local counter = aesBytes(iv)
    for i = 0, blockCount - 1 do local block = string.sub(data, i*16+1, i*16+16); local stream = aesBlock(aesString(counter), schedule, rounds, false); local bytes = {}; for j = 1, #block do bytes[j] = bit32.bxor(string.byte(block,j), string.byte(stream,j)) end; table.insert(out, aesString(bytes)); aesIncrement(counter) end
    return table.concat(out)
end

local gcmCipher
 do
local function gcmShiftRight(value)
    local out, carry = {}, 0
    for i = 1, 16 do local nextCarry = bit32.band(value[i], 1); out[i] = bit32.bor(bit32.rshift(value[i], 1), carry == 1 and 128 or 0); carry = nextCarry end
    return out
end
local function gcmMultiply(x, y)
    local z, v = {}, aesBytes(aesString(y))
    for i = 1, 16 do z[i] = 0 end
    for i = 1, 16 do
        for bit = 7, 0, -1 do
            if bit32.band(x[i], bit32.lshift(1, bit)) ~= 0 then z = aesXor(z, v) end
            local low = bit32.band(v[16], 1) ~= 0; v = gcmShiftRight(v); if low then v[1] = bit32.bxor(v[1], 0xe1) end
        end
    end
    return z
end
local function gcmLength(value)
    local out = {}; for i = 16, 1, -1 do out[i] = value % 256; value = math.floor(value / 256) end; return out
end
local function gcmHash(h, aad, ciphertext)
    local y = {}; for i = 1, 16 do y[i] = 0 end
    local function block(data, offset)
        local x = {}; for i = 1, 16 do x[i] = string.byte(data, offset + i) or 0 end; y = gcmMultiply(aesXor(y, x), h)
    end
    for offset = 0, #aad - 1, 16 do block(aad, offset) end
    for offset = 0, #ciphertext - 1, 16 do block(ciphertext, offset) end
    local lengths = {}; local aLength, cLength = gcmLength(#aad * 8), gcmLength(#ciphertext * 8); for i = 1, 8 do lengths[i] = aLength[8 + i]; lengths[8 + i] = cLength[8 + i] end
    y = gcmMultiply(aesXor(y, lengths), h)
    return aesString(y)
end
gcmCipher = function(data, key, nonce, aad, tagLength, decrypt, suppliedTag)
    if native.type(data) ~= "string" or native.type(key) ~= "string" then error("AES-GCM expects data and key strings", 2) end
    if native.type(nonce) ~= "string" or #nonce == 0 then error("AES-GCM nonce must be nonempty", 2) end
    aad = aad or ""; if native.type(aad) ~= "string" then error("AES-GCM AAD must be a string", 2) end
    tagLength = tagLength or 16; if native.type(tagLength) ~= "number" or tagLength < 4 or tagLength > 16 or tagLength % 1 ~= 0 then error("AES-GCM tag length must be 4 to 16 bytes", 2) end
    local schedule, rounds = aesSchedule(key); local h = aesBytes(aesBlock(string.rep("\0", 16), schedule, rounds, false)); local j
    if #nonce == 12 then j = aesBytes(nonce .. "\0\0\0\1") else j = aesBytes(gcmHash(h, "", nonce)) end
    local counter = { table.unpack(j) }; local function increment() for i = 16, 13, -1 do if counter[i] < 255 then counter[i] += 1; break end; counter[i] = 0 end end
    local ciphertext, tag
    if decrypt then
        if suppliedTag ~= nil then tag = suppliedTag; ciphertext = data else if #data < tagLength then error("AES-GCM ciphertext is shorter than its tag", 2) end; tag = string.sub(data, -tagLength); ciphertext = string.sub(data, 1, #data - tagLength) end
        if native.type(tag) ~= "string" or #tag ~= tagLength then error("AES-GCM tag length mismatch", 2) end
        local expected = aesXor(aesBytes(aesBlock(aesString(j), schedule, rounds, false)), aesBytes(gcmHash(h, aad, ciphertext)))
        local difference = 0; for i = 1, tagLength do difference = bit32.bor(difference, bit32.bxor(string.byte(tag, i), expected[i])) end
        if difference ~= 0 then error("AES-GCM authentication failed", 2) end
    else ciphertext = data end
    local out = {}
    for offset = 0, #ciphertext - 1, 16 do
        increment(); local block = string.sub(ciphertext, offset + 1, offset + 16); local stream = aesBlock(aesString(counter), schedule, rounds, false); local bytes = {}; for i = 1, #block do bytes[i] = bit32.bxor(string.byte(block, i), string.byte(stream, i)) end; table.insert(out, aesString(bytes))
    end
    local result = table.concat(out)
    if decrypt then return result end
    local mask = aesBlock(aesString(j), schedule, rounds, false); tag = aesString(aesXor(aesBytes(mask), aesBytes(gcmHash(h, aad, result)))); return result .. string.sub(tag, 1, tagLength)
end
end

local function cryptoTable(ctx)
    local allowed = { md5 = true, sha1 = true, sha224 = true, sha256 = true, sha384 = true, sha512 = true, ["sha3-224"] = true, ["sha3-256"] = true, ["sha3-384"] = true, ["sha3-512"] = true, blake3 = true }
    local function hash(value, algorithm)
        if native.type(value) ~= "string" then error("hash expects a string", 2) end
        algorithm = string.lower(algorithm or "sha256")
        if not allowed[algorithm] then error("unsupported hash algorithm", 2) end
        emit(ctx, "crypt.hash", { algorithm = algorithm, bytes = #value })
        return serde.hash(algorithm, value)
    end
    local function hmac(value, secret, algorithm)
        if native.type(value) ~= "string" or native.type(secret) ~= "string" then error("hmac expects strings", 2) end
        algorithm = string.lower(algorithm or "sha256")
        if not allowed[algorithm] then error("unsupported HMAC algorithm", 2) end
        emit(ctx, "crypt.hmac", { algorithm = algorithm, bytes = #value })
        return serde.hmac(algorithm, value, secret)
    end
    local function compress(value, format)
        if native.type(value) ~= "string" then error(format .. " expects a string", 2) end
        local ok, result = native.pcall(serde.compress, format, value); if not ok then emit(ctx, "crypt.compress.failed", { format = format, inputBytes = #value, inputSha256 = sha256(value), error = safeString(result, 240), scope = "runtime", confidence = "observed" }); error(result, 2) end
        emit(ctx, "crypt.compress", { format = format, bytes = #value, inputSha256 = sha256(value), outputBytes = #result, outputSha256 = sha256(result), scope = "runtime", confidence = "observed" }); return result
    end
    local function decompress(value, format)
        if native.type(value) ~= "string" then error(format .. " expects a string", 2) end
        local ok, result = native.pcall(serde.decompress, format, value); if not ok then emit(ctx, "crypt.decompress.failed", { format = format, inputBytes = #value, inputSha256 = sha256(value), error = safeString(result, 240), scope = "runtime", confidence = "observed" }); error(result, 2) end
        emit(ctx, "crypt.decompress", { format = format, bytes = #value, inputSha256 = sha256(value), outputBytes = #result, outputSha256 = sha256(result), scope = "runtime", confidence = "observed" }); return result
    end
    local b64e, b64d = auditFunction(ctx, "crypt.base64encode", base64Encode, false), auditFunction(ctx, "crypt.base64decode", base64Decode, false)
    local hexe, hexd = auditFunction(ctx, "crypt.hexencode", hexEncode, false), auditFunction(ctx, "crypt.hexdecode", hexDecode, false)
    local function keyBytes(key, encoding)
        if native.type(key) ~= "string" then error("cipher key must be a string", 2) end
        encoding = encoding and string.lower(encoding) or nil
        if encoding == "raw" then if #key == 16 or #key == 24 or #key == 32 then return key end; error("AES raw key must be 16/24/32 bytes", 2) end
        if encoding == "hex" then key = hexDecode(key) elseif encoding == "base64" then key = base64Decode(key) end
        if encoding then if #key == 16 or #key == 24 or #key == 32 then return key end; error("AES key must decode to 16/24/32 bytes", 2) end
        if (#key == 32 or #key == 48 or #key == 64) and not string.find(key, "[^0-9a-fA-F]") then return hexDecode(key) end
        if string.find(key, "=", 1, true) then local ok, decoded = native.pcall(base64Decode, key); if ok and (#decoded == 16 or #decoded == 24 or #decoded == 32) then return decoded end end
        if #key == 16 or #key == 24 or #key == 32 then return key end
        local ok, decoded = native.pcall(base64Decode, key); if ok and (#decoded == 16 or #decoded == 24 or #decoded == 32) then return decoded end
        error("AES key must be 16/24/32 raw bytes or encoded", 2)
    end
    local function ivBytes(iv, encoding)
        if iv == nil then return string.rep("\0", 16) end
        if native.type(iv) ~= "string" then error("IV must be a string", 2) end
        encoding = encoding and string.lower(encoding) or nil
        if encoding == "raw" then if #iv == 16 then return iv end; error("AES raw IV must be 16 bytes", 2) end
        if encoding == "hex" then iv = hexDecode(iv) elseif encoding == "base64" then iv = base64Decode(iv) end
        if #iv == 16 then return iv end
        if not encoding and #iv == 32 and not string.find(iv, "[^0-9a-fA-F]") then return hexDecode(iv) end
        if not encoding then local ok, decoded = native.pcall(base64Decode, iv); if ok and #decoded == 16 then return decoded end end
        error("AES IV must be 16 raw bytes or encoded", 2)
    end
    local function nonceBytes(nonce, encoding)
        if nonce == nil then return string.rep("\0", 12) end
        if native.type(nonce) ~= "string" or #nonce == 0 then error("AES-GCM nonce must be a nonempty string", 2) end
        encoding = encoding and string.lower(encoding) or nil
        if encoding == "raw" then return nonce end
        if encoding == "hex" then return hexDecode(nonce) end
        if encoding == "base64" then return base64Decode(nonce) end
        if #nonce == 12 or #nonce == 16 then return nonce end
        if #nonce % 2 == 0 and not string.find(nonce, "[^0-9a-fA-F]") then return hexDecode(nonce) end
        local ok, decoded = native.pcall(base64Decode, nonce); if ok and #decoded > 0 then return decoded end
        return nonce
    end
    local function decodeCipher(data, options)
        local encoding = options.encoding and string.lower(options.encoding) or nil
        if options.raw == true or encoding == "raw" then return data end
        if encoding == "hex" then return hexDecode(data) end
        if encoding == "base64" then return base64Decode(data) end
        if #data % 4 == 0 and not string.find(data, "[^A-Za-z0-9+/=]") then local ok, decoded = native.pcall(base64Decode, data); if ok and #decoded > 0 then return decoded end end
        return data
    end
    local function pseudoBytes(n)
        n = n or 32; if native.type(n) ~= "number" or n < 0 or n > 1048576 or n % 1 ~= 0 then error("invalid random byte count", 2) end
        local out = {}; for i = 1, n do table.insert(out, string.char(math.random(0, 255))) end; return table.concat(out)
    end
    local function xorBytes(data, key)
        if native.type(data) ~= "string" or native.type(key) ~= "string" or #key == 0 then error("xor expects data and a nonempty key", 2) end
        local out = {}; for i = 1, #data do out[i] = string.char(bit32.bxor(string.byte(data, i), string.byte(key, (i - 1) % #key + 1))) end; return table.concat(out)
    end
    local function encrypt(data, key, iv, mode)
        local options = native.type(mode) == "table" and mode or {}; mode = native.type(mode) == "table" and (mode.mode or mode.Mode or "CBC") or mode
        mode = string.upper(mode or "CBC"); mode = string.gsub(mode, "^AES%-", ""); if mode == "AES" then mode = "CBC" end
        local k = keyBytes(key, options.keyEncoding); local result
        if mode == "GCM" then result = gcmCipher(data, k, nonceBytes(options.nonce or iv, options.nonceEncoding or options.ivEncoding), options.aad or options.AAD, options.tagLength, false)
        else result = aesCipher(data, k, ivBytes(iv, options.ivEncoding), mode, false) end
        emit(ctx, "crypt.encrypt", { algorithm = "AES-" .. tostring(#k * 8), mode = mode, inputBytes = #data, inputSha256 = sha256(data), outputBytes = #result, outputSha256 = sha256(result), keyBytes = #k, keySha256 = sha256(k), ivProvided = iv ~= nil or options.nonce ~= nil, authenticated = mode == "GCM", scope = "runtime", confidence = "observed" })
        return base64Encode(result)
    end
    local function decrypt(data, key, iv, mode)
        local options = native.type(mode) == "table" and mode or {}; mode = native.type(mode) == "table" and (mode.mode or mode.Mode or "CBC") or mode
        mode = string.upper(mode or "CBC"); mode = string.gsub(mode, "^AES%-", ""); if mode == "AES" then mode = "CBC" end
        if native.type(data) ~= "string" then error("decrypt expects a string", 2) end
        local raw = decodeCipher(data, options); local k = keyBytes(key, options.keyEncoding); local result, ok
        if mode == "GCM" then
            local tag = options.tag
            if native.type(tag) == "string" then local encoding = options.tagEncoding and string.lower(options.tagEncoding) or nil; if encoding == "hex" then tag = hexDecode(tag) elseif encoding == "base64" then tag = base64Decode(tag) elseif not encoding and #tag == 32 and not string.find(tag, "[^0-9a-fA-F]") then tag = hexDecode(tag) elseif not encoding and #tag == 24 and string.find(tag, "=", 1, true) then local ok, decoded = native.pcall(base64Decode, tag); if ok and #decoded == 16 then tag = decoded end end end
            if tag ~= nil and options.tagLength == nil then options.tagLength = #tag end
            ok, result = native.pcall(gcmCipher, raw, k, nonceBytes(options.nonce or iv, options.nonceEncoding or options.ivEncoding), options.aad or options.AAD, options.tagLength, true, tag)
        else ok, result = native.pcall(aesCipher, raw, k, ivBytes(iv, options.ivEncoding), mode, true) end
        if not ok then emit(ctx, "crypt.decrypt.failed", { algorithm = "AES-" .. tostring(#k * 8), mode = mode, inputBytes = #data, inputSha256 = sha256(data), rawInputSha256 = sha256(raw), keyBytes = #k, keySha256 = sha256(k), authenticated = mode == "GCM", error = safeString(result, 240), scope = "runtime", confidence = "observed" }); error(result, 2) end
        emit(ctx, "crypt.decrypt", { algorithm = "AES-" .. tostring(#k * 8), mode = mode, inputBytes = #data, inputSha256 = sha256(data), rawInputSha256 = sha256(raw), outputBytes = #result, outputSha256 = sha256(result), keyBytes = #k, keySha256 = sha256(k), ivProvided = iv ~= nil or options.nonce ~= nil, authenticated = mode == "GCM", scope = "runtime", confidence = "observed" })
        return result
    end
    local out = {
        base64encode = b64e, base64decode = b64d, base64 = table.freeze({ encode = b64e, decode = b64d }),
        hexencode = hexe, hexdecode = hexd, hex = table.freeze({ encode = hexe, decode = hexd }),
        hash = hash, hmac = hmac, encrypt = encrypt, decrypt = decrypt,
        xor = function(data, key) local value = xorBytes(data, key); emit(ctx, "crypt.xor", { bytes = #data, inputSha256 = sha256(data), outputBytes = #value, outputSha256 = sha256(value), keyBytes = #key, keySha256 = sha256(key), scope = "runtime", confidence = "observed" }); return value end,
        random = function(n) emit(ctx, "crypt.random", { bytes = n or 32, cryptographic = false }); return pseudoBytes(n) end,
        generatebytes = function(n) emit(ctx, "crypt.random", { bytes = n or 32, cryptographic = false }); return pseudoBytes(n) end,
        generatekey = function() emit(ctx, "crypt.generatekey", { cryptographic = false }); return base64Encode(pseudoBytes(32)) end,
        lz4compress = function(value) return compress(value, "lz4") end, lz4decompress = function(value) return decompress(value, "lz4") end,
        zstdcompress = function(value) return compress(value, "zstd") end, zstddecompress = function(value) return decompress(value, "zstd") end,
        gzipcompress = function(value) return compress(value, "gzip") end, gzipdecompress = function(value) return decompress(value, "gzip") end,
        brotlicompress = function(value) return compress(value, "brotli") end, brotlidecompress = function(value) return decompress(value, "brotli") end,
        zlibcompress = function(value) return compress(value, "zlib") end, zlibdecompress = function(value) return decompress(value, "zlib") end,
    }
    out.base64_encode = b64e; out.base64_decode = b64d; out.hex_encode = hexe; out.hex_decode = hexd
    out.urlencode = function(value) if native.type(value) ~= "string" then error("urlencode expects a string", 2) end; return (string.gsub(value, "([^A-Za-z0-9%-%._~])", function(c) return string.format("%%%02X", string.byte(c)) end)) end
    out.urldecode = function(value) if native.type(value) ~= "string" then error("urldecode expects a string", 2) end; return (string.gsub(string.gsub(value, "+", " "), "%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)) end
    for _, name in ipairs({ "hash", "hmac", "encrypt", "decrypt", "xor", "random", "generatebytes", "generatekey", "urlencode", "urldecode", "lz4compress", "lz4decompress", "zstdcompress", "zstddecompress", "gzipcompress", "gzipdecompress", "brotlicompress", "brotlidecompress", "zlibcompress", "zlibdecompress" }) do if native.type(out[name]) == "function" then out[name] = auditFunction(ctx, "crypt." .. name, out[name], false) end end
    return table.freeze(out)
end

local function drawingAPI(ctx)
    local drawing = {}
    local fonts = table.freeze({ UI = 0, System = 1, Plex = 2, Monospace = 3 })
    drawing.Fonts = fonts
    drawing.new = function(kind)
        local valid = { Line = true, Text = true, Image = true, Circle = true, Square = true, Quad = true, Triangle = true }
        if not valid[kind] then error("unsupported Drawing kind: " .. safeString(kind, 40), 2) end
        local object = native.newproxy(true)
        local state = { kind = kind, values = { Visible = false, ZIndex = 0, Transparency = 1, Color = 0xffffff, Thickness = 1, Filled = false, Position = roblox.Vector2.zero, Size = roblox.Vector2.zero, Center = roblox.Vector2.zero, Radius = 0, NumSides = 0, Text = "", Font = 0, From = roblox.Vector2.zero, To = roblox.Vector2.zero, PointA = roblox.Vector2.zero, PointB = roblox.Vector2.zero, PointC = roblox.Vector2.zero } }
        drawingStates[object] = state
        typeTags[object] = "Drawing"
        table.insert(ctx.drawings, object)
        local mt = native.getmetatable(object)
        mt.__index = function(_, key)
            if key == "Remove" or key == "Destroy" then return function()
                state.removed = true
                for i = #ctx.drawings, 1, -1 do if ctx.drawings[i] == object then table.remove(ctx.drawings, i) end end
                emit(ctx, "drawing.remove", { kind = kind, id = objectId(object) })
            end end
            if key == "TextBounds" then return roblox.Vector2.new(#(state.values.Text or "") * 8, 16) end
            return state.values[key]
        end
        mt.__newindex = function(_, key, value)
            if state.removed then error("drawing was removed", 2) end
            if key == "TextBounds" then error("TextBounds is read-only", 2) end
            state.values[key] = value
            emit(ctx, "drawing.property", { kind = kind, id = objectId(object), key = key, value = eventValue(ctx, value) })
        end
        mt.__metatable = "The metatable is locked"
        mt.__tostring = function() return "Drawing(" .. kind .. ")" end
        emit(ctx, "drawing.new", { kind = kind, id = objectId(object), rendering = false })
        return object
    end
    drawing.clear = function()
        for _, object in ipairs(ctx.drawings) do if drawingStates[object] then drawingStates[object].removed = true end end
        table.clear(ctx.drawings)
        emit(ctx, "drawing.clear", {})
    end
    return table.freeze(drawing)
end

local function dataStore(ctx, name, scope)
    local key = (scope or "global") .. ":" .. name
    ctx.datastores[key] = ctx.datastores[key] or {}
    local store = ctx.datastores[key]
    local object = {}
    object.GetAsync = function(_, k) local value = store[k]; emit(ctx, "datastore.get", { name = name, scope = scope, key = k, value = value }); return value end
    object.SetAsync = function(_, k, v) local old = store[k]; store[k] = v; emit(ctx, "datastore.set", { name = name, scope = scope, key = k, old = old, value = v }); return v end
    object.UpdateAsync = function(_, k, fn) local old = store[k]; local result = callbackInvoke(ctx, fn, "DataStore.UpdateAsync", table.pack(old)); if not result[1] then error(result[2], 2) end; local value = result[2]; store[k] = value; emit(ctx, "datastore.update", { name = name, scope = scope, key = k, old = old, value = value }); return value end
    object.IncrementAsync = function(_, k, amount) local old = store[k] or 0; store[k] = old + (amount or 1); emit(ctx, "datastore.increment", { name = name, scope = scope, key = k, old = old, amount = amount or 1, value = store[k] }); return store[k] end
    object.RemoveAsync = function(_, k) local old = store[k]; store[k] = nil; emit(ctx, "datastore.remove", { name = name, scope = scope, key = k, value = old }); return old end
    return tagged(table.freeze(object), "GlobalDataStore")
end

local function defaults(instance)
    if native.typeof(instance) ~= "Instance" then return end
    local function setIfMissing(key, value)
        local ok = native.pcall(function() local _ = instance[key] end)
        if not ok then native.pcall(function() instance[key] = value end) end
    end
    if instance:IsA("BasePart") then
        setIfMissing("Position", roblox.Vector3.zero)
        setIfMissing("AssemblyLinearVelocity", roblox.Vector3.zero)
        setIfMissing("AssemblyAngularVelocity", roblox.Vector3.zero)
    end
    if instance:IsA("Player") then
        setIfMissing("UserId", 0); setIfMissing("DisplayName", instance.Name); setIfMissing("AccountAge", 0); setIfMissing("CharacterAppearanceId", 0); setIfMissing("LocaleId", "en-us")
    end
    if instance:IsA("Humanoid") then setIfMissing("Health", 100); setIfMissing("MaxHealth", 100) end
    if instance:IsA("Camera") then setIfMissing("ViewportSize", roblox.Vector2.new(1920, 1080)); setIfMissing("FieldOfView", 70) end
    if instance:IsA("UserInputService") then
        setIfMissing("KeyboardEnabled", true); setIfMissing("MouseEnabled", true); setIfMissing("TouchEnabled", false); setIfMissing("GamepadEnabled", false); setIfMissing("MouseIcon", ""); setIfMissing("MouseIconEnabled", true); setIfMissing("MouseDeltaSensitivity", 1); setIfMissing("MouseBehavior", roblox.Enum.MouseBehavior.Default)
    end
    if instance:IsA("Lighting") then setIfMissing("ClockTime", 14); setIfMissing("Brightness", 2) end
    if instance:IsA("ValueBase") then
        local values = { NumberValue = 0, IntValue = 0, BoolValue = false, StringValue = "", Vector3Value = roblox.Vector3.zero, CFrameValue = roblox.CFrame.identity, ObjectValue = nil }
        if values[instance.ClassName] ~= nil then setIfMissing("Value", values[instance.ClassName]) end
    end
end

local function buildCharacter(ctx, player)
    local character = roblox.Instance.new("Model"); character.Name = player.Name; character.Parent = ctx.workspace
    local function part(name, size, position)
        local item = roblox.Instance.new("Part"); item.Name = name; item.Size = size; item.Position = position; item.CFrame = roblox.CFrame.new(position); item.Anchored = false; item.CanCollide = false; item.Parent = character; trackInstance(ctx, item); return item
    end
    local root = part("HumanoidRootPart", roblox.Vector3.new(2, 2, 1), roblox.Vector3.zero); root.Transparency = 1
    local torso = part("Torso", roblox.Vector3.new(2, 2, 1), roblox.Vector3.zero)
    local head = part("Head", roblox.Vector3.new(2, 1, 1), roblox.Vector3.new(0, 1.5, 0))
    local leftArm = part("Left Arm", roblox.Vector3.new(1, 2, 1), roblox.Vector3.new(-1.5, 0, 0))
    local rightArm = part("Right Arm", roblox.Vector3.new(1, 2, 1), roblox.Vector3.new(1.5, 0, 0))
    local leftLeg = part("Left Leg", roblox.Vector3.new(1, 2, 1), roblox.Vector3.new(-0.5, -2, 0))
    local rightLeg = part("Right Leg", roblox.Vector3.new(1, 2, 1), roblox.Vector3.new(0.5, -2, 0))
    local humanoid = roblox.Instance.new("Humanoid"); humanoid.Name = "Humanoid"; defaults(humanoid); humanoid.WalkSpeed = 16; humanoid.JumpPower = 50; humanoid.Parent = character; trackInstance(ctx, humanoid)
    local function joint(name, a, b, c0, c1)
        local j = roblox.Instance.new("Motor6D"); j.Name = name; j.Part0 = a; j.Part1 = b; j.C0 = c0; j.C1 = c1; j.Parent = a; trackInstance(ctx, j)
    end
    joint("RootJoint", root, torso, roblox.CFrame.identity, roblox.CFrame.identity)
    joint("Neck", torso, head, roblox.CFrame.new(0, 1, 0), roblox.CFrame.new(0, -0.5, 0))
    joint("Left Shoulder", torso, leftArm, roblox.CFrame.new(-1, 0.5, 0), roblox.CFrame.new(0.5, 0.5, 0))
    joint("Right Shoulder", torso, rightArm, roblox.CFrame.new(1, 0.5, 0), roblox.CFrame.new(-0.5, 0.5, 0))
    joint("Left Hip", torso, leftLeg, roblox.CFrame.new(-0.5, -1, 0), roblox.CFrame.new(0, 1, 0))
    joint("Right Hip", torso, rightLeg, roblox.CFrame.new(0.5, -1, 0), roblox.CFrame.new(0, 1, 0))
    character.PrimaryPart = root; trackInstance(ctx, character); return character
end

local function initializePlayer(ctx)
    local players = ctx.game:GetService("Players")
    local workspace = ctx.game:GetService("Workspace")
    if ctx.options.server then return end
    local player = players.LocalPlayer
    if not player then
        player = roblox.Instance.new("Player")
        player.Name = ctx.profile.username or "LocalPlayer"
        player.DisplayName = ctx.profile.displayName or ctx.profile.username or "LocalPlayer"
        player.UserId = ctx.profile.userId or 1
        player.AccountAge = ctx.profile.accountAge or 0
        player.CharacterAppearanceId = ctx.profile.userId or 1
        player.LocaleId = ctx.profile.localeId or "en-us"
        native.pcall(function() player.MembershipType = enumValue("MembershipType", ctx.profile.membershipType or "None") end)
        player.Parent = players
        players.LocalPlayer = player
    end
    if ctx.profile.username then native.pcall(function() player.Name = ctx.profile.username end) end
    if ctx.profile.displayName then native.pcall(function() player.DisplayName = ctx.profile.displayName end) end
    if ctx.profile.userId then native.pcall(function() player.UserId = ctx.profile.userId; player.CharacterAppearanceId = ctx.profile.userId end) end
    if ctx.profile.accountAge then native.pcall(function() player.AccountAge = ctx.profile.accountAge end) end
    if ctx.profile.localeId then native.pcall(function() player.LocaleId = ctx.profile.localeId end) end
    trackInstance(ctx, player)
    local character = player.Character
    if not character then character = buildCharacter(ctx, player); player.Character = character end
    local backpack = player:FindFirstChild("Backpack") or roblox.Instance.new("Backpack"); backpack.Name = "Backpack"; backpack.Parent = player; trackInstance(ctx, backpack)
    local playerGui = player:FindFirstChild("PlayerGui") or roblox.Instance.new("PlayerGui"); playerGui.Name = "PlayerGui"; playerGui.Parent = player; trackInstance(ctx, playerGui)
    local playerScripts = player:FindFirstChild("PlayerScripts") or roblox.Instance.new("PlayerScripts"); playerScripts.Name = "PlayerScripts"; playerScripts.Parent = player; trackInstance(ctx, playerScripts)
    for _, name in ipairs({ "PlayerModule", "RbxCharacterSounds" }) do
        local module = playerScripts:FindFirstChild(name) or roblox.Instance.new("ModuleScript"); module.Name = name; module.Parent = playerScripts
        if name == "PlayerModule" then module.Source = "return { GetControls = function() return { GetMoveVector = function() return Vector3.zero end } end, GetCameras = function() return {} end }" else module.Source = "return {}" end
        trackInstance(ctx, module)
    end
    trackInstance(ctx, character)
    ctx.player = player
    ctx.character = character
    if not workspace.CurrentCamera then
        local camera = roblox.Instance.new("Camera"); defaults(camera); camera.Parent = workspace; workspace.CurrentCamera = camera; trackInstance(ctx, camera)
    else defaults(workspace.CurrentCamera); trackInstance(ctx, workspace.CurrentCamera) end
    if workspace.CurrentCamera then
        local width, height = ctx.profile.viewportWidth or 1920, ctx.profile.viewportHeight or 1080
        native.pcall(function() workspace.CurrentCamera.ViewportSize = roblox.Vector2.new(width, height) end)
        native.pcall(function() workspace.CurrentCamera.CameraSubject = character:FindFirstChildOfClass("Humanoid") end)
        ctx.input.viewport = roblox.Vector2.new(width, height)
    end
end

local function preloadModules(ctx, directory)
    if not directory then return end
    if not fs.isDir(directory) then error("modules directory not found: " .. directory, 2) end
    local modules = ctx.game:GetService("ReplicatedStorage"):FindFirstChild("Modules") or roblox.Instance.new("Folder")
    modules.Name = "Modules"; modules.Parent = ctx.game:GetService("ReplicatedStorage")
    trackInstance(ctx, modules)
    local count, bytes = 0, 0
    local function walk(dir, parent, rel, depth)
        for _, entry in ipairs(fs.readDir(dir)) do
            local path = pathJoin(dir, entry)
            if fs.isDir(path) then
                local folder = roblox.Instance.new("Folder"); folder.Name = entry; folder.Parent = parent; trackInstance(ctx, folder)
                walk(path, folder, pathJoin(rel, entry), depth + 1)
            elseif fs.isFile(path) and (string.match(entry, "%.luau$") or string.match(entry, "%.lua$") or string.match(entry, "%.txt$")) then
                count += 1
                local source = readHost(path, ctx.options.maxSource)
                bytes += #source
                local name = string.gsub(entry, "%.luau$", "")
                name = string.gsub(name, "%.lua$", "")
                name = string.gsub(name, "%.txt$", "")
                local module = roblox.Instance.new("ModuleScript"); module.Name = name; module.Source = source; module.Parent = parent
                trackInstance(ctx, module)
                local relative = pathJoin(rel, entry)
                ctx.modulePaths[relative] = module
                ctx.modulePaths[string.gsub(relative, "%.luau$", "")] = module
                ctx.modulePaths[string.gsub(relative, "%.lua$", "")] = module
                ctx.modulePaths[string.gsub(relative, "%.txt$", "")] = module
                if name == "init" then ctx.modulePaths[rel] = module end
            end
        end
    end
    walk(directory, modules, "", 0)
    emit(ctx, "modules.preloaded", { count = count, directory = directory })
end

local function startFrames(ctx)
    if ctx.frameThread or ctx.stopped then return end
    ctx.frameThread = hostTask.spawn(function()
        local previous = now()
        while not ctx.stopped do
            hostTask.wait(1 / 60)
            if ctx.stopped then break end
            local current = now(); local dt = current - previous; previous = current
            local run = ctx.game:GetService("RunService")
            for _, name in ipairs({ "PreRender", "PreAnimation", "PreSimulation", "Stepped", "Heartbeat", "PostSimulation", "RenderStepped" }) do
                local sig = ctx.signals[run] and ctx.signals[run][name]
                if sig then fireSignal(sig, dt) end
            end
            for _, binding in ipairs(ctx.renderBindings) do
                if binding.active then local ok, err = native.pcall(binding.fn, dt); if not ok then emit(ctx, "callback.error", { signal = "RenderStep:" .. binding.name, error = clip(err, 2048) }) end end
            end
        end
    end)
    table.insert(ctx.threads, ctx.frameThread)
end

local function loadProfile(path)
    if not path then return {} end
    local data = readHost(path, 65536); local ok, value = native.pcall(function() return serde.decode("json", data) end)
    if not ok or native.type(value) ~= "table" then error("invalid profile JSON: " .. safeString(value, 256), 2) end
    local out = {}; local numbers = { placeId = true, gameId = true, creatorId = true, placeVersion = true, privateServerOwnerId = true, userId = true, accountAge = true, viewportWidth = true, viewportHeight = true, fps = true, identity = true, executorVersionNumber = true }
    local strings = { jobId = true, privateServerId = true, username = true, displayName = true, localeId = true, membershipType = true, creatorType = true, robloxVersion = true, executorName = true, executorVersion = true, executorHash = true, architecture = true, platform = true, hwid = true }
    local function put(key, item)
        if numbers[key] and native.type(item) == "number" and item == item and item ~= math.huge and item ~= -math.huge and item >= 0 then
            if key == "viewportWidth" or key == "viewportHeight" then if item >= 1 and item <= 8192 then out[key] = math.floor(item) end
            elseif key == "fps" then if item >= 1 and item <= 1000 then out[key] = item end
            elseif item <= 9007199254740991 then out[key] = math.floor(item) end
        elseif strings[key] and native.type(item) == "string" and #item <= 256 then out[key] = item
        elseif (key == "server" or key == "active") and native.type(item) == "boolean" then out[key] = item end
    end
    for key, item in native.pairs(value) do put(key, item) end
    for _, key in ipairs({ "game", "player", "identity" }) do if native.type(value[key]) == "table" then for k, item in native.pairs(value[key]) do put(k, item) end end end
    if native.type(value.viewport) == "table" then put("viewportWidth", value.viewport.width or value.viewport.x); put("viewportHeight", value.viewport.height or value.viewport.y) end
    if out.membershipType and not enumValue("MembershipType", out.membershipType) then out.membershipType = nil end
    if out.creatorType and not enumValue("CreatorType", out.creatorType) then out.creatorType = nil end
    return out
end

local function newRuntime(options)
    options = options or {}
    if options.audit == nil then options.audit = true end
    if options.auditMode == nil then options.auditMode = "dedup" end
    if options.namecall == nil then options.namecall = "auto" end
    if options.maxEvents == nil then options.maxEvents = 0 end
    if options.maxCalls == nil then options.maxCalls = 0 end
    if options.maxSource == nil then options.maxSource = 0 end
    if options.maxDynamic == nil then options.maxDynamic = 0 end
    if options.maxDepth == nil then options.maxDepth = 0 end
    if options.maxInstances == nil then options.maxInstances = 0 end
    if options.maxValue == nil then options.maxValue = 0 end
    if options.maxValueDepth == nil then options.maxValueDepth = 0 end
    if options.maxScan == nil then options.maxScan = 0 end
    if options.decodeDepth == nil then options.decodeDepth = 16 end
    if options.decodeBytes == nil then options.decodeBytes = 0 end
    if options.instrument == nil then options.instrument = true end
    if options.captureSource == nil then options.captureSource = true end
    if options.journalBatch == nil then options.journalBatch = 1 end
    if options.duration == nil then options.duration = 0.25 end
    if options.timeout == nil then options.timeout = 5 end
    local ctx = {
        options = options, started = now(), stopped = false, events = {}, totalEvents = 0, dropped = 0, audit = options.audit ~= false, auditCalls = 0, auditCounts = {}, profile = options.profileData or (native.type(options.profile) == "table" and options.profile) or {}, logs = {}, closeCallbacks = {}, actions = {}, paths = {}, animations = {}, settingsServices = {}, settingsValues = {}, fflags = {},
        instances = {}, signals = {}, watchers = {}, threads = {}, renderBindings = {}, tweens = {}, drawings = {},
        modulePaths = {}, modules = {}, moduleStack = {}, runningScripts = {}, envs = {}, functions = {}, functionMeta = setmetatable({}, { __mode = "k" }), executorFunctions = {}, threadScripts = {}, datastores = {}, cache = {}, console = { title = "", lines = {}, enabled = false }, touches = {}, core = {}, coreGui = {}, input = { mouseLocation = roblox.Vector2.zero, mouseDelta = roblox.Vector2.zero, viewport = roblox.Vector2.new(1920, 1080) },
        registry = {}, shared = {}, genv = {}, renv = {}, unsupported = {}, dynamicLoads = 0, targetDynamicLoads = 0, printedCompileLoads = 0, depth = 0, namecallProxies = setmetatable({}, { __mode = "k" }), namecallContexts = {}, terminalEvents = {}, observedOutputs = {}, observedDynamic = 0, observedDynamicEvents = {}, observedSpecial = {}, observedSpecialLimited = false, recentCalls = {},
        fps = 60, clipboard = "", teleportQueue = {}, fixtures = options.fixtures or {},
        maxEvents = options.maxEvents, frameThread = nil, limitEvent = false, worker = options.worker == true, silent = options.silent == true, instanceInfo = {}, nextInstanceId = 0, destroyed = {}, propertyCache = {}, journalBuffer = {}, journalChunk = 0, journalAsync = options.journal ~= nil and options.worker ~= true,
    }
    ctx.profile = copyTable(ctx.profile)
    if options.antiTamper then
        local hash = sha256("session:" .. tostring(ctx.profile.userId or 1))
        if ctx.profile.placeId == nil then ctx.profile.placeId = 1 end
        if ctx.profile.gameId == nil then ctx.profile.gameId = 1 end
        if ctx.profile.creatorId == nil then ctx.profile.creatorId = 1 end
        if ctx.profile.jobId == nil then ctx.profile.jobId = string.sub(hash, 1, 8) .. "-" .. string.sub(hash, 9, 12) .. "-" .. string.sub(hash, 13, 16) .. "-" .. string.sub(hash, 17, 20) .. "-" .. string.sub(hash, 21, 32) end
    end
    if options.server == nil and ctx.profile.server ~= nil then options.server = ctx.profile.server end
    ctx.vfs = virtualFS(ctx)
    if ctx.profile.viewportWidth or ctx.profile.viewportHeight then ctx.input.viewport = roblox.Vector2.new(ctx.profile.viewportWidth or 1920, ctx.profile.viewportHeight or 1080) end
    ctx.game = options.place and roblox.deserializePlace(readHost(options.place, 0)) or roblox.Instance.new("DataModel")
    ctx.game.Name = "Game"
    native.pcall(function() ctx.game.PlaceId = ctx.profile.placeId or 0 end)
    native.pcall(function() ctx.game.GameId = ctx.profile.gameId or 0 end)
    native.pcall(function() ctx.game.JobId = ctx.profile.jobId or "" end)
    native.pcall(function() ctx.game.CreatorId = ctx.profile.creatorId or 0 end)
    native.pcall(function() ctx.game.CreatorType = enumValue("CreatorType", ctx.profile.creatorType or "User") end)
    native.pcall(function() ctx.game.PlaceVersion = ctx.profile.placeVersion or 1 end)
    native.pcall(function() ctx.game.PrivateServerId = ctx.profile.privateServerId or "" end)
    native.pcall(function() ctx.game.PrivateServerOwnerId = ctx.profile.privateServerOwnerId or 0 end)
    if ctx.profile.fps then ctx.fps = math.clamp(ctx.profile.fps, 1, 1000) end
    trackInstance(ctx, ctx.game)
    ctx.workspace = ctx.game:GetService("Workspace")
    native.pcall(function() ctx.workspace.Gravity = 196.2 end); native.pcall(function() ctx.workspace.FallenPartsDestroyHeight = -500 end); native.pcall(function() ctx.workspace.StreamingEnabled = false end)
    trackInstance(ctx, ctx.workspace)
    if not options.place and not ctx.workspace:FindFirstChild("Baseplate") then
        local baseplate = roblox.Instance.new("Part"); baseplate.Name = "Baseplate"; baseplate.Size = roblox.Vector3.new(512, 1, 512); baseplate.Position = roblox.Vector3.new(0, -10, 0); baseplate.CFrame = roblox.CFrame.new(0, -10, 0); baseplate.Anchored = true; baseplate.Parent = ctx.workspace; trackInstance(ctx, baseplate)
    end
    for _, name in ipairs({ "Players", "ReplicatedStorage", "ReplicatedFirst", "StarterGui", "StarterPlayer", "StarterPack", "RunService", "UserInputService", "TweenService", "HttpService", "Lighting", "SoundService", "GuiService", "CoreGui", "TextService", "CollectionService", "MarketplaceService", "TeleportService", "ContentProvider", "LogService", "DataStoreService", "LocalizationService", "VirtualInputManager", "Stats", "Chat", "Teams", "ServerScriptService", "ServerStorage", "NetworkClient", "Debris", "PathfindingService", "PhysicsService", "MessagingService", "AnalyticsService", "VoiceChatService", "PolicyService", "ContextActionService", "VRService", "SocialService", "BadgeService", "GroupService", "MemoryStoreService", "TextChatService", "ScriptContext", "HapticService", "GamepadService", "EncodingService", "ProximityPromptService", "ExperienceService", "FriendService", "UserService", "SessionService" }) do
        local ok, service = native.pcall(function() return ctx.game:GetService(name) end)
        if ok and service then defaults(service); trackInstance(ctx, service) end
    end
    initializePlayer(ctx)
    local starter = ctx.game:GetService("StarterPlayer")
    local scripts = starter:FindFirstChild("StarterPlayerScripts") or roblox.Instance.new("StarterPlayerScripts")
    scripts.Name = "StarterPlayerScripts"; scripts.Parent = starter; trackInstance(ctx, scripts)
    ctx.script = roblox.Instance.new("LocalScript"); ctx.script.Name = "Target"; ctx.script.Parent = scripts; trackInstance(ctx, ctx.script)
    ctx.runningScripts[ctx.script] = true
    ctx.settings = roblox.Instance.new("GlobalSettings"); ctx.settings.Name = "GlobalSettings"; trackInstance(ctx, ctx.settings)
    ctx.userSettings = roblox.Instance.new("UserSettings"); ctx.userSettings.Name = "UserSettings"; trackInstance(ctx, ctx.userSettings)
    ctx.hui = ctx.game:GetService("CoreGui"):FindFirstChild("LuneLabGui") or roblox.Instance.new("Folder")
    ctx.hui.Name = "LuneLabGui"; ctx.hui.Parent = ctx.game:GetService("CoreGui"); trackInstance(ctx, ctx.hui)
    if options.place then
        for _, inst in ipairs(ctx.game:GetDescendants()) do trackInstance(ctx, inst) end
    end
    preloadModules(ctx, options.modules)
    ctx.onConnect = function(owner, name)
        if owner and owner.ClassName == "RunService" and ({ Heartbeat = true, RenderStepped = true, Stepped = true, PreSimulation = true, PostSimulation = true, PreAnimation = true, PreRender = true })[name] then startFrames(ctx) end
        if owner and owner.ClassName == "CollectionService" and (string.sub(name, 1, 9) == "tagAdded:" or string.sub(name, 1, 11) == "tagRemoved:" or name == "ItemAdded" or name == "ItemRemoved") then startTagWatcher(ctx) end
        if owner and ({ ChildAdded = true, ChildRemoved = true, DescendantAdded = true, DescendantRemoving = true, AncestryChanged = true, Changed = true })[name] then startWatcher(ctx, owner) end
    end
    activeContext = ctx
    emit(ctx, "runtime.start", { version = VERSION, lune = _VERSION, offline = true, server = options.server == true, profile = options.profile ~= nil or options.profileData ~= nil, placeId = ctx.profile.placeId or 0, userId = ctx.profile.userId or 1, fps = ctx.fps, viewport = { width = ctx.input.viewport.X, height = ctx.input.viewport.Y } })
    return ctx
end

local requireModule, compileSource, makeEnvironment

v10.captureArtifact = function(ctx, source, kind, name)
    if not ctx or native.type(source) ~= "string" then return nil end
    local info = sourceInfo(source, false); local hash = info.sha256
    ctx.artifactHashes = ctx.artifactHashes or {}
    local item = { kind = kind, name = name or kind, bytes = #source, sha256 = hash }
    if ctx.options.artifactDir then
        staticTools.ensureHostDir(ctx.options.artifactDir)
        local path = pathJoin(ctx.options.artifactDir, hash .. ".luau")
        if not fs.isFile(path) then writeHost(path, source) end
        item.path = path
    end
    if kind == "dynamic" or kind == "printed" or kind == "repaired-root" then
        if not ctx.artifactHashes[hash] then
            ctx.artifactHashes[hash] = kind
            ctx.logic = ctx.logic or {}; ctx.logic.sources = ctx.logic.sources or {}; table.insert(ctx.logic.sources, item)
            emit(ctx, "logic.source", item)
        else item.duplicate = true end
    end
    return item
end

v10.printedLuau = function(message)
    if native.type(message) ~= "string" or #message < 32 or #message > 4 * 1024 * 1024 then return false end
    if not string.find(message, "\n", 1, true) then
        local starts = false
        for _, pattern in ipairs({ "^%s*local%s+function", "^%s*local%s+[%w_]+%s*=", "^%s*return%s+function", "^%s*return%s*%(", "^%s*function%s+[%w_]+" }) do if string.match(message, pattern) then starts = true; break end end
        if not starts then return false end
    end
    local evidence = 0
    for _, marker in ipairs({ "local ", "function", "return", "end", "loadstring", "game", "Instance", "while ", "if " }) do if string.find(message, marker, 1, true) then evidence += 1 end end
    if evidence < 3 then return false end
    local ok = native.pcall(function() luau.compile(message, { optimizationLevel = 1, debugLevel = 1 }) end)
    return ok
end

v10.followOutput = function(ctx, script)
    if not ctx.options.followOutput or not ctx.outputQueue or #ctx.outputQueue == 0 then return end
    ctx.followed = ctx.followed or {}; local index = 1
    while index <= #ctx.outputQueue and index <= 16 do
        local entry = ctx.outputQueue[index]; index += 1
        local hash = sha256(entry.message)
        if not ctx.followed[hash] then
            ctx.followed[hash] = true
            if v10.printedLuau(entry.message) then
                local name = "printed:" .. tostring(entry.event); local item = v10.captureArtifact(ctx, entry.message, "printed", name)
                item = item or { kind = "printed", name = name, bytes = #entry.message, sha256 = hash }
                item.event = entry.event; item.syntax = true; item.executed = true
                emit(ctx, "logic.output.source", item)
                ctx.followCompile = true
                local ok, fn = native.pcall(function() return compileSource(ctx, entry.message, name, script) end)
                ctx.followCompile = false
                if not ok then item.error = safeString(fn, 2048); emit(ctx, "logic.follow.error", { name = name, phase = "compile", error = item.error })
                else
                    local result = table.pack(native.pcall(fn))
                    if not result[1] then item.error = safeString(result[2], 2048); emit(ctx, "logic.follow.error", { name = name, phase = "runtime", error = item.error, errorType = native.type(result[2]) })
                    else item.returns = packedValues(result, 2); emit(ctx, "logic.follow.return", { name = name, values = item.returns }) end
                end
                ctx.logic = ctx.logic or {}; ctx.logic.followed = ctx.logic.followed or {}; table.insert(ctx.logic.followed, item)
            end
        end
    end
end

v10.probeUI = function(ctx)
    if not ctx.options.probeUI then return end
    ctx.logic = ctx.logic or {}; ctx.logic.ui = {}; ctx.logic.probes = {}
    local buttons, boxes = {}, {}
    local function property(instance, key) local ok, value = native.pcall(function() return instance[key] end); if ok and (native.type(value) == "string" or native.type(value) == "boolean") then return value end; return nil end
    for _, instance in ipairs(ctx.instances) do
        local class = ctx.instanceInfo[instance] and ctx.instanceInfo[instance].class or instance.ClassName
        if class == "TextButton" or class == "ImageButton" or class == "TextBox" or class == "ScreenGui" or class == "TextLabel" then
            local entry = { class = class, name = property(instance, "Name"), path = labelInstance(instance), text = property(instance, "Text"), placeholder = property(instance, "PlaceholderText"), visible = property(instance, "Visible"), enabled = property(instance, "Enabled"), signals = {} }
            if ctx.signals[instance] then for name, signal in native.pairs(ctx.signals[instance]) do local state = signalStates[signal]; if state and #state.connections > 0 then table.insert(entry.signals, { name = name, connections = #state.connections }) end end end
            table.sort(entry.signals, function(a, b) return a.name < b.name end)
            if #ctx.logic.ui < 512 then table.insert(ctx.logic.ui, entry) end
            if class == "TextButton" or class == "ImageButton" then table.insert(buttons, { instance = instance, entry = entry }) end
            if class == "TextBox" then table.insert(boxes, { instance = instance, entry = entry }) end
        end
    end
    emit(ctx, "ui.inventory", { count = #ctx.logic.ui, buttons = #buttons, textboxes = #boxes, items = ctx.logic.ui })
    local function connected(item, name) for _, signal in ipairs(item.entry.signals) do if signal.name == name then return true end end; return false end
    local function lower(item) return string.lower((item.entry.text or "") .. " " .. (item.entry.name or "") .. " " .. (item.entry.placeholder or "")) end
    local function contains(text, list) for _, word in ipairs(list) do if string.find(text, word, 1, true) then return true end end; return false end
    local skip = { "close", "exit", "destroy", "hide", "discord", "copy", "إغلاق", "اغلاق", "نسخ" }
    local action = { "execute", "run", "start", "enable", "spam", "protection", "</>", "تشغيل", "ابدأ", "ابدا", "تنفيذ", "إرسال", "ارسال", "سبام" }
    local candidates = {}
    for _, button in ipairs(buttons) do
        local name = lower(button)
        if not contains(name, skip) and contains(name, action) and (connected(button, "MouseButton1Click") or connected(button, "Activated")) then table.insert(candidates, button) end
    end
    table.sort(candidates, function(a, b)
        local function score(item) local text = lower(item); if contains(text, { "execute", "run", "تنفيذ" }) then return 3 elseif contains(text, { "start", "enable", "protection", "تشغيل", "ابدأ", "ابدا" }) then return 2 else return 1 end end
        return score(a) > score(b)
    end)
    for _, box in ipairs(boxes) do
        local name = lower(box)
        if contains(name, { "command", "cmd", "أمر", "امر", "اوامر", "أوامر" }) then
            local ok, err = native.pcall(function() box.instance.Text = "__LUNE_LAB_PROBE__" end)
            if ok then local item = { action = "set-text", path = box.entry.path, text = "__LUNE_LAB_PROBE__", synthetic = true }; table.insert(ctx.logic.probes, item); emit(ctx, "ui.probe", item) end
            if not ok then emit(ctx, "ui.probe.error", { action = "set-text", path = box.entry.path, error = safeString(err) }) end
            break
        end
    end
    for i = 1, math.min(4, #candidates) do
        local button = candidates[i]; local signal = connected(button, "MouseButton1Click") and "MouseButton1Click" or "Activated"
        local item = { action = "click", path = button.entry.path, text = button.entry.text, name = button.entry.name, signal = signal, synthetic = true }
        emit(ctx, "ui.probe", item); table.insert(ctx.logic.probes, item)
        ctx.probingUI = button.entry.path; ctx.probeCalls = 0; ctx.probeLimitHit = false
        local ok, err = native.pcall(function() fireSignal(signalFor(button.instance, signal)) end)
        ctx.probingUI = nil
        if not ok then item.error = safeString(err, 2048); emit(ctx, "ui.probe.error", { button = button.entry.path, error = item.error }) end
        if ctx.probeLimitHit then item.limit = 50000 end
        hostTask.wait(0.02)
    end
end

local function stopRuntime(ctx)
    if ctx.stopped then return end
    for _, fn in ipairs(ctx.closeCallbacks or {}) do local ok, err = native.pcall(fn); if not ok then emit(ctx, "callback.error", { signal = "BindToClose", error = clip(err, 2048) }) end end
    ctx.stopped = true
    for _, thread in ipairs(ctx.threads) do native.pcall(hostTask.cancel, thread) end
    for _, pair in native.pairs(ctx.signals) do for _, sig in native.pairs(pair) do local state = signalStates[sig]; if state then state.connections = {}; state.waiters = {} end end end
    for _, d in ipairs(ctx.drawings) do if drawingStates[d] then drawingStates[d].removed = true end end
    emit(ctx, "runtime.stop", { events = #ctx.events, dropped = ctx.dropped, dynamicLoads = ctx.dynamicLoads })
end

local function targetTask(ctx, script)
    local task = {}
    local function track(thread)
        if native.type(thread) == "thread" then table.insert(ctx.threads, thread); ctx.threadScripts[thread] = script end
        return thread
    end
    local function run(fn, args)
        if native.type(fn) ~= "function" then error("task callback must be a function", 2) end
        return function()
            if ctx.stopped then return end
            local result = callbackInvoke(ctx, fn, "task", args)
            if not result[1] then emit(ctx, "task.error", { error = safeString(result[2]) }) end
        end
    end
    task.spawn = function(fn, ...)
        if ctx.stopped then error("runtime stopped", 2) end
        if native.type(fn) == "thread" then return track(hostTask.spawn(fn, ...)) end
        local args = table.pack(...); emit(ctx, "task.spawn", { callback = eventValue(ctx, fn), args = packedValues(args), argsCount = args.n }); return track(hostTask.spawn(run(fn, args)))
    end
    task.defer = function(fn, ...)
        if ctx.stopped then error("runtime stopped", 2) end
        if native.type(fn) == "thread" then return track(hostTask.defer(fn, ...)) end
        local args = table.pack(...); emit(ctx, "task.defer", { callback = eventValue(ctx, fn), args = packedValues(args), argsCount = args.n }); return track(hostTask.defer(run(fn, args)))
    end
    task.delay = function(seconds, fn, ...)
        if ctx.stopped then error("runtime stopped", 2) end
        if native.type(seconds) ~= "number" or seconds ~= seconds or seconds < 0 then error("invalid task delay", 2) end
        if native.type(fn) == "thread" then return track(hostTask.delay(seconds, fn, ...)) end
        local args = table.pack(...); emit(ctx, "task.delay", { seconds = seconds, callback = eventValue(ctx, fn), args = packedValues(args), argsCount = args.n }); return track(hostTask.delay(seconds, run(fn, args)))
    end
    task.wait = function(seconds)
        if ctx.stopped then error("runtime stopped", 2) end
        seconds = seconds or 0
        if native.type(seconds) ~= "number" or seconds ~= seconds or seconds < 0 then error("invalid task wait", 2) end
        emit(ctx, "task.wait", { seconds = seconds }); local elapsed = hostTask.wait(seconds); emit(ctx, "task.wait.return", { elapsed = elapsed }); return elapsed
    end
    task.cancel = function(thread)
        if native.type(thread) ~= "thread" then error("task.cancel expects a thread", 2) end
        emit(ctx, "task.cancel", { thread = eventValue(ctx, thread) })
        for _, signals in native.pairs(ctx.signals) do for _, signal in native.pairs(signals) do local state = signalStates[signal]; if state then for i = #state.waiters, 1, -1 do if state.waiters[i] == thread then table.remove(state.waiters, i) end end end end end
        if ctx.remoteInvocations then for _, callbacks in native.pairs(ctx.remoteInvocations) do for _, list in native.pairs(callbacks) do for i = #list, 1, -1 do if list[i] == thread then table.remove(list, i) end end end end end
        return hostTask.cancel(thread)
    end
    task.synchronize = function() emit(ctx, "task.synchronize", { note = "no parallel engine" }) end
    task.desynchronize = function() emit(ctx, "task.desynchronize", { note = "no parallel engine" }) end
    for name, fn in native.pairs(task) do nativeFunctionNames[fn] = name; nativeWrappers[fn] = true end
    return table.freeze(task)
end

local function safeRequire(ctx, value)
    if native.type(value) == "string" then
        if string.sub(value, 1, 6) == "@lune/" then emit(ctx, "security.blocked", { api = "require", value = value }); error("host modules are blocked", 2) end
        local module = ctx.modulePaths[value] or ctx.modulePaths[string.gsub(value, "^%./", "")]
        if not module then emit(ctx, "module.missing", { path = value }); error("module not found in explicit modules directory: " .. value, 2) end
        return requireModule(ctx, module)
    end
    if native.typeof(value) ~= "Instance" or not value:IsA("ModuleScript") then error("require expects a ModuleScript or preloaded module path", 2) end
    return requireModule(ctx, value)
end

local function getCallerFunction(level)
    local ok, fn = native.pcall(native.debug.info, level or 3, "f")
    if ok and native.type(fn) == "function" then return fn end
    return nil
end

local function knownFunctionEnv(fn)
    if native.type(fn) ~= "function" then return nil end
    local ok, env = native.pcall(native.getfenv, fn)
    if ok and native.type(env) == "table" and knownEnvs[env] then return env end
    return nil
end

local function functionInfo(fn)
    if native.type(fn) ~= "function" then return nil end
    local ok, source = native.pcall(native.debug.info, fn, "s")
    if ok then return source end
    return nil
end

local function debugInfo(value, options)
    if native.type(value) ~= "function" and native.type(value) ~= "number" then return nil end
    if native.type(value) == "number" then if value < 0 or value > 20000 then return nil end end
    if native.type(value) == "function" and (nativeWrappers[value] or auditWrappers[value] and activeContext and activeContext.options.antiTamper) then
        local result = {}; local function selected(keys) if native.type(options) ~= "string" then return true end; return string.find(options, "[" .. keys .. "]") ~= nil end
        if selected("sS") then result.source = "[C]"; result.short_src = "[C]"; result.what = "C"; result.linedefined = -1 end
        if selected("l") then result.currentline = -1 end
        if selected("n") then result.name = nativeFunctionNames[value] or "" end
        if selected("au") then result.nparams = 0; result.is_vararg = true end
        if selected("f") then result.func = value end
        return result
    end
    local source, line, name, nparams, vararg, fn
    local ok, a = native.pcall(native.debug.info, value, "s"); if ok then source = a end
    if not ok then return nil end
    ok, a = native.pcall(native.debug.info, value, "l"); if ok then line = a end
    ok, a = native.pcall(native.debug.info, value, "n"); if ok then name = a end
    local b; ok, a, b = native.pcall(native.debug.info, value, "a"); if ok then nparams = a; vararg = b end
    ok, a = native.pcall(native.debug.info, value, "f"); if ok then fn = a end
    local result = {}
    local function selected(keys) if native.type(options) ~= "string" then return true end; return string.find(options, "[" .. keys .. "]") ~= nil end
    local meta = activeContext and activeContext.functionMeta and activeContext.functionMeta[fn]
    if activeContext and activeContext.options.antiTamper then
        if meta and meta.script then source = labelInstance(meta.script)
        elseif native.type(source) == "string" then local inner = string.match(source, '^%[string "(.*)"%]$'); if inner then source = string.find(inner, "stdin", 1, true) and labelInstance(activeContext.script) or inner end end
    end
    if selected("sS") then result.source = source; result.short_src = source; result.linedefined = line; result.what = source == "[C]" and "C" or "Lua" end
    if selected("l") then result.currentline = line end
    if selected("n") then result.name = name end
    if selected("au") then result.nparams = nparams; result.is_vararg = vararg == true end
    if selected("f") then result.func = fn end
    return result
end

local function executorAPI(ctx, currentScript)
    local api = {}
    api.getgenv = function() return ctx.genv end
    api.getrenv = function() return ctx.renv end
    api.getreg = function() return ctx.registry end
    api.getinstances = function()
        local out, seen = {}, {}
        for _, inst in ipairs(ctx.instances) do if not seen[inst] then seen[inst] = true; table.insert(out, inst) end end
        for _, inst in ipairs(ctx.game:GetDescendants()) do if not seen[inst] then seen[inst] = true; table.insert(out, inst) end end
        return out
    end
    api.getnilinstances = function()
        local out = {}
        for _, inst in ipairs(api.getinstances()) do local ok, parent = native.pcall(function() return inst.Parent end); if ok and parent == nil and inst ~= ctx.game then table.insert(out, inst) end end
        return out
    end
    api.getgc = function(includeTables)
        emit(ctx, "introspection.getgc", { limited = true, includeTables = includeTables == true })
        local out, seen = {}, {}
        for _, fn in ipairs(ctx.functions) do if not seen[fn] then seen[fn] = true; table.insert(out, fn) end end
        for _, inst in ipairs(api.getinstances()) do if not seen[inst] then seen[inst] = true; table.insert(out, inst) end end
        for _, d in ipairs(ctx.drawings) do if not seen[d] then seen[d] = true; table.insert(out, d) end end
        for _, pair in native.pairs(ctx.signals) do for _, sig in native.pairs(pair) do
            if not seen[sig] then seen[sig] = true; table.insert(out, sig) end
            local state = signalStates[sig]; if state then for _, connection in ipairs(state.connections) do local cs = connectionStates[connection]; if cs and cs.fn and not seen[cs.fn] then seen[cs.fn] = true; table.insert(out, cs.fn) end end end
        end end
        for _, source in ipairs({ ctx.genv, ctx.shared }) do for _, value in native.pairs(source) do if native.type(value) == "function" or (includeTables and native.type(value) == "table") then if not seen[value] then seen[value] = true; table.insert(out, value) end end end end
        if includeTables then for _, value in ipairs({ ctx.genv, ctx.renv, ctx.registry, ctx.shared, ctx.cache, ctx.input }) do if not seen[value] then seen[value] = true; table.insert(out, value) end end end
        return out
    end
    api.filtergc = function(kind, options, returnOne)
        options = options or {}
        local candidates = api.getgc(kind == "table")
        local out = {}
        for _, value in ipairs(candidates) do
            if native.type(value) == kind or (kind == "function" and native.type(value) == "function") then
                local match = true
                if options.Keys and native.type(value) == "table" then for _, k in ipairs(options.Keys) do if value[k] == nil then match = false; break end end end
                if options.Values and native.type(value) == "table" then for _, v in ipairs(options.Values) do local found = false; for _, x in native.pairs(value) do if x == v then found = true; break end end; if not found then match = false; break end end end
                if options.KeyValuePairs and native.type(value) == "table" then for k, v in native.pairs(options.KeyValuePairs) do if value[k] ~= v then match = false; break end end end
                if options.Name and native.typeof(value) == "Instance" then if value.Name ~= options.Name then match = false end end
                if options.Constants or options.Upvalues then unsupported(ctx, "filtergc advanced options", "native GC/closure internals unavailable") end
                if options.Hash then local meta = ctx.functionMeta[value]; if not meta or sha256(meta.source) ~= options.Hash then match = false end end
                if options.Environment then local env = knownFunctionEnv(value); if env ~= options.Environment and not (options.Environment == ctx.genv and ctx.functionMeta[value]) then match = false end end
                if match then local exposed = exposeValue(ctx, value); if returnOne then return exposed end; table.insert(out, exposed) end
            end
        end
        return out
    end
    api.getscripts = function()
        local out = {}
        for _, inst in ipairs(ctx.game:GetDescendants()) do if inst:IsA("BaseScript") or inst:IsA("ModuleScript") then table.insert(out, inst) end end
        return out
    end
    api.getrunningscripts = function()
        local out = {}; for script in native.pairs(ctx.runningScripts) do table.insert(out, script) end; return out
    end
    api.getloadedmodules = function()
        local out = {}; for module in native.pairs(ctx.modules) do table.insert(out, module) end; return out
    end
    api.getmodules = function()
        local out = {}; for _, inst in ipairs(ctx.game:GetDescendants()) do if inst:IsA("ModuleScript") then table.insert(out, inst) end end; return out
    end
    api.getsenv = function(script)
        script = unwrapValue(script)
        local state = ctx.modules[script]
        if state and state.env then return state.env end
        if script == ctx.script then return ctx.rootEnv end
        return nil
    end
    api.getmenv = function(script) return api.getsenv(script) end
    api.gettenv = function(thread)
        if native.type(thread) ~= "thread" then thread = coroutine.running() end
        local script = thread and ctx.threadScripts[thread] or ctx.currentScript or currentScript
        return script and api.getsenv(script) or nil
    end
    api.getscriptclosure = function(script)
        if native.typeof(script) ~= "Instance" or not (script:IsA("ModuleScript") or script:IsA("BaseScript")) then error("getscriptclosure expects a script", 2) end
        if script == ctx.script and ctx.rootFunction then return ctx.rootFunction end
        local state = ctx.modules[script]
        if state and state.fn then return state.fn end
        if native.type(script.Source) ~= "string" then error("source unavailable", 2) end
        local fn, env = compileSource(ctx, script.Source, labelInstance(script), script)
        if script:IsA("ModuleScript") then ctx.modules[script] = { fn = fn, env = env, status = "compiled" } end
        return fn
    end
    api.getscriptbytecode = function(script)
        if native.typeof(script) ~= "Instance" or not (script:IsA("ModuleScript") or script:IsA("BaseScript")) then error("getscriptbytecode expects a script", 2) end
        if native.type(script.Source) ~= "string" then error("source unavailable", 2) end
        emit(ctx, "introspection.bytecode", { script = labelInstance(script), note = "compiled from local source; not Roblox bytecode" })
        return luau.compile(script.Source, { optimizationLevel = 1, debugLevel = 1 })
    end
    api.decompile = function(value)
        if native.type(value) == "function" then
            local meta = ctx.functionMeta[value]
            if meta then emit(ctx, "introspection.decompile", { kind = "function", source = meta.name, note = "whole known source chunk; not bytecode decompilation" }); return meta.source end
            return nil
        end
        if native.typeof(value) == "Instance" and (value:IsA("ModuleScript") or value:IsA("BaseScript")) then
            local ok, source = native.pcall(function() return value.Source end)
            if ok and native.type(source) == "string" then emit(ctx, "introspection.decompile", { kind = "script", script = labelInstance(value), note = "local source only" }); return source end
        end
        return nil
    end
    api.getscripthash = function(script)
        local source = api.decompile(script); return source and sha256(source) or nil
    end
    api.getfunctionhash = function(fn)
        local meta = native.type(fn) == "function" and ctx.functionMeta[fn]
        return meta and sha256(meta.source) or nil
    end
    api.dumpstring = function(fn)
        local meta = native.type(fn) == "function" and ctx.functionMeta[fn]
        if not meta then return nil end
        emit(ctx, "introspection.dumpstring", { source = meta.name, note = "compiled known source chunk; not native closure bytecode" })
        return luau.compile(meta.source, { optimizationLevel = 1, debugLevel = 1 })
    end
    api.getcallingscript = function() return currentScript or ctx.script end
    api.getscriptfromthread = function(thread)
        if native.type(thread) ~= "thread" then thread = coroutine.running() end
        return ctx.threadScripts and ctx.threadScripts[thread] or (thread == coroutine.running() and ctx.currentScript) or nil
    end
    api.getscriptcaller = api.getcallingscript
    api.getscriptfunction = api.getscriptclosure
    api.getscriptsthatrun = api.getrunningscripts
    api.getregistry = api.getreg
    api.getinfo = function(value, options)
        auditBudget(ctx, "getinfo"); auditProbe(ctx, "getinfo"); emit(ctx, "global.call", { name = "getinfo", args = { native.type(value) == "number" and value or native.type(value), options } })
        if native.type(value) == "string" then options = value; value = nil end
        if value == nil then value = 1 end
        if native.type(value) == "number" then value += 3 end
        return debugInfo(value, options)
    end
    api.getcallbackvalue = function(instance, key)
        if native.typeof(instance) ~= "Instance" then return nil end
        local callbacks = ctx.callbacks and ctx.callbacks[instance]
        if native.type(callbacks) == "function" and key == "OnInvoke" then return callbacks end
        if native.type(callbacks) == "table" and callbacks[key] then return callbacks[key] end
        local ok, value = nativeProperty(instance, key); return ok and native.type(value) == "function" and value or nil
    end
    api.getcbvalue = api.getcallbackvalue
    api.getsignalarguments = function(signal)
        local state = signalStates[signal]; if not state or not state.lastArgs then return nil end
        return table.unpack(state.lastArgs, 1, state.lastArgs.n)
    end
    api.getthreadidentity = function() local identity = ctx.identity or ctx.profile.identity or (ctx.options.antiTamper and 7 or 2); emit(ctx, "introspection.identity", { simulated = true, identity = identity }); return identity end
    api.setthreadidentity = function(identity) if native.type(identity) ~= "number" or identity < 0 or identity > 8 or identity % 1 ~= 0 then error("setthreadidentity expects an integer from 0 to 8", 2) end; ctx.identity = identity; emit(ctx, "introspection.identity", { simulated = true, identity = identity, changed = true, engine = false }); return identity end
    api.identifyexecutor = function() return ctx.profile.executorName or (ctx.options.antiTamper and "Executor" or "Lune Roblox Lab"), ctx.profile.executorVersion or (ctx.options.antiTamper and "1.0" or VERSION) end
    api.getexecutorname = function() return ctx.profile.executorName or (ctx.options.antiTamper and "Executor" or "Lune Roblox Lab") end
    api.getexecutorversion = function() return ctx.profile.executorVersion or (ctx.options.antiTamper and "1.0" or VERSION) end
    api.getplatform = function() return ctx.profile.platform or (ctx.options.antiTamper and "Windows" or "offline") end
    api.getrobloxversion = function() return ctx.profile.robloxVersion or (ctx.options.antiTamper and "version-0000000000000000" or nil) end
    api.is_android = function() return string.lower(api.getplatform()) == "android" end; api.is_ios = function() return string.lower(api.getplatform()) == "ios" end; api.is_mac = function() return string.lower(api.getplatform()) == "mac" or string.lower(api.getplatform()) == "macos" end; api.is_vng = function() return string.lower(api.getplatform()) == "vng" end
    api.iscclosure = function(fn) return native.type(fn) == "function" and (functionInfo(fn) == "[C]" or nativeWrappers[fn] == true or (ctx.options.antiTamper == true and auditWrappers[fn] == true)) end
    api.islclosure = function(fn) return native.type(fn) == "function" and not api.iscclosure(fn) end
    api.isexecutorclosure = function(fn) return ctx.executorFunctions[fn] == true end
    api.checkcaller = function() emit(ctx, "introspection.checkcaller", { simulated = true }); return true end
    api.clonefunction = function(fn)
        if native.type(fn) ~= "function" then error("clonefunction expects a function", 2) end
        emit(ctx, "introspection.clonefunction", { note = "transparent wrapper, not a VM clone" })
        local wrapper = function(...) return fn(...) end; if ctx.executorFunctions[fn] then ctx.executorFunctions[wrapper] = true end; if nativeWrappers[fn] then nativeWrappers[wrapper] = true end; return wrapper
    end
    api.cloneref = function(instance) if native.typeof(instance) ~= "Instance" then error("cloneref expects an Instance", 2) end; emit(ctx, "introspection.cloneref", { note = "identity only" }); return instance end
    api.compareinstances = function(a, b) return a == b end
    api.getrawmetatable = function(value)
        if proxyInstances[value] and ctx.options.antiTamper then
            local mt = { __metatable = "The metatable is locked", __index = function(_, key) return value[key] end, __newindex = function(_, key, item) value[key] = item end, __tostring = function() return safeString(value) end, __eq = function(a, b) return native.rawequal(unwrapValue(a), unwrapValue(b)) end, __namecall = function(_, ...) local method = ctx.namecallMethod; if not method then return nil end; return value[method](value, ...) end }
            for _, fn in native.pairs(mt) do if native.type(fn) == "function" then nativeWrappers[fn] = true end end
            return table.freeze(mt)
        end
        if native.type(value) ~= "table" then return nil end
        local mt = native.getmetatable(value)
        if native.type(mt) == "table" then return mt end
        return nil
    end
    api.setrawmetatable = function(value, mt)
        if native.type(value) ~= "table" or native.type(mt) ~= "table" then error("setrawmetatable supports writable tables only", 2) end
        if table.isfrozen(value) then error("table is readonly", 2) end
        native.setmetatable(value, mt); return value
    end
    api.isreadonly = function(value) return native.type(value) == "table" and table.isfrozen(value) end
    api.setreadonly = function(value, readonly)
        if native.type(value) ~= "table" then return false end
        if readonly then table.freeze(value); return true end
        if table.isfrozen(value) then emit(ctx, "security.blocked", { api = "setreadonly", reason = "Luau cannot unfreeze tables" }); return false end
        return true
    end
    api.make_writeable = function(value) return api.setreadonly(value, false) end
    api.make_readonly = function(value) return api.setreadonly(value, true) end
    api.getconnections = function(signal)
        local state = signalStates[signal]
        if not state then return {} end
        local out = {}; for _, c in ipairs(state.connections) do table.insert(out, c) end; return out
    end
    api.disableconnection = function(connection)
        local state = connectionStates[connection]; if not state then return false end; state.enabled = false; emit(ctx, "signal.connection", { enabled = false }); return true
    end
    api.enableconnection = function(connection)
        local state = connectionStates[connection]; if not state then return false end; state.enabled = true; emit(ctx, "signal.connection", { enabled = true }); return true
    end
    api.isconnectionenabled = function(connection)
        local state = connectionStates[connection]; return state ~= nil and state.connected and state.enabled
    end
    api.firesignal = function(signal, ...)
        if not signalStates[signal] then unsupported(ctx, "firesignal", "only emulated signals are available") end
        fireSignal(signal, ...)
    end
    api.fireclickdetector = function(detector)
        if native.typeof(detector) ~= "Instance" or not detector:IsA("ClickDetector") then error("fireclickdetector expects ClickDetector", 2) end
        fireSignal(signalFor(detector, "MouseClick"), ctx.player)
    end
    api.fireproximityprompt = function(prompt)
        if native.typeof(prompt) ~= "Instance" or not prompt:IsA("ProximityPrompt") then error("fireproximityprompt expects ProximityPrompt", 2) end
        fireSignal(signalFor(prompt, "Triggered"), ctx.player)
    end
    api.firetouchinterest = function(part, other, toggle)
        if native.typeof(part) ~= "Instance" or not part:IsA("BasePart") or native.typeof(other) ~= "Instance" or not other:IsA("BasePart") then error("firetouchinterest expects two BaseParts", 2) end
        local on = toggle == 1 or toggle == true
        ctx.touches[part] = ctx.touches[part] or {}; ctx.touches[other] = ctx.touches[other] or {}
        if on then ctx.touches[part][other] = true; ctx.touches[other][part] = true else ctx.touches[part][other] = nil; ctx.touches[other][part] = nil end
        emit(ctx, "touch.simulated", { part = labelInstance(part), other = labelInstance(other), touching = on })
        fireSignal(signalFor(part, on and "Touched" or "TouchEnded"), other); fireSignal(signalFor(other, on and "Touched" or "TouchEnded"), part)
    end
    api.gethiddenproperty = function(instance, key)
        if native.typeof(instance) ~= "Instance" then error("gethiddenproperty expects an Instance", 2) end
        local getter = propertyImplementation(instance, key, false); if getter then return getter(instance) end
        local ok, value = nativeProperty(instance, key); if not ok then error(value, 2) end; return value
    end
    api.sethiddenproperty = function(instance, key, value)
        if native.typeof(instance) ~= "Instance" then error("sethiddenproperty expects an Instance", 2) end
        local setter = propertyImplementation(instance, key, true); local ok, err
        if setter then ok, err = native.pcall(setter, instance, value) else ok, err = native.pcall(function() instance[key] = value end) end
        if not ok then error(err, 2) end
        propertyChanged(instance, key)
    end
    api.isscriptable = function(instance, key)
        if native.typeof(instance) ~= "Instance" then return false end
        local ok = nativeProperty(instance, key); if ok then return true end; return propertyImplementation(instance, key, false) ~= nil
    end
    api.setscriptable = function() unsupported(ctx, "setscriptable", "native reflection is not mutable") end
    api.gethui = function() return ctx.hui end
    api.gethiddenui = api.gethui
    api.protectgui = function(gui)
        if native.typeof(gui) ~= "Instance" then error("protectgui expects an Instance", 2) end
        gui.Parent = ctx.hui; emit(ctx, "ui.protectgui", { instance = labelInstance(gui), protected = false, note = "local hidden folder only; not engine protection" }); return gui
    end
    api.getcustomasset = function(path)
        path = virtualPath(path); if not ctx.vfs.exists(path) then error("virtual asset not found", 2) end
        return "rbxasset://lab/" .. path
    end
    api.writecustomasset = function(path, data) ctx.vfs.write(path, data); return api.getcustomasset(path) end
    api.setclipboard = function(text) ctx.clipboard = safeString(text); emit(ctx, "clipboard.set", { value = ctx.clipboard, bytes = #ctx.clipboard, host = false }) end
    api.getclipboard = function() return ctx.clipboard end
    api.queue_on_teleport = function(source)
        if native.type(source) ~= "string" then error("queue_on_teleport expects source", 2) end
        if ctx.options.maxSource and ctx.options.maxSource > 0 and #source > ctx.options.maxSource then emit(ctx, "security.limit", { kind = "queued-source", max = ctx.options.maxSource }); error("queued source too large", 2) end
        table.insert(ctx.teleportQueue, source); emit(ctx, "teleport.queued", { bytes = #source, sha256 = sha256(source), source = sourceInfo(source, ctx.options.captureSource), executed = false }); return true
    end
    api.clear_teleport_queue = function() table.clear(ctx.teleportQueue); emit(ctx, "teleport.cleared", {}) end
    api.isrbxactive = function() return ctx.profile.active == true or ctx.options.antiTamper == true end
    api.isgameactive = function() return ctx.profile.active == true or ctx.options.antiTamper == true end
    api.iswindowactive = function() return ctx.profile.active == true or ctx.options.antiTamper == true end
    api.is_parallel = function() return false end
    api.isparallel = api.is_parallel
    api.isvalidlevel = function(level) return native.type(level) == "number" and level >= 0 and level <= 9 end
    api.validlevel = api.isvalidlevel
    api.setfpscap = function(n) if native.type(n) ~= "number" or n < 1 or n > 1000 then error("invalid FPS cap", 2) end; ctx.fps = n; emit(ctx, "fps.cap", { value = n, simulated = true }) end
    api.getfpscap = function() return ctx.fps end
    api.getrenderproperty = function(object, key) local state = drawingStates[object]; if not state then error("not a Drawing", 2) end; return state.values[key] end
    api.setrenderproperty = function(object, key, value) local state = drawingStates[object]; if not state then error("not a Drawing", 2) end; state.values[key] = value end
    api.cleardrawcache = function() for _, object in ipairs(ctx.drawings) do if drawingStates[object] then drawingStates[object].removed = true end end; table.clear(ctx.drawings) end
    api.getobjects = function(asset)
        if native.type(asset) == "string" and string.sub(asset, 1, 15) == "rbxasset://lab/" then
            local path = virtualPath(string.sub(asset, 16)); local data = ctx.vfs.read(path)
            local objects = roblox.deserializeModel(data)
            for _, object in ipairs(objects) do trackInstance(ctx, object); for _, child in ipairs(object:GetDescendants()) do trackInstance(ctx, child) end end
            emit(ctx, "assets.getobjects", { path = path, count = #objects, network = false }); return objects
        end
        unsupported(ctx, "getobjects", "only rbxasset://lab/<virtual model> is supported; no asset network")
    end
    api.saveinstance = function() unsupported(ctx, "saveinstance", "host export is not exposed; use a local place file separately") end
    api.gethwid = function() local value = ctx.profile.hwid or sha256((ctx.options.antiTamper and "executor-device:" or "offline-identity:") .. tostring(ctx.profile.userId or 1)); emit(ctx, "introspection.hwid", { simulated = true, profile = ctx.profile.hwid ~= nil }); return value end
    api.get_hwid = api.gethwid
    api.getactors = function()
        local out = {}; for _, inst in ipairs(api.getinstances()) do if inst:IsA("Actor") then table.insert(out, inst) end end; return out
    end
    api.getdeletedactors = function()
        local out = {}; for _, inst in ipairs(api.getactors()) do if inst.Parent == nil then table.insert(out, inst) end end; return out
    end
    api.getcurrentactor = function() local script = ctx.currentScript or currentScript; return script and script:FindFirstAncestorOfClass("Actor") or nil end
    api.getactorfromthread = function(thread) local script = api.getscriptfromthread(thread); return script and script:FindFirstAncestorOfClass("Actor") or nil end
    api.getthreadactor = api.getactorfromthread
    api.cache = table.freeze({
        iscached = function(value) value = unwrapValue(value); return ctx.cache[value] ~= nil end,
        invalidate = function(value) value = unwrapValue(value); ctx.cache[value] = nil; emit(ctx, "cache.invalidate", { ["local"] = true }) end,
        replace = function() unsupported(ctx, "cache.replace", "native instance cache replacement is unavailable") end,
    })
    api.getnamecallmethod = function() local thread = coroutine.running() or ctx; local value = ctx.namecallContexts[thread]; if value ~= nil then return value end; return ctx.namecallMethod end
    api.setnamecallmethod = function(name) if native.type(name) ~= "string" then error("setnamecallmethod expects a string", 2) end; ctx.namecallMethod = name; emit(ctx, "introspection.namecall", { name = name, limited = true }); return name end
    api.gethiddenpropertylist = function(instance)
        instance = unwrapValue(instance); if native.typeof(instance) ~= "Instance" then return {} end
        local out, seen = {}, {}; local db = roblox.getReflectionDatabase(); local current = instance.ClassName
        while current and not seen[current] do seen[current] = true; local ok, class = native.pcall(function() return db:GetClass(current) end); if not ok or not class then break end; for name in native.pairs(class.Properties or {}) do if not table.find(out, name) then table.insert(out, name) end end; current = class.Superclass end
        table.sort(out); return out
    end
    api.getscriptthread = function(script) script = unwrapValue(script); return ctx.scriptThreads and ctx.scriptThreads[script] or nil end
    api.getfflag = function(name) return ctx.fflags[name] end
    api.setfflag = function(name, value) ctx.fflags[name] = value; emit(ctx, "settings.fflag", { name = name, value = value, offline = true }); return value end
    api.isnetworkowner = function(part) part = unwrapValue(part); return native.typeof(part) == "Instance" and part:IsA("BasePart") and ctx.options.server == true end
    api.newcclosure = function(fn) if native.type(fn) ~= "function" then error("newcclosure expects a function", 2) end; local wrapper = function(...) return fn(...) end; auditWrappers[wrapper] = true; nativeWrappers[wrapper] = true; ctx.executorFunctions[wrapper] = true; emit(ctx, "introspection.newcclosure", { simulated = true }); return wrapper end
    api.newlclosure = function(fn) if native.type(fn) ~= "function" then error("newlclosure expects a function", 2) end; local wrapper = function(...) return fn(...) end; ctx.executorFunctions[wrapper] = true; emit(ctx, "introspection.newlclosure", { simulated = true }); return wrapper end
    api.hookfunction = function(old, replacement)
        if native.type(old) ~= "function" or native.type(replacement) ~= "function" then error("hookfunction expects two functions", 2) end
        local names = {}; for name, value in native.pairs(ctx.genv) do if value == old then table.insert(names, name) end end
        if #names == 0 and auditWrappers[old] then
            for owner, value in native.pairs(ctx.genv) do if native.type(value) == "table" and value ~= ctx.genv then for key, item in native.pairs(value) do if item == old and native.type(key) == "string" then table.insert(names, owner .. "." .. key) end end end end
            if #names == 0 then table.insert(names, "<audited closure>") end
        end
        if #names == 0 then unsupported(ctx, "hookfunction", "local closure references cannot be replaced by Lune; only exposed audited globals or tables can be hooked") end
        ctx.hooks = ctx.hooks or {}; ctx.hooks[old] = { replacement = replacement, names = names, wrapped = auditWrappers[old] == true }; if not auditWrappers[old] then for _, name in ipairs(names) do ctx.genv[name] = replacement end end
        emit(ctx, "introspection.hook", { names = names, limited = not auditWrappers[old] }); return old
    end
    api.restorefunction = function(old) local state = ctx.hooks and ctx.hooks[old]; if not state then return false end; if not state.wrapped then for _, name in ipairs(state.names) do ctx.genv[name] = old end end; ctx.hooks[old] = nil; emit(ctx, "introspection.restore", { names = state.names }); return true end
    api.hookmetamethod = function(value, key, replacement)
        if native.type(value) ~= "table" or native.type(key) ~= "string" or native.type(replacement) ~= "function" then error("hookmetamethod supports writable table metatables only", 2) end
        local mt = native.getmetatable(value); if native.type(mt) ~= "table" or table.isfrozen(mt) then unsupported(ctx, "hookmetamethod", "locked/native metatables cannot be changed") end
        local old = mt[key]; mt[key] = replacement; emit(ctx, "introspection.hookmetamethod", { key = key, limited = true }); return old
    end
    for _, name in ipairs({ "replicatesignal", "messagebox", "messageboxasync", "run_on_actor" }) do
        api[name] = function() unsupported(ctx, name) end
    end
    for _, name in ipairs({ "getconstant", "getconstants", "setconstant", "getupvalue", "setupvalue", "getupvalues", "getproto", "getprotos", "getstack", "setstack" }) do
        api[name] = function() unsupported(ctx, name, "native debug/closure internals are unavailable") end
    end
    api.get_instances = api.getinstances; api.get_nil_instances = api.getnilinstances; api.get_scripts = api.getscripts; api.get_modules = api.getmodules; api.get_loaded_modules = api.getloadedmodules
    api.get_thread_identity = api.getthreadidentity; api.get_thread_context = api.getthreadidentity; api.getthreadcontext = api.getthreadidentity; api.getidentity = api.getthreadidentity; api.getcontext = api.getthreadidentity
    api.set_thread_identity = api.setthreadidentity; api.set_thread_context = api.setthreadidentity; api.setthreadcontext = api.setthreadidentity; api.setidentity = api.setthreadidentity; api.setcontext = api.setthreadidentity
    api.get_calling_script = api.getcallingscript; api.get_script_function = api.getscriptfunction; api.get_thread_actor = api.getthreadactor; api.get_actor_from_thread = api.getactorfromthread; api.get_current_actor = api.getcurrentactor; api.get_actors = api.getactors; api.get_deleted_actors = api.getdeletedactors
    api.is_executor_closure = api.isexecutorclosure; api.isourclosure = api.isexecutorclosure; api.is_our_closure = api.isexecutorclosure
    api.is_c_closure = api.iscclosure; api.is_l_closure = api.islclosure
    api.isdeltafunction = function() return false end; api.is_delta_closure = api.isdeltafunction
    api.isfluxusclosure = function() return false end; api.isfluxusfunction = api.isfluxusclosure; api.is_fluxus_closure = api.isfluxusclosure; api.is_fluxus_function = api.isfluxusclosure
    api.issynapsefunction = function() return false end; api.is_synapse_function = api.issynapsefunction; api.is_krnl_closure = function() return false end; api.is_protosmasher_closure = function() return false end
    api.get_fps_cap = api.getfpscap; api.set_fps_cap = api.setfpscap; api.get_roblox_version = api.getrobloxversion
    api.queueonteleport = api.queue_on_teleport; api.clearteleportqueue = api.clear_teleport_queue
    api.toclipboard = api.setclipboard; api.setrbxclipboard = api.setclipboard; api.fromclipboard = api.getclipboard
    api.getsynasset = api.getcustomasset; api.deletefile = ctx.vfs.delete; api.deletefolder = ctx.vfs.deleteDir
    api.make_readonly = api.make_readonly; api.makereadonly = api.make_readonly; api.make_writable = api.make_writeable; api.makewritable = api.make_writeable; api.makewriteable = api.make_writeable
    api.iswritable = function(value) return native.type(value) == "table" and not table.isfrozen(value) end; api.iswriteable = api.iswritable
    api.isrenderobj = function(value) return drawingStates[value] ~= nil end; api.isrenderproperty = function(object, key) local state = drawingStates[object]; return state ~= nil and state.values[key] ~= nil end
    api.get_render_property = api.getrenderproperty; api.set_render_property = api.setrenderproperty; api.is_render_property = api.isrenderproperty
    api.isfunctionhooked = function(fn) return ctx.hooks ~= nil and ctx.hooks[fn] ~= nil end; api.ishooked = api.isfunctionhooked; api.is_function_hooked = api.isfunctionhooked
    api.clonefunc = api.clonefunction; api.get_gc_objects = api.getgc; api.filter_gc = api.filtergc
    return api
end

local function inputKey(value)
    value = unwrapValue(value)
    if native.typeof(value) == "EnumItem" then return value end
    if native.type(value) == "number" then
        if value >= 65 and value <= 90 then value = string.char(value) elseif value >= 48 and value <= 57 then value = string.char(value) elseif value == 32 then value = "Space" elseif value == 13 then value = "Return" elseif value == 27 then value = "Escape" elseif value == 16 then value = "LeftShift" elseif value == 17 then value = "LeftControl" elseif value == 18 then value = "LeftAlt" end
        if native.type(value) == "number" then for _, item in ipairs(roblox.Enum.KeyCode:GetEnumItems()) do if item.Value == value then return item end end end
    end
    if native.type(value) == "string" then
        local ok, item = native.pcall(function() return roblox.Enum.KeyCode[value] end); if ok and item then return item end
        local upper = string.upper(value); ok, item = native.pcall(function() return roblox.Enum.KeyCode[upper] end); if ok and item then return item end
        for _, candidate in ipairs(roblox.Enum.KeyCode:GetEnumItems()) do if string.lower(candidate.Name) == string.lower(value) then return candidate end end
    end
    return nil
end

local function updateMouse(ctx)
    local mouse = ctx.mouse
    if not mouse then return end
    local camera = ctx.workspace.CurrentCamera
    local position = ctx.input.mouseLocation or roblox.Vector2.zero
    local viewport = ctx.input.viewport or roblox.Vector2.new(1920, 1080)
    if camera then local ok, size = nativeProperty(camera, "ViewportSize"); if ok and size then viewport = size end end
    mouse.X = position.X; mouse.Y = position.Y; mouse.ViewSizeX = viewport.X; mouse.ViewSizeY = viewport.Y
    if camera then
        local ray = camera:ScreenPointToRay(position.X, position.Y, 1)
        mouse.UnitRay = ray; mouse.Origin = camera.CFrame
        local hit = ctx.workspace:Raycast(ray.Origin, ray.Direction * 1000)
        mouse.Target = hit and hit.Instance or nil
        mouse.Hit = hit and roblox.CFrame.new(hit.Position) or roblox.CFrame.new(ray.Origin + ray.Direction * 1000)
    end
end

local function simulateInput(ctx, kind, value, x, y)
    local service = ctx.game:GetService("UserInputService")
    local input = { KeyCode = nil, UserInputType = roblox.Enum.UserInputType.None, UserInputState = roblox.Enum.UserInputState.None, Position = ctx.input.mouseLocation, Delta = roblox.Vector2.zero }
    if kind == "key" then
        input.KeyCode = inputKey(value); input.UserInputType = roblox.Enum.UserInputType.Keyboard
        input.UserInputState = x and roblox.Enum.UserInputState.Begin or roblox.Enum.UserInputState.End
        fireSignal(signalFor(service, x and "InputBegan" or "InputEnded"), input, false)
        if ctx.mouse then fireSignal(signalFor(ctx.mouse, x and "KeyDown" or "KeyUp"), input.KeyCode.Name) end
    elseif kind == "mouse" then
        input.UserInputType = value; input.UserInputState = x and roblox.Enum.UserInputState.Begin or roblox.Enum.UserInputState.End
        fireSignal(signalFor(service, x and "InputBegan" or "InputEnded"), input, false)
        if ctx.mouse then
            local name = value == roblox.Enum.UserInputType.MouseButton1 and (x and "Button1Down" or "Button1Up") or (x and "Button2Down" or "Button2Up")
            fireSignal(signalFor(ctx.mouse, name))
        end
    elseif kind == "move" then
        local position = roblox.Vector2.new(x, y); input.UserInputType = roblox.Enum.UserInputType.MouseMovement; input.UserInputState = roblox.Enum.UserInputState.Change
        input.Position = position; input.Delta = position - ctx.input.mouseLocation
        ctx.input.mouseLocation = position; ctx.input.mouseDelta = input.Delta; updateMouse(ctx)
        fireSignal(signalFor(service, "InputChanged"), input, false)
        if ctx.mouse then fireSignal(signalFor(ctx.mouse, "Move")) end
    elseif kind == "wheel" then
        input.UserInputType = roblox.Enum.UserInputType.MouseWheel; input.UserInputState = roblox.Enum.UserInputState.Change; input.Position = roblox.Vector3.new(0, value, 0); input.Delta = roblox.Vector3.new(0, value, 0)
        fireSignal(signalFor(service, "InputChanged"), input, false)
        if ctx.mouse then fireSignal(signalFor(ctx.mouse, value > 0 and "WheelForward" or "WheelBackward")) end
    end
    emit(ctx, "input.simulated", { kind = kind, key = input.KeyCode and input.KeyCode.Name or nil, x = x, y = y, value = native.type(value) == "number" and value or nil })
end

local function consoleAPI(ctx)
    local out = {}
    local function append(level, ...)
        local args = table.pack(...); local parts = {}; for i = 1, args.n do table.insert(parts, safeString(args[i])) end
        local message = cleanTerminal(table.concat(parts, "\t"))
        table.insert(ctx.console.lines, { level = level, message = message }); emit(ctx, "console", { level = level, message = message, args = packedValues(args), argsCount = args.n })
    end
    out.create = function() ctx.console.enabled = true; emit(ctx, "console.create", { headless = true }) end
    out.destroy = function() ctx.console.enabled = false; table.clear(ctx.console.lines); emit(ctx, "console.destroy", {}) end
    out.clear = function() table.clear(ctx.console.lines); emit(ctx, "console.clear", {}) end
    out.title = function(title) ctx.console.title = safeString(title); emit(ctx, "console.title", { title = ctx.console.title }) end
    out.print = function(...) append("print", ...) end; out.warn = function(...) append("warn", ...) end; out.info = function(...) append("info", ...) end; out.error = function(...) append("error", ...) end; out.debug = function(...) append("debug", ...) end
    out.input = function() emit(ctx, "console.input", { headless = true }); return nil end
    out.show = function() ctx.console.enabled = true end
    return out
end

local function baseGlobals(ctx, script)
    local env = {}
    for _, name in ipairs({ "assert", "error", "pcall", "xpcall", "select", "type", "tostring", "tonumber", "pairs", "ipairs", "next", "rawget", "rawset", "rawequal", "getmetatable", "setmetatable", "unpack", "newproxy", "gcinfo" }) do env[name] = native[name] end
    env.newproxy = function(flag)
        local value = native.newproxy(flag); if native.type(value) == "userdata" then ctx.namecallProxies[value] = true end; return value
    end
    nativeWrappers[env.newproxy] = true; nativeFunctionNames[env.newproxy] = "newproxy"
    env._VERSION = "Luau"
    env.version = function() return ctx.profile.robloxVersion or "Lune Roblox Lab " .. VERSION .. " (offline)" end
    env._G = ctx.shared
    env.shared = ctx.shared
    env.game = exposeValue(ctx, ctx.game); env.workspace = exposeValue(ctx, ctx.workspace); env.script = exposeValue(ctx, script)
    env.Enum = ctx.audit and (ctx.options.antiTamper and labEnum.proxy(roblox.Enum) or labEnum.compatibilityEnums()) or roblox.Enum
    env.settings = function() return exposeValue(ctx, ctx.settings) end
    env.UserSettings = function() return exposeValue(ctx, ctx.userSettings) end
    env.Instance = table.freeze({
        new = function(class, parent)
            if native.type(class) ~= "string" then error("Instance.new expects a class name", 2) end
            local ok, instance = native.pcall(roblox.Instance.new, class)
            if not ok then emit(ctx, "instance.error", { class = class, error = clip(instance, 512) }); error(instance, 2) end
            defaults(instance); trackInstance(ctx, instance)
            if parent ~= nil then setInstanceParent(ctx, instance, unwrapValue(parent)) end
            emit(ctx, "instance.new", { class = class, parent = parent and labelInstance(parent) or nil, instance = eventValue(ctx, instance) })
            return exposeValue(ctx, instance)
        end,
        fromExisting = function(instance)
            instance = unwrapValue(instance)
            if native.typeof(instance) ~= "Instance" then error("Instance.fromExisting expects an Instance", 2) end
            local clone = instance:Clone()
            if not clone then error("Instance.fromExisting could not clone source", 2) end
            clone:ClearAllChildren(); trackInstance(ctx, clone); emit(ctx, "instance.fromExisting", { class = instance.ClassName, source = eventValue(ctx, instance), instance = eventValue(ctx, clone), note = "clone shim; descendants removed" }); return exposeValue(ctx, clone)
        end,
    })
    nativeWrappers[env.Instance.new] = true; nativeFunctionNames[env.Instance.new] = "new"
    nativeWrappers[env.Instance.fromExisting] = true; nativeFunctionNames[env.Instance.fromExisting] = "fromExisting"
    for _, name in ipairs({ "Vector2", "Vector3", "Vector2int16", "Vector3int16", "CFrame", "Color3", "UDim", "UDim2", "Rect", "NumberRange", "NumberSequence", "NumberSequenceKeypoint", "ColorSequence", "ColorSequenceKeypoint", "BrickColor", "Ray", "Region3", "Region3int16", "Axes", "Faces", "PhysicalProperties", "Font", "Content", "UniqueId" }) do
        if roblox[name] then env[name] = roblox[name] end
    end
    env.TweenInfo = TweenInfo; env.RaycastParams = RaycastParams; env.OverlapParams = OverlapParams; env.Random = Random; env.Path2DControlPoint = labPath2D.ControlPoint
    local dateAPI = copyTable(DateTime); dateAPI.now = auditFunction(ctx, "DateTime.now", DateTime.now, false); env.DateTime = table.freeze(dateAPI)
    env.typeof = function(value) auditBudget(ctx, "typeof"); if proxyInstances[value] then auditProbe(ctx, "typeof.Instance") end; emit(ctx, "global.call", { name = "typeof", args = { value } }); local result = typeOf(value); if ctx.options.antiTamper and native.typeof(value) == "vector" then result = "Vector3" end; emit(ctx, "global.return", { name = "typeof", values = { result }, returnCount = 1 }); return result end
    env.rawequal = function(a, b) auditBudget(ctx, "rawequal"); if proxyInstances[a] or proxyInstances[b] then auditProbe(ctx, "rawequal") end; emit(ctx, "global.call", { name = "rawequal", args = { a, b } }); a, b = unwrapValue(a), unwrapValue(b); local result = native.rawequal(v8.auditIdentities[a] or a, v8.auditIdentities[b] or b); emit(ctx, "global.return", { name = "rawequal", values = { result }, returnCount = 1 }); return result end
    env.getmetatable = function(value) auditBudget(ctx, "getmetatable"); if proxyInstances[value] then auditProbe(ctx, "getmetatable") end; emit(ctx, "global.call", { name = "getmetatable", args = { value } }); if proxyInstances[value] then local result = ctx.options.antiTamper and "The metatable is locked" or false; emit(ctx, "global.return", { name = "getmetatable", values = { result }, returnCount = 1 }); return result end; local result = native.getmetatable(value); emit(ctx, "global.return", { name = "getmetatable", values = { result }, returnCount = 1 }); return result end
    env.setmetatable = function(value, mt) auditBudget(ctx, "setmetatable"); if proxyInstances[value] then auditProbe(ctx, "setmetatable"); emit(ctx, "global.error", { name = "setmetatable", error = "The metatable is locked" }); error("The metatable is locked", 2) end; emit(ctx, "global.call", { name = "setmetatable", args = { value, mt } }); return native.setmetatable(value, mt) end
    env.error = function(message, level)
        emit(ctx, "global.call", { name = "error", args = { message, level } })
        v10.traceTargetError(ctx, "error", message, "explicit target error")
        if antiMessage(message) then
            emit(ctx, "anti_tamper.message", { message = message, compatibility = ctx.options.antiTamper == true })
            if ctx.options.antiTamper then emit(ctx, "anti_tamper.suppressed", { message = message }); return nil end
        end
        if level == 0 then native.error(message, 0) end
        native.error(message, (native.type(level) == "number" and level or 1) + 1)
    end
    env.string = freezeCopy(string); env.math = freezeCopy(math); env.table = freezeCopy(table); env.bit32 = freezeCopy(bit32); env.utf8 = copyTable(utf8); env.utf8.nfcnormalize = function(text) return labUnicode.normalize(text, "nfc") end; env.utf8.nfdnormalize = function(text) return labUnicode.normalize(text, "nfd") end; env.utf8.graphemes = labUnicode.graphemes; env.utf8 = table.freeze(env.utf8); env.buffer = freezeCopy(buffer); env.vector = freezeCopy(vector); env.coroutine = freezeCopy(coroutine)
    env.os = table.freeze({ clock = auditFunction(ctx, "os.clock", native.clock, false), date = native.date, time = auditFunction(ctx, "os.time", native.time, false), difftime = os.difftime })
    env.debug = table.freeze({ info = native.debug.info, traceback = native.debug.traceback })
    env.collectgarbage = function(mode)
        if mode ~= nil and mode ~= "count" then emit(ctx, "security.blocked", { api = "collectgarbage", mode = mode }); error("collectgarbage only supports count", 2) end
        return native.gcinfo()
    end
    env.task = targetTask(ctx, script)
    env.wait = env.task.wait; env.spawn = env.task.spawn; env.delay = env.task.delay
    env.tick = auditFunction(ctx, "tick", function() return datetime.now().unixTimestamp end, false)
    env.time = auditFunction(ctx, "time", function() return now() - ctx.started end, false)
    env.elapsedTime = auditFunction(ctx, "elapsedTime", function() return now() - ctx.started end, false)
    local function logOutput(level, message)
        table.insert(ctx.logs, { message = message, messageType = level == "warn" and enumValue("MessageType", "MessageWarning") or enumValue("MessageType", "MessageOutput"), timestamp = native.time() })
        local service = ctx.game:GetService("LogService"); local sig = ctx.signals[service] and ctx.signals[service].MessageOut
        if ctx.options.followOutput and native.type(message) == "string" and #message >= 32 and #message <= 4 * 1024 * 1024 then
            ctx.outputQueue = ctx.outputQueue or {}; if #ctx.outputQueue < 16 then table.insert(ctx.outputQueue, { event = ctx.totalEvents, message = message }) end
        end
        if sig then fireSignal(sig, message, level == "warn" and enumValue("MessageType", "MessageWarning") or enumValue("MessageType", "MessageOutput")) end
    end
    env.print = function(...)
        local args = table.pack(...); local parts = {}
        for i = 1, args.n do table.insert(parts, safeString(args[i])) end
        local message = cleanTerminal(table.concat(parts, "\t"))
        emit(ctx, "output", { level = "print", message = message, args = packedValues(args), argsCount = args.n }); logOutput("print", message)
        if not ctx.worker and not ctx.silent then native.print(message) end
    end
    env.warn = function(...)
        local args = table.pack(...); local parts = {}
        for i = 1, args.n do table.insert(parts, safeString(args[i])) end
        local message = cleanTerminal(table.concat(parts, "\t"))
        emit(ctx, "output", { level = "warn", message = message, args = packedValues(args), argsCount = args.n }); logOutput("warn", message)
        if not ctx.worker and not ctx.silent then native.warn(message) end
    end
    env.require = function(value) local raw = unwrapValue(value); local result = safeRequire(ctx, raw); return exposeValue(ctx, result) end
    env.loadstring = function(source, chunkName)
        if native.type(source) ~= "string" then return nil, "loadstring expects a string" end
        local ok, fn, envOut = native.pcall(function() return compileSource(ctx, source, chunkName or "loadstring", script) end)
        if not ok then emit(ctx, "loadstring.error", { error = safeString(fn) }); return nil, safeString(fn) end
        return fn
    end
    env.load = function(source, chunkName) return env.loadstring(source, chunkName) end
    env.loadfile = function(path)
        local ok, source = native.pcall(function() return ctx.vfs.read(path) end)
        if not ok then return nil, clip(source, 512) end
        return env.loadstring(source, "virtual:" .. virtualPath(path))
    end
    env.dofile = function(path) local fn, err = env.loadfile(path); if not fn then error(err, 2) end; return fn() end
    env.readfile = ctx.vfs.read; env.writefile = ctx.vfs.write; env.appendfile = ctx.vfs.append; env.isfile = ctx.vfs.exists; env.isfolder = ctx.vfs.folder; env.makefolder = ctx.vfs.mkdir; env.delfile = ctx.vfs.delete; env.delfolder = ctx.vfs.deleteDir; env.listfiles = ctx.vfs.list
    env.request = function(options) return httpRequest(ctx, options) end
    env.http_request = env.request
    env.http = table.freeze({ request = env.request, get = function(url) return env.request({ Url = url, Method = "GET" }) end, post = function(url, body) return env.request({ Url = url, Method = "POST", Body = body }) end })
    env.syn = table.freeze({ request = env.request })
    env.fluxus = table.freeze({ request = env.request })
    env.base64encode = auditFunction(ctx, "base64encode", base64Encode, false); env.base64decode = auditFunction(ctx, "base64decode", base64Decode, false); env.base64 = table.freeze({ encode = env.base64encode, decode = env.base64decode })
    env.base64_encode = env.base64encode; env.base64_decode = env.base64decode
    env.crypt = cryptoTable(ctx)
    for _, name in ipairs({ "lz4compress", "lz4decompress", "zstdcompress", "zstddecompress", "gzipcompress", "gzipdecompress", "brotlicompress", "brotlidecompress", "zlibcompress", "zlibdecompress" }) do env[name] = env.crypt[name] end
    env.bit = copyTable(bit32)
    env.bit.byteswap = function(value) return bit32.bor(bit32.lshift(bit32.band(value, 255), 24), bit32.lshift(bit32.band(bit32.rshift(value, 8), 255), 16), bit32.lshift(bit32.band(bit32.rshift(value, 16), 255), 8), bit32.band(bit32.rshift(value, 24), 255)) end
    env.bit.rol = bit32.lrotate; env.bit.ror = bit32.rrotate; env.bit = table.freeze(env.bit)
    env.Drawing = drawingAPI(ctx)
    env.WebSocket = table.freeze({ connect = function() unsupported(ctx, "WebSocket.connect", "network sockets are disabled offline") end })
    env.httpget = function(url) local response = env.request({ Url = url, Method = "GET" }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end
    env.httppost = function(url, body) local response = env.request({ Url = url, Method = "POST", Body = body }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end
    for name, value in native.pairs(executorAPI(ctx, script)) do
        if native.type(value) == "function" then ctx.executorFunctions[value] = true end
        local instanceAPI = ({ getinstances = true, getnilinstances = true, getgc = true, getsignalarguments = true, getscripts = true, getrunningscripts = true, getloadedmodules = true, getmodules = true, getscriptclosure = true, getscriptbytecode = true, decompile = true, getscripthash = true, getcallingscript = true, getscriptcaller = true, getscriptfromthread = true, getcallbackvalue = true, getcbvalue = true, gethiddenproperty = true, sethiddenproperty = true, isscriptable = true, cloneref = true, compareinstances = true, fireclickdetector = true, fireproximityprompt = true, firetouchinterest = true, getobjects = true, gethui = true, gethiddenui = true, protectgui = true, getactors = true, getdeletedactors = true, getcurrentactor = true, getactorfromthread = true, getthreadactor = true, get_instances = true, get_nil_instances = true, get_scripts = true, get_modules = true, get_loaded_modules = true, get_calling_script = true, get_script_function = true, get_thread_actor = true, get_actor_from_thread = true, get_current_actor = true, get_actors = true, get_deleted_actors = true })[name]
        local globalAPI = ({ getgenv = true, getrenv = true, getreg = true, getregistry = true, getfpscap = true, setfpscap = true, getplatform = true, getrobloxversion = true, getconnections = true, firesignal = true, disableconnection = true, enableconnection = true, isconnectionenabled = true, filtergc = true, getfunctionhash = true, clonefunction = true, isreadonly = true, setreadonly = true, make_readonly = true, make_writeable = true, iswritable = true })[name]
        if name == "getinfo" then env[name] = value elseif native.type(value) == "function" then env[name] = auditFunction(ctx, name, value, instanceAPI == true) else env[name] = value end
    end
    env.Delta = table.freeze({ version = env.getexecutorversion, version_num = function() return ctx.profile.executorVersionNumber or 2 end, version_hash = function() return ctx.profile.executorHash or sha256((ctx.profile.executorName or (ctx.options.antiTamper and "Executor" or "Lune Roblox Lab")) .. ":" .. (ctx.profile.executorVersion or (ctx.options.antiTamper and "1.0" or VERSION))) end, architecture = function() return ctx.profile.architecture or (ctx.options.antiTamper and "x64" or "offline") end, get_platform = env.getplatform, is_android = env.is_android, is_ios = env.is_ios, is_mac = env.is_mac, is_vng = env.is_vng, roblox_version = env.getrobloxversion })
    for _, value in ipairs({ env.request, env.httpget, env.httppost, env.loadstring, env.loadfile, env.dofile, env.base64encode, env.base64decode }) do if native.type(value) == "function" then ctx.executorFunctions[value] = true end end
    local console = consoleAPI(ctx)
    env.console = table.freeze({ create = console.create, destroy = console.destroy, clear = console.clear, title = console.title, settitle = console.title, print = console.print, warn = console.warn, info = console.info, error = console.error, debug = console.debug, input = console.input, show = console.show })
    env.rconsole = env.console
    for _, name in ipairs({ "create", "destroy", "clear", "print", "warn", "info", "error", "debug", "input", "show" }) do env["rconsole" .. name] = console[name]; env["console" .. name] = console[name] end
    env.rconsoleerr = console.error; env.consoleerr = console.error; env.rconsolesettitle = console.title; env.rconsolename = console.title; env.consolesettitle = console.title
    env.rconsoleshow = console.show; env.consoleshow = console.show
    env.keypress = function(key) simulateInput(ctx, "key", key, true) end; env.keyrelease = function(key) simulateInput(ctx, "key", key, false) end
    env.keytap = function(key) env.keypress(key); env.keyrelease(key) end; env.keyclick = env.keytap
    env.mouse1press = function() simulateInput(ctx, "mouse", roblox.Enum.UserInputType.MouseButton1, true) end; env.mouse1release = function() simulateInput(ctx, "mouse", roblox.Enum.UserInputType.MouseButton1, false) end; env.mouse1click = function() env.mouse1press(); env.mouse1release() end
    env.mouse2press = function() simulateInput(ctx, "mouse", roblox.Enum.UserInputType.MouseButton2, true) end; env.mouse2release = function() simulateInput(ctx, "mouse", roblox.Enum.UserInputType.MouseButton2, false) end; env.mouse2click = function() env.mouse2press(); env.mouse2release() end
    env.mousemoveabs = function(x, y) if native.type(x) ~= "number" or native.type(y) ~= "number" then error("mousemoveabs expects numbers", 2) end; simulateInput(ctx, "move", nil, x, y) end
    env.mousemoverel = function(x, y) if native.type(x) ~= "number" or native.type(y) ~= "number" then error("mousemoverel expects numbers", 2) end; local p = ctx.input.mouseLocation; simulateInput(ctx, "move", nil, p.X + x, p.Y + y) end
    env.mousescroll = function(delta) if native.type(delta) ~= "number" then error("mousescroll expects a number", 2) end; simulateInput(ctx, "wheel", delta) end
    local debugInfoFn = function(value, options)
        auditBudget(ctx, "debug.info"); auditProbe(ctx, "debug.info"); emit(ctx, "global.call", { name = "debug.info", args = { native.type(value) == "number" and value or native.type(value), options } })
        if native.type(value) == "function" and (nativeWrappers[value] or (ctx.options.antiTamper and auditWrappers[value])) then
            local result = {}; options = options or "sln"; for i = 1, #options do local c = string.sub(options, i, i); if c == "s" then table.insert(result, "[C]") elseif c == "l" then table.insert(result, -1) elseif c == "n" then table.insert(result, nativeFunctionNames[value] or "") elseif c == "a" then table.insert(result, 0); table.insert(result, true) elseif c == "f" then table.insert(result, value) end end; return table.unpack(result)
        end
        if value == nil then value = 2 elseif native.type(value) == "number" then value += 1 end
        local result = table.pack(native.debug.info(value, options))
        if ctx.options.antiTamper and native.type(options) == "string" then
            local fn = native.type(value) == "function" and value or nil
            if not fn and native.type(value) == "number" then local ok, frame = native.pcall(native.debug.info, value, "f"); if ok then fn = frame end end
            local meta = fn and ctx.functionMeta[fn]
            local index = 0; for i = 1, #options do local c = string.sub(options, i, i); if c == "s" then
                local source = result[index + 1]
                if meta and meta.script then result[index + 1] = labelInstance(meta.script)
                elseif native.type(source) == "string" then local inner = string.match(source, '^%[string "(.*)"%]$'); if inner then result[index + 1] = string.find(inner, "stdin", 1, true) and labelInstance(ctx.script) or inner end end
                break
            elseif c == "a" then index += 2 elseif c == "l" or c == "n" or c == "f" then index += 1 end end
        end
        return table.unpack(result, 1, result.n)
    end
    local debugTraceFn = function(message, level)
        auditBudget(ctx, "debug.traceback"); auditProbe(ctx, "debug.traceback"); emit(ctx, "global.call", { name = "debug.traceback", args = { native.type(message) == "string" and message or nil, level } })
        local trace = native.debug.traceback(message, (native.type(level) == "number" and level or 1) + 1)
        if ctx.options.antiTamper then
            local lines = {}; for line in string.gmatch(trace, "[^\n]+") do if not string.find(line, "Script 'stdin'", 1, true) and not string.find(line, "stdin:", 1, true) and not string.find(line, "lune-roblox-lab.txt", 1, true) and not string.find(line, "__mlua_index", 1, true) then table.insert(lines, line) end end
            trace = table.concat(lines, "\n")
        end
        return trace
    end
    auditWrappers[debugInfoFn] = true; auditWrappers[debugTraceFn] = true
    env.debug = table.freeze({ info = debugInfoFn, traceback = debugTraceFn, getinfo = env.getinfo,
        getconstant = env.getconstant, getconstants = env.getconstants, setconstant = env.setconstant,
        getupvalue = env.getupvalue, setupvalue = env.setupvalue, getupvalues = env.getupvalues,
        getproto = env.getproto, getprotos = env.getprotos, getstack = env.getstack, setstack = env.setstack,
    })
    local function wrapTable(name, source, nativeTable)
        if native.type(source) ~= "table" then return source end
        local copy = copyTable(source); local transform = name == "TweenInfo" or name == "RaycastParams" or name == "OverlapParams"
        for key, value in native.pairs(copy) do
            if native.type(value) == "function" and not auditWrappers[value] and not (name == "string" and key ~= "lower" and ctx.options.antiTamper) then copy[key] = auditFunction(ctx, name .. "." .. key, value, transform and true or false, nativeTable == true) end
        end
        return table.freeze(copy)
    end
    for _, name in ipairs({ "string", "math", "table", "bit32", "utf8", "buffer", "vector", "coroutine", "os", "bit" }) do env[name] = wrapTable(name, env[name], name ~= "bit") end
    for _, name in ipairs({ "Vector2", "Vector3", "Vector2int16", "Vector3int16", "CFrame", "Color3", "UDim", "UDim2", "Rect", "NumberRange", "NumberSequence", "NumberSequenceKeypoint", "ColorSequence", "ColorSequenceKeypoint", "BrickColor", "Ray", "Region3", "Region3int16", "Axes", "Faces", "PhysicalProperties", "Font", "Content", "UniqueId" }) do if env[name] then env[name] = wrapTable(name, env[name], true) end end
    for _, name in ipairs({ "Instance", "TweenInfo", "RaycastParams", "OverlapParams", "Random", "Path2DControlPoint", "DateTime", "Drawing", "http", "syn", "fluxus", "console", "rconsole", "Delta", "task" }) do if env[name] then env[name] = wrapTable(name, env[name], false) end end
    env.Instance = env.Instance
    env.spawn = auditFunction(ctx, "spawn", function(...) return env.task.spawn(...) end, false, true)
    env.delay = auditFunction(ctx, "delay", function(...) return env.task.delay(...) end, false, true)
    env.wait = auditFunction(ctx, "wait", function(...) return env.task.wait(...) end, false, true)
    nativeFunctionNames[env.spawn] = "spawn"; nativeFunctionNames[env.delay] = "delay"; nativeFunctionNames[env.wait] = "wait"
    local manual = { getfenv = true, setfenv = true, getinfo = true, typeof = true, rawequal = true, getmetatable = true, setmetatable = true, error = true, print = true, warn = true, spawn = true, delay = true, wait = true }
    local nativeGlobals = { assert = true, pcall = true, xpcall = true, select = true, type = true, tostring = true, tonumber = true, pairs = true, ipairs = true, next = true, rawget = true, rawset = true, unpack = true, newproxy = true, gcinfo = true }
    for _, name in ipairs({ "typeof", "rawequal", "getmetatable", "setmetatable", "error", "print", "warn", "collectgarbage" }) do if native.type(env[name]) == "function" then auditWrappers[env[name]] = true; nativeWrappers[env[name]] = true end end
    if native.type(env.getinfo) == "function" then auditWrappers[env.getinfo] = true end
    for name, value in native.pairs(env) do if native.type(value) == "function" and not manual[name] and not auditWrappers[value] then env[name] = auditFunction(ctx, name, value, false, nativeGlobals[name] == true) end end
    return env
end

makeEnvironment = function(ctx, script)
    local base = baseGlobals(ctx, script)
    for k, v in native.pairs(base) do if ctx.genv[k] == nil then ctx.genv[k] = v end end
    if not ctx.renvInitialized then
        for _, k in ipairs({ "game", "workspace", "Instance", "Enum", "typeof", "task", "Vector2", "Vector3", "CFrame", "Color3", "UDim", "UDim2", "TweenInfo", "Random", "DateTime", "script", "shared", "_G", "print", "warn", "assert", "error", "pcall", "xpcall", "select", "type", "tostring", "tonumber", "pairs", "ipairs", "next", "rawget", "rawset", "rawequal", "getmetatable", "setmetatable", "unpack", "newproxy", "gcinfo", "wait", "spawn", "delay", "require", "string", "math", "table", "bit32", "utf8", "buffer", "vector", "coroutine", "os", "debug", "tick", "time", "elapsedTime" }) do ctx.renv[k] = base[k] end
        ctx.renvInitialized = true
    end
    local holder = {}
    local rawOverrides = { script = true, getfenv = true, setfenv = true, getcallingscript = true, gettenv = true, task = true, spawn = true, delay = true, wait = true, loadstring = true, load = true }
    local template = setmetatable({}, {
        __index = function(_, key)
            if key == v8.namecallGlobal then return function(name, receiver, fn)
                local thread = coroutine.running() or ctx; local prior = ctx.namecallContexts[thread]
                local target = ctx.namecallProxies[receiver] == true
                if not target and native.type(receiver) == "table" then local ok, mt = native.pcall(native.getmetatable, receiver); if ok and native.type(mt) == "table" and native.type(native.rawget(mt, "__namecall")) == "function" then target = true end end
                if target then ctx.namecallContexts[thread] = name end
                local result = table.pack(native.pcall(fn, receiver))
                if target then ctx.namecallContexts[thread] = prior end
                if not result[1] then native.error(result[2], 0) end
                return table.unpack(result, 2, result.n)
            end end
            if key == v10.traceName then return function(tag, pc, instruction, array, owner, seed, stack, top, pending1, pending2, pendingCount, packedData, packedOffsets, packedKey) v10.vmRecord(ctx, tag, pc, instruction, array, owner, seed, stack, top, pending1, pending2, pendingCount, packedData, packedOffsets, packedKey) end end
            if key == TRACE_GLOBAL then return function(name, line, ...)
                local args = table.pack(...); local fn = getCallerFunction(3)
                if fn and not ctx.functionMeta[fn] then ctx.functionMeta[fn] = { name = name, script = script, source = script and script.Source or nil, line = line }; table.insert(ctx.functions, fn) end
                emit(ctx, "script.call", { name = name, functionLine = line, script = labelInstance(script), args = packedValues(args), argsCount = args.n })
            end end
            if key == TRACE_RETURN then return function(name, functionLine, implicit, at, ...)
                local values = table.pack(...); emit(ctx, "script.return", { name = name, functionLine = functionLine, line = at, implicit = implicit == 0, script = labelInstance(script), values = packedValues(values), returnCount = values.n }); return table.unpack(values, 1, values.n)
            end end
            return ctx.genv[key]
        end,
        __newindex = function(t, key, value)
            if rawOverrides[key] then native.rawset(t, key, value) else ctx.genv[key] = value end
        end,
    })
    template.script = exposeValue(ctx, script)
    template.getcallingscript = function() auditBudget(ctx, "getcallingscript"); auditProbe(ctx, "getcallingscript"); emit(ctx, "global.call", { name = "getcallingscript" }); return exposeValue(ctx, script) end
    template.gettenv = base.gettenv; template.task = base.task; template.spawn = base.spawn; template.delay = base.delay; template.wait = base.wait
    template.getfenv = function(value)
        auditBudget(ctx, "getfenv"); auditProbe(ctx, "getfenv"); emit(ctx, "global.call", { name = "getfenv", args = { native.type(value) == "number" and value or native.type(value) } })
        if value == nil or native.type(value) == "number" then
            if value ~= nil and (value < 0 or value > 20000) then return nil end
            if value ~= nil and value > 0 then local caller = getCallerFunction(value + 2); local env = caller and knownFunctionEnv(caller); if env then return env end end
            return holder.env or template
        end
        if native.type(value) == "function" then
            local env = knownFunctionEnv(value)
            if env then return env end
            if ctx.options.antiTamper and (auditWrappers[value] or nativeWrappers[value]) then return ctx.genv end
            emit(ctx, "security.blocked", { api = "getfenv", reason = "host function environment is hidden" })
            return nil
        end
        return nil
    end
    template.setfenv = function(value, replacement)
        auditBudget(ctx, "setfenv"); auditProbe(ctx, "setfenv"); emit(ctx, "global.call", { name = "setfenv", args = { native.type(value) == "number" and value or native.type(value) } })
        local fn = value
        if native.type(value) == "number" then fn = getCallerFunction(math.clamp(value, 0, 20000) + 2) or holder.fn end
        if native.type(fn) ~= "function" or native.type(replacement) ~= "table" then error("setfenv expects a target function and table", 2) end
        if not knownFunctionEnv(fn) then emit(ctx, "security.blocked", { api = "setfenv", reason = "host functions are protected" }); error("setfenv cannot modify host functions", 2) end
        native.setfenv(fn, replacement)
        knownEnvs[replacement] = ctx
        return fn
    end
    template.loadstring = base.loadstring
    template.load = base.load
    auditWrappers[template.getfenv] = true; auditWrappers[template.setfenv] = true
    if ctx.genv.getfenv == nil then ctx.genv.getfenv = template.getfenv end
    if ctx.genv.setfenv == nil then ctx.genv.setfenv = template.setfenv end
    return template, holder
end

compileSource = function(ctx, source, name, script, root)
    if native.type(source) ~= "string" then error("source must be a string", 2) end
    if ctx.options.maxSource and ctx.options.maxSource > 0 and #source > ctx.options.maxSource then emit(ctx, "security.limit", { kind = "source", max = ctx.options.maxSource, bytes = #source }); error("source exceeds configured limit", 2) end
    if string.find(source, "\0", 1, true) then error("bytecode/binary input is blocked; source text only", 2) end
    if not root then
        ctx.dynamicLoads += 1
        if ctx.followCompile == true then ctx.printedCompileLoads = (ctx.printedCompileLoads or 0) + 1 else ctx.targetDynamicLoads = (ctx.targetDynamicLoads or 0) + 1 end
        if ctx.options.maxDynamic and ctx.options.maxDynamic > 0 and ctx.dynamicLoads > ctx.options.maxDynamic then emit(ctx, "security.limit", { kind = "dynamic", max = ctx.options.maxDynamic }); error("dynamic load limit reached", 2) end
        if #source <= 256 * 1024 then
            local staticOptions = { decode = ctx.options.decode == true, decodeDepth = math.min(ctx.options.decodeDepth or 16, 4), decodeBytes = ctx.options.decodeBytes and ctx.options.decodeBytes > 0 and math.min(ctx.options.decodeBytes, 256 * 1024) or 256 * 1024, decodeNodes = math.min(ctx.options.decodeNodes or 64, 16), decodeTotalBytes = math.min(ctx.options.decodeTotalBytes or 16 * 1024 * 1024, 1024 * 1024), decodeOutputBytes = math.min(ctx.options.decodeOutputBytes or 4 * 1024 * 1024, 1024 * 1024), captureSource = false, maxScan = 16 }
            local ok, analysis = native.pcall(scanSource, source, staticOptions)
            if ok then emit(ctx, "compile.dynamic.analysis", { name = name or "target", source = sourceInfo(source, false), syntax = analysis.syntax, evidence = analysis.evidence, protection = analysis.protection, pipeline = analysis.pipeline, tokenCount = analysis.tokenCount, scope = "runtime-observed-static-analysis", executed = false })
            else emit(ctx, "compile.dynamic.analysis", { name = name or "target", source = sourceInfo(source, false), skipped = true, reason = safeString(analysis, 240), scope = "runtime-observed-static-analysis", executed = false }) end
        else emit(ctx, "compile.dynamic.analysis", { name = name or "target", source = sourceInfo(source, false), skipped = true, reason = "source exceeds 256 KiB runtime static-analysis cap", scope = "runtime-observed-static-analysis", executed = false }) end
    end
    local template, holder = makeEnvironment(ctx, script or ctx.script)
    local compiled, instrumented, skip = source, 0, nil
    local namecallMode = ctx.options.namecall or "auto"
    local namecallCompiled, namecalls, namecallSkip = v8.instrumentNamecalls(source, namecallMode)
    local originalChecked = false
    if namecalls > 0 then
        local originalOK, originalError = native.pcall(function() luau.compile(source, { optimizationLevel = 1, debugLevel = 1 }) end)
        if not originalOK then error(originalError, 2) end
        originalChecked = true
        local valid, syntaxError = native.pcall(function() luau.compile(namecallCompiled, { optimizationLevel = 1, debugLevel = 1 }) end)
        if valid then compiled = namecallCompiled; emit(ctx, "namecall.instrumentation", { name = name or "target", calls = namecalls, mode = namecallMode, originalPreserved = true })
        else emit(ctx, "namecall.failed", { name = name or "target", calls = namecalls, error = safeString(syntaxError), transformedSource = ctx.options.captureSource and namecallCompiled or nil }) end
    elseif namecallSkip then emit(ctx, "namecall.skipped", { name = name or "target", reason = namecallSkip }) end
    if ctx.options.vmTrace then
        local vmCompiled, vmCount, vmSkip = v10.instrumentVM(compiled, name)
        if vmCount > 0 then
            local vmOK, vmError = native.pcall(function() luau.compile(vmCompiled, { optimizationLevel = 1, debugLevel = 1 }) end)
            if vmOK then compiled = vmCompiled; emit(ctx, "vm.instrumentation", { name = name or "target", dispatchers = vmCount, originalPreserved = true })
            else emit(ctx, "vm.instrumentation.failed", { name = name or "target", error = safeString(vmError, 2048) }) end
        elseif vmSkip then emit(ctx, "vm.instrumentation.skipped", { name = name or "target", reason = vmSkip }) end
    end
    local baseCompiled = compiled
    if ctx.options.instrument ~= false then
        if not originalChecked then local valid, syntaxError = native.pcall(function() luau.compile(source, { optimizationLevel = 1, debugLevel = 1 }) end); if not valid then error(syntaxError, 2) end end
        compiled, instrumented, skip = instrumentSource(compiled, name)
    end
    if instrumented > 0 then emit(ctx, "instrumentation", { name = name or "target", functions = instrumented, mode = "function-entry-return", originalPreserved = true }) elseif skip then emit(ctx, "instrumentation.skipped", { name = name or "target", reason = skip }) end
    local debugName = ctx.options.antiTamper and script and labelInstance(script) or name or "target"
    local loadOptions = { environment = template, injectGlobals = false, debugName = debugName, codegenEnabled = false }
    local loadOK, fn = native.pcall(luau.load, compiled, loadOptions)
    if not loadOK and compiled ~= baseCompiled then emit(ctx, "instrumentation.failed", { name = name or "target", error = safeString(fn), instrumentedSource = compiled }); loadOK, fn = native.pcall(luau.load, baseCompiled, loadOptions); compiled = baseCompiled end
    if not loadOK and compiled ~= source then emit(ctx, "namecall.failed", { name = name or "target", error = safeString(fn) }); loadOK, fn = native.pcall(luau.load, source, loadOptions); compiled = source end
    if not loadOK then if not root then emit(ctx, "compile.dynamic.failed", { name = name or "target", source = sourceInfo(source, ctx.options.captureSource), error = safeString(fn, 2048), scope = "runtime", confidence = "observed" }) end; error(fn, 2) end
    local actual = native.getfenv(fn)
    holder.env = actual; holder.fn = fn
    knownEnvs[actual] = ctx
    ctx.envs[fn] = actual
    ctx.functionMeta[fn] = { name = name or "target", script = script or ctx.script, source = source }
    ctx.functions[#ctx.functions + 1] = fn
    ctx.executorFunctions = ctx.executorFunctions or {}
    if not root then ctx.executorFunctions[fn] = true end
    if not root then v10.captureArtifact(ctx, source, "dynamic", name or "loadstring") end
    emit(ctx, root and "compile.root" or "compile.dynamic", { name = name or "target", source = sourceInfo(source, ctx.options.captureSource), root = root == true })
    return fn, actual
end

requireModule = function(ctx, module)
    if native.typeof(module) ~= "Instance" or not module:IsA("ModuleScript") then error("require expects a ModuleScript", 2) end
    local state = ctx.modules[module]
    if state and state.status == "done" then return state.value end
    if state and state.status == "loading" then error("cyclic ModuleScript require: " .. labelInstance(module), 2) end
    if ctx.options.maxDepth and ctx.options.maxDepth > 0 and ctx.depth >= ctx.options.maxDepth then emit(ctx, "security.limit", { kind = "module-depth", max = ctx.options.maxDepth }); error("module nesting limit reached", 2) end
    if not state or not state.fn then
        local fn, env = compileSource(ctx, module.Source, "Module:" .. labelInstance(module), module)
        state = { fn = fn, env = env, status = "compiled" }
        ctx.modules[module] = state
    end
    state.status = "loading"; ctx.depth += 1; ctx.runningScripts[module] = true
    ctx.scriptThreads = ctx.scriptThreads or {}; local thread = coroutine.running(); if thread then ctx.scriptThreads[module] = thread; ctx.threadScripts[thread] = module end
    emit(ctx, "module.require", { module = labelInstance(module), depth = ctx.depth })
    local previousOrigin, previousScript = ctx.currentOrigin, ctx.currentScript
    ctx.currentOrigin = labelInstance(module); ctx.currentScript = module
    local ok, value = native.pcall(state.fn)
    ctx.currentOrigin = previousOrigin; ctx.currentScript = previousScript
    ctx.depth -= 1
    if not ok then state.status = "failed"; emit(ctx, "module.error", { module = labelInstance(module), error = safeString(value) }); error(value, 2) end
    state.status = "done"; state.value = value
    return value
end

local function runSource(ctx, source, name)
    activeContext = ctx
    ctx.script.Source = source
    local repaired, header = staticTools.repairHeader(source, ctx.options.repairHeaders)
    if header then emit(ctx, "source.header-repair", header); source = repaired; v10.captureArtifact(ctx, source, "repaired-root", name or "target") end
    ctx.execution = { started = false, phase = "compile", rootCompiled = false }
    local ok, fn, env = native.pcall(function() return compileSource(ctx, source, name or "target", ctx.script, true) end)
    if not ok then emit(ctx, "runtime.error", { phase = "compile", error = safeString(fn) }); return false, fn end
    ctx.execution = { started = true, phase = "runtime", rootCompiled = true }
    ctx.rootEnv = env; ctx.rootFunction = fn; ctx.currentOrigin = name or "target"; ctx.currentScript = ctx.script
    ctx.scriptThreads = ctx.scriptThreads or {}; local rootThread = coroutine.running(); if rootThread then ctx.scriptThreads[ctx.script] = rootThread; ctx.threadScripts[rootThread] = ctx.script end
    local result = table.pack(native.pcall(fn))
    if not result[1] then
        local valueType = native.type(result[2]); emit(ctx, "runtime.error", { phase = "runtime", error = safeString(result[2]), errorType = valueType, errorValue = valueType ~= "string" and eventValue(ctx, result[2]) or nil, traceback = safeString(native.debug.traceback()) })
        return false, result[2]
    end
    local values = {}
    for i = 2, result.n do if result[i] == nil then table.insert(values, { type = "nil" }) else table.insert(values, eventValue(ctx, result[i])) end end
    emit(ctx, "runtime.return", { values = values })
    return true, values
end

local function waitAfter(ctx)
    if ctx.options.duration > 0 then hostTask.wait(ctx.options.duration) end
end

local function easing(alpha, style, direction)
    if alpha <= 0 then return 0 end
    if alpha >= 1 then return 1 end
    local name = style and style.Name or "Linear"
    local dir = direction and direction.Name or "Out"
    local function inFn(t)
        if name == "Quad" then return t * t end
        if name == "Cubic" then return t * t * t end
        if name == "Quart" then return t ^ 4 end
        if name == "Quint" then return t ^ 5 end
        if name == "Sine" then return 1 - math.cos(t * math.pi / 2) end
        if name == "Exponential" then return t == 0 and 0 or 2 ^ (10 * (t - 1)) end
        if name == "Circular" then return 1 - math.sqrt(1 - t * t) end
        return t
    end
    if dir == "In" then return inFn(alpha) end
    if dir == "Out" then return 1 - inFn(1 - alpha) end
    if alpha < 0.5 then return inFn(alpha * 2) / 2 end
    return 1 - inFn((1 - alpha) * 2) / 2
end

local function lerp(a, b, t)
    if native.type(a) == "number" and native.type(b) == "number" then return a + (b - a) * t end
    if native.type(a) == "userdata" and native.type(b) == "userdata" then
        local ok, value = native.pcall(function() return a:Lerp(b, t) end)
        if ok then return value end
    end
    return t >= 1 and b or a
end

local function tweenState(tween, instance, info, properties)
    local ctx = contextOf(instance)
    if not ctx then error("no runtime context", 2) end
    local state = { ctx = ctx, instance = instance, info = info, properties = properties, playing = false, paused = false, cancelled = false, thread = nil, elapsed = 0, start = {}, target = {}, repeats = 0 }
    for key, value in native.pairs(properties) do local ok, current = nativeProperty(instance, key); if not ok then error(key .. " is not a valid member of " .. instance.ClassName, 2) end; state.start[key] = current; state.target[key] = value end
    ctx.tweens[tween] = state
    return state
end

local function setTweenState(tween, state, enumName)
    native.pcall(function() tween.PlaybackState = enumValue("PlaybackState", enumName) end)
    state.status = enumName
end

local function playTween(tween)
    local ctx = contextOf(tween); local state = ctx and ctx.tweens[tween]
    if not state then error("Tween was not created by TweenService", 2) end
    if state.playing then return end
    state.playing = true; state.paused = false; state.cancelled = false
    setTweenState(tween, state, "Playing")
    state.thread = hostTask.spawn(function()
        local info = state.info
        local duration = math.max(info.Time or 1, 0)
        if info.DelayTime and info.DelayTime > 0 then hostTask.wait(info.DelayTime) end
        local started = now() - state.elapsed
        while state.playing and not state.paused and not state.cancelled and not state.ctx.stopped do
            local elapsed = now() - started
            local t = duration == 0 and 1 or math.clamp(elapsed / duration, 0, 1)
            local a = easing(t, info.EasingStyle, info.EasingDirection)
            for key, target in native.pairs(state.target) do local ok = native.pcall(function() state.instance[key] = lerp(state.start[key], target, a) end); if not ok then emit(state.ctx, "tween.property.error", { property = key }) end end
            if t >= 1 then
                if info.Reverses and not state.reversed then
                    state.reversed = true; local old = state.start; state.start = state.target; state.target = old; started = now(); state.elapsed = 0
                elseif info.RepeatCount < 0 or state.repeats < info.RepeatCount then
                    state.repeats += 1; state.reversed = false; started = now(); state.elapsed = 0
                else
                    state.playing = false; setTweenState(tween, state, "Completed"); fireSignal(signalFor(tween, "Completed"), enumValue("PlaybackState", "Completed")); break
                end
            end
            hostTask.wait(1 / 60)
        end
    end)
    table.insert(ctx.threads, state.thread)
end

local function rayBox(origin, direction, cf, size)
    local localOrigin = cf:PointToObjectSpace(origin)
    local localDirection = cf:VectorToObjectSpace(direction)
    local minT, maxT = 0, 1
    local normal = nil
    for _, axis in ipairs({ "X", "Y", "Z" }) do
        local o, d = localOrigin[axis], localDirection[axis]
        local half = size[axis] / 2
        if math.abs(d) < 1e-9 then
            if o < -half or o > half then return nil end
        else
            local t1, t2 = (-half - o) / d, (half - o) / d
            local near = t1 < t2 and t1 or t2; local far = t1 > t2 and t1 or t2
            if near > minT then minT = near; normal = axis end
            if far < maxT then maxT = far end
            if minT > maxT then return nil end
        end
    end
    if minT < 0 or minT > 1 then return nil end
    local point = origin + direction * minT
    local n = roblox.Vector3.zero
    if normal == "X" then n = roblox.Vector3.new(localOrigin.X < 0 and -1 or 1, 0, 0) elseif normal == "Y" then n = roblox.Vector3.new(0, localOrigin.Y < 0 and -1 or 1, 0) elseif normal == "Z" then n = roblox.Vector3.new(0, 0, localOrigin.Z < 0 and -1 or 1) end
    local worldNormal = cf:VectorToWorldSpace(n)
    return { t = minT, point = point, normal = worldNormal }
end

local function filterAllows(instance, params)
    if not params then return true end
    if params.RespectCanCollide and instance.CanCollide == false then return false end
    if params.CollisionGroup and params.CollisionGroup ~= "Default" and instance.CollisionGroup ~= params.CollisionGroup then return false end
    local listed = false
    for _, item in ipairs(params.FilterDescendantsInstances or {}) do
        item = unwrapValue(item)
        if native.typeof(item) == "Instance" and (item == instance or instance:IsDescendantOf(item)) then listed = true; break end
    end
    local mode = params.FilterType and params.FilterType.Name or "Exclude"
    if mode == "Exclude" then return not listed end
    return listed
end

local function cameraViewport(camera)
    local ok, size = nativeProperty(camera, "ViewportSize")
    if ok and size and size.X > 0 and size.Y > 0 then return size end
    return roblox.Vector2.new(1920, 1080)
end

local function cameraProject(camera, world)
    local size = cameraViewport(camera); local cf = camera.CFrame
    local localPoint = cf:PointToObjectSpace(world); local depth = -localPoint.Z
    if depth <= 0 then return roblox.Vector3.new(size.X / 2, size.Y / 2, depth), false end
    local fov = camera.FieldOfView or 70; local tangent = math.tan(math.rad(fov) / 2); local aspect = size.X / size.Y
    local x = size.X / 2 + localPoint.X / (depth * tangent * aspect) * size.X / 2
    local y = size.Y / 2 - localPoint.Y / (depth * tangent) * size.Y / 2
    return roblox.Vector3.new(x, y, depth), x >= 0 and x <= size.X and y >= 0 and y <= size.Y
end

local function cameraRay(camera, x, y, depth)
    local size = cameraViewport(camera); local cf = camera.CFrame; local fov = camera.FieldOfView or 70
    local tangent = math.tan(math.rad(fov) / 2); local aspect = size.X / size.Y
    local dx = (x / size.X * 2 - 1) * tangent * aspect; local dy = (1 - y / size.Y * 2) * tangent
    local direction = cf:VectorToWorldSpace(roblox.Vector3.new(dx, dy, -1).Unit)
    local offset = native.type(depth) == "number" and depth or 0
    return roblox.Ray.new(cf.Position + direction * offset, direction)
end

local function modelParts(model)
    local out = {}; for _, item in ipairs(model:GetDescendants()) do if item:IsA("BasePart") then table.insert(out, item) end end; return out
end

local function modelPivot(model)
    if model.PrimaryPart then return model.PrimaryPart.CFrame end
    local parts = modelParts(model); if #parts == 0 then local ok, pivot = nativeProperty(model, "WorldPivot"); return ok and pivot or roblox.CFrame.identity end
    local center = roblox.Vector3.zero; for _, part in ipairs(parts) do center += part.CFrame.Position end
    return roblox.CFrame.new(center / #parts)
end

local function modelBounds(model)
    local parts = modelParts(model); if #parts == 0 then return modelPivot(model), roblox.Vector3.zero end
    local minV, maxV = roblox.Vector3.new(math.huge, math.huge, math.huge), roblox.Vector3.new(-math.huge, -math.huge, -math.huge)
    for _, part in ipairs(parts) do
        local cf, size = part.CFrame, part.Size
        for _, x in ipairs({ -0.5, 0.5 }) do for _, y in ipairs({ -0.5, 0.5 }) do for _, z in ipairs({ -0.5, 0.5 }) do
            local p = cf:PointToWorldSpace(roblox.Vector3.new(size.X * x, size.Y * y, size.Z * z))
            minV = roblox.Vector3.new(math.min(minV.X, p.X), math.min(minV.Y, p.Y), math.min(minV.Z, p.Z)); maxV = roblox.Vector3.new(math.max(maxV.X, p.X), math.max(maxV.Y, p.Y), math.max(maxV.Z, p.Z))
        end end end
    end
    local center = (minV + maxV) / 2
    local orientation = model.PrimaryPart and model.PrimaryPart.CFrame or roblox.CFrame.identity
    return roblox.CFrame.fromMatrix(center, orientation.RightVector, orientation.UpVector, -orientation.LookVector), maxV - minV
end

local function animationState(track)
    local ctx = contextOf(track); ctx.animations = ctx.animations or {}
    if not ctx.animations[track] then ctx.animations[track] = { playing = false, paused = false, position = 0, speed = 1, length = 0, priority = enumValue("AnimationPriority", "Core"), weight = 1, targetWeight = 1, looped = false, markers = {} } end
    return ctx.animations[track]
end

local function pathBlocked(ctx, start, finish)
    local direction = finish - start
    if direction.Magnitude < 0.001 then return nil end
    local method = methodImplementation(ctx.workspace, "Raycast")
    local ray
    if method then ray = method(ctx.workspace, start, direction) else ray = ctx.workspace:Raycast(start, direction) end
    return ray and ray.Instance or nil
end

local function computePath(path, start, finish)
    local ctx = contextOf(path); if native.typeof(start) ~= "Vector3" or native.typeof(finish) ~= "Vector3" then error("Path:ComputeAsync expects Vector3 positions", 2) end
    local state = { waypoints = {}, status = enumValue("PathStatus", "Success") }
    local obstacle = pathBlocked(ctx, start, finish)
    if obstacle then
        local mid = (start + finish) / 2; local size = obstacle.Size
        local offset = math.max(size.X, size.Z) / 2 + 3
        local candidates = { roblox.Vector3.new(mid.X + offset, mid.Y, mid.Z), roblox.Vector3.new(mid.X - offset, mid.Y, mid.Z), roblox.Vector3.new(mid.X, mid.Y, mid.Z + offset), roblox.Vector3.new(mid.X, mid.Y, mid.Z - offset) }
        local route = nil
        for _, point in ipairs(candidates) do if not pathBlocked(ctx, start, point) and not pathBlocked(ctx, point, finish) then route = point; break end end
        if route then state.waypoints = { { Position = start, Action = enumValue("PathWaypointAction", "Walk") }, { Position = route, Action = enumValue("PathWaypointAction", "Walk") }, { Position = finish, Action = enumValue("PathWaypointAction", "Walk") } } else state.status = enumValue("PathStatus", "NoPath") end
    else state.waypoints = { { Position = start, Action = enumValue("PathWaypointAction", "Walk") }, { Position = finish, Action = enumValue("PathWaypointAction", "Walk") } } end
    ctx.paths[path] = state; emit(ctx, "path.compute", { status = state.status and state.status.Name or "unknown", waypoints = #state.waypoints, algorithm = "AABB direct or one detour; no navmesh" }); return state.status
end

local function installImplementations()
    if implementationsInstalled then return end
    implementationsInstalled = true
    local function method(class, name, fn)
        emulatedMethods[class .. "." .. name] = true
        local wrapped = function(self, ...)
            local ctx = contextOf(self); local args = table.pack(...)
            emit(ctx, "api.call", { class = class, method = name, receiver = labelInstance(self), args = packedValues(args), argsCount = args.n })
            local result = table.pack(native.pcall(fn, self, table.unpack(args, 1, args.n)))
            if not result[1] then emit(ctx, "api.error", { class = class, method = name, receiver = labelInstance(self), error = safeString(result[2]) }); error(result[2], 2) end
            emit(ctx, "api.return", { class = class, method = name, receiver = labelInstance(self), values = packedValues(result, 2), returnCount = result.n - 1 })
            return table.unpack(result, 2, result.n)
        end
        emulatedMethodFunctions[class .. "." .. name] = wrapped
        native.pcall(function() roblox.implementMethod(class, name, wrapped) end)
    end
    local function property(class, name, getter, setter)
        emulatedProperties[class .. "." .. name] = true
        local wrappedGetter = function(self) local ctx = contextOf(self); local value = getter(self); emit(ctx, "api.property.read", { class = class, property = name, receiver = labelInstance(self), value = value }); return value end
        local wrappedSetter = setter and function(self, value) local ctx = contextOf(self); emit(ctx, "api.property", { class = class, property = name, receiver = labelInstance(self), value = value }); return setter(self, value) end or nil
        emulatedPropertyGetters[class .. "." .. name] = wrappedGetter
        if setter then emulatedPropertySetters[class .. "." .. name] = wrappedSetter end
        native.pcall(function() roblox.implementProperty(class, name, wrappedGetter, wrappedSetter) end)
    end
    local function settingsService(self, name)
        local ctx = contextOf(self); ctx.settingsServices = ctx.settingsServices or {}
        if not ctx.settingsServices[name] then
            local service = roblox.Instance.new(name); service.Parent = self; trackInstance(ctx, service); ctx.settingsServices[name] = service
        end
        return ctx.settingsServices[name]
    end
    local function settingsValue(self, key, default)
        local ctx = contextOf(self); ctx.settingsValues[self] = ctx.settingsValues[self] or {}; local value = ctx.settingsValues[self][key]
        if value == nil then return default end; return value
    end
    local function setSettingsValue(self, key, value)
        local ctx = contextOf(self); ctx.settingsValues[self] = ctx.settingsValues[self] or {}; ctx.settingsValues[self][key] = value
    end
    for _, name in ipairs({ "ChildAdded", "ChildRemoved", "DescendantAdded", "DescendantRemoving", "Destroying", "AncestryChanged", "Changed" }) do
        property("Instance", name, function(self) return signalFor(self, name) end)
    end
    method("Instance", "WaitForChild", function(self, name, timeout)
        local ctx = contextOf(self); local start = now(); timeout = timeout and math.max(timeout, 0) or math.huge
        while true do
            local child = self:FindFirstChild(name)
            if child then return child end
            if now() - start >= timeout then return nil end
            hostTask.wait(0.02)
        end
    end)
    method("Instance", "GetPropertyChangedSignal", function(self, name) return propertySignal(self, name) end)
    method("Instance", "GetAttributeChangedSignal", function(self, name)
        local ctx = contextOf(self); local sig = signalFor(self, "attribute:" .. name); startWatcher(ctx, self); return sig
    end)
    method("Instance", "FindFirstAncestor", function(self, name)
        local p = self.Parent; while p do if p.Name == name then return p end; p = p.Parent end; return nil
    end)
    method("Instance", "FindFirstAncestorOfClass", function(self, class)
        local p = self.Parent; while p do if p.ClassName == class then return p end; p = p.Parent end; return nil
    end)
    method("Instance", "FindFirstAncestorWhichIsA", function(self, class)
        local p = self.Parent; while p do if p:IsA(class) then return p end; p = p.Parent end; return nil
    end)
    method("Instance", "FindFirstDescendant", function(self, name) return self:FindFirstChild(name, true) end)
    method("Instance", "GetActor", function(self) return self:FindFirstAncestorOfClass("Actor") end)
    method("Instance", "Destroy", function(self) destroyInstance(contextOf(self), self) end)
    method("Instance", "Remove", function(self) destroyInstance(contextOf(self), self) end)
    method("Instance", "ClearAllChildren", function(self) local ctx = contextOf(self); for _, child in ipairs(self:GetChildren()) do destroyInstance(ctx, child) end end)
    method("Instance", "Clone", function(self)
        local ctx = contextOf(self); local clone = self:Clone(); if not clone then return nil end
        trackInstance(ctx, clone); for _, child in ipairs(clone:GetDescendants()) do trackInstance(ctx, child) end
        emit(ctx, "instance.clone", { source = eventValue(ctx, self), instance = eventValue(ctx, clone), descendants = #clone:GetDescendants() }); return clone
    end)
    method("Instance", "GetFullName", function(self) local ctx = contextOf(self); if ctx.destroyed[self] then return ctx.instanceInfo[self] and ctx.instanceInfo[self].name or "Instance" end; return self:GetFullName() end)
    property("BasePart", "Position", function(self) local ok, cf = nativeProperty(self, "CFrame"); if ok and cf then return cf.Position end; return roblox.Vector3.zero end, function(self, value) local ok, cf = nativeProperty(self, "CFrame"); local rotation = ok and cf and cf.Rotation or roblox.CFrame.identity; self.CFrame = roblox.CFrame.new(value) * rotation; native.pcall(function() self.Position = value end) end)
    property("BasePart", "CFrame", function(self) local ok, cf = nativeProperty(self, "CFrame"); return ok and cf or roblox.CFrame.identity end, function(self, value) self.CFrame = value; native.pcall(function() self.Position = value.Position end) end)
    property("Model", "WorldPivot", function(self) local ctx = contextOf(self); local ok, value = nativeProperty(self, "WorldPivot"); if ok and value then return value end; return ctx.modelPivots and ctx.modelPivots[self] or modelPivot(self) end, function(self, value) local ctx = contextOf(self); ctx.modelPivots = ctx.modelPivots or {}; ctx.modelPivots[self] = value; native.pcall(function() self.WorldPivot = value end) end)
    property("DataModel", "PlaceId", function(self) return contextOf(self).profile.placeId or 0 end)
    property("DataModel", "GameId", function(self) return contextOf(self).profile.gameId or 0 end)
    property("DataModel", "JobId", function(self) return contextOf(self).profile.jobId or "" end)
    property("DataModel", "CreatorId", function(self) return contextOf(self).profile.creatorId or 0 end)
    property("DataModel", "CreatorType", function(self) return enumValue("CreatorType", contextOf(self).profile.creatorType or "User") end)
    property("DataModel", "PlaceVersion", function(self) return contextOf(self).profile.placeVersion or 1 end)
    property("DataModel", "PrivateServerId", function(self) return contextOf(self).profile.privateServerId or "" end)
    property("DataModel", "PrivateServerOwnerId", function(self) return contextOf(self).profile.privateServerOwnerId or 0 end)
    method("DataModel", "IsLoaded", function() return true end)
    method("DataModel", "GetJobsInfo", function() return {} end)
    method("DataModel", "GetEngineFeature", function(self, name) return name == "RobloxLabOffline" end)
    method("DataModel", "BindToClose", function(self, fn)
        local ctx = contextOf(self); if native.type(fn) ~= "function" then error("BindToClose expects a function", 2) end
        table.insert(ctx.closeCallbacks, fn)
    end)
    method("DataModel", "Shutdown", function(self) local ctx = contextOf(self); emit(ctx, "game.shutdown", { offline = true }); stopRuntime(ctx) end)
    property("GlobalSettings", "Rendering", function(self) return settingsService(self, "RenderSettings") end)
    property("GlobalSettings", "Physics", function(self) return settingsService(self, "PhysicsSettings") end)
    property("GlobalSettings", "Network", function(self) return settingsService(self, "NetworkSettings") end)
    property("GlobalSettings", "GameSettings", function(self) return settingsService(self, "GameSettings") end)
    property("GlobalSettings", "Lua", function(self) return settingsService(self, "LuaSettings") end)
    property("GlobalSettings", "TaskScheduler", function(self) return settingsService(self, "TaskScheduler") end)
    method("GlobalSettings", "GetFVariable", function(self, name) return contextOf(self).fflags[name] end)
    method("GlobalSettings", "GetFFlag", function(self, name) return contextOf(self).fflags[name] == true end)
    method("GlobalSettings", "SetFFlag", function(self, name, value) local ctx = contextOf(self); ctx.fflags[name] = value; emit(ctx, "settings.fflag", { name = name, value = safeValue(value), offline = true }) end)
    method("GlobalSettings", "GetService", function(self, name) if ({ RenderSettings = true, PhysicsSettings = true, NetworkSettings = true, GameSettings = true, LuaSettings = true, TaskScheduler = true })[name] then return settingsService(self, name) end; error("unknown settings service: " .. safeString(name, 80), 2) end)
    method("UserSettings", "GetService", function(self, name) if name == "UserGameSettings" then return settingsService(self, name) end; error("unknown user settings service: " .. safeString(name, 80), 2) end)
    property("UserSettings", "GameSettings", function(self) return settingsService(self, "UserGameSettings") end)
    property("RenderSettings", "QualityLevel", function(self) return settingsValue(self, "QualityLevel", enumValue("QualityLevel", "Automatic")) end, function(self, value) setSettingsValue(self, "QualityLevel", value) end)
    property("RenderSettings", "GraphicsMode", function(self) return settingsValue(self, "GraphicsMode", enumValue("GraphicsMode", "NoGraphics")) end, function(self, value) setSettingsValue(self, "GraphicsMode", value) end)
    property("RenderSettings", "EditQualityLevel", function(self) return settingsValue(self, "EditQualityLevel", enumValue("QualityLevel", "Automatic")) end, function(self, value) setSettingsValue(self, "EditQualityLevel", value) end)
    property("UserGameSettings", "MasterVolume", function(self) return settingsValue(self, "MasterVolume", 1) end, function(self, value) setSettingsValue(self, "MasterVolume", value) end)
    property("UserGameSettings", "MusicVolume", function(self) return settingsValue(self, "MusicVolume", 1) end, function(self, value) setSettingsValue(self, "MusicVolume", value) end)
    property("UserGameSettings", "CameraMode", function(self) return settingsValue(self, "CameraMode", enumValue("CameraMode", "Classic")) end, function(self, value) setSettingsValue(self, "CameraMode", value) end)
    property("UserGameSettings", "ComputerCameraMovementMode", function(self) return settingsValue(self, "ComputerCameraMovementMode", enumValue("ComputerCameraMovementMode", "Default")) end, function(self, value) setSettingsValue(self, "ComputerCameraMovementMode", value) end)
    property("UserGameSettings", "TouchCameraMovementMode", function(self) return settingsValue(self, "TouchCameraMovementMode", enumValue("TouchCameraMovementMode", "Default")) end, function(self, value) setSettingsValue(self, "TouchCameraMovementMode", value) end)

    property("LogService", "MessageOut", function(self) return signalFor(self, "MessageOut") end)
    method("LogService", "GetLogHistory", function(self) local out = {}; for _, entry in ipairs(contextOf(self).logs) do table.insert(out, entry) end; return out end)
    method("LogService", "ClearOutput", function(self) table.clear(contextOf(self).logs); emit(contextOf(self), "log.clear", {}) end)
    method("Stats", "GetTotalMemoryUsageMb", function(self) return native.gcinfo() / 1024 end)
    method("Stats", "GetMemoryUsageMbForTag", function(self, tag) return tag == enumValue("DeveloperMemoryTag", "LuaHeap") and native.gcinfo() / 1024 or 0 end)
    method("Stats", "GetNetworkPing", function() return 0 end)
    method("Stats", "GetFrameTime", function(self) return 1 / (contextOf(self).fps or 60) end)
    method("Workspace", "GetServerTimeNow", function() return native.time() end)

    property("ContextActionService", "LocalToolEquipped", function(self) return signalFor(self, "LocalToolEquipped") end)
    method("ContextActionService", "BindAction", function(self, name, fn, touch, ...)
        local ctx = contextOf(self); if native.type(fn) ~= "function" then error("BindAction expects a function", 2) end
        local keys = table.pack(...); local list = {}; for i = 1, keys.n do list[i] = keys[i] end
        local action = { name = name, fn = fn, priority = 0, keys = list, touch = touch == true }; ctx.actions[name] = action
        if touch == true then local button = roblox.Instance.new("ImageButton"); button.Name = name; button.Parent = ctx.hui; trackInstance(ctx, button); action.button = button end
        emit(ctx, "action.bind", { name = name, touch = touch == true })
    end)
    method("ContextActionService", "BindActionAtPriority", function(self, name, fn, touch, priority, ...)
        self:BindAction(name, fn, touch, ...); contextOf(self).actions[name].priority = priority or 0
    end)
    method("ContextActionService", "UnbindAction", function(self, name) local ctx = contextOf(self); local action = ctx.actions[name]; if action and action.button then action.button:Destroy() end; ctx.actions[name] = nil; emit(ctx, "action.unbind", { name = name }) end)
    method("ContextActionService", "GetAllBoundActionInfo", function(self) local out = {}; for name, action in native.pairs(contextOf(self).actions) do out[name] = { priority = action.priority, keys = action.keys, touch = action.touch } end; return out end)
    method("ContextActionService", "GetButton", function(self, name) local action = contextOf(self).actions[name]; return action and action.button or nil end)
    method("ContextActionService", "SetTitle", function(self, name, title) local action = contextOf(self).actions[name]; if action and action.button then action.button.Name = title end end)
    method("ContextActionService", "SetPosition", function(self, name, position) local action = contextOf(self).actions[name]; if action and action.button then action.button.Position = position end end)
    method("ContextActionService", "SetImage", function(self, name, image) local action = contextOf(self).actions[name]; if action and action.button then action.button.Image = image end end)
    method("ContextActionService", "CallFunction", function(self, name, state, input) local action = contextOf(self).actions[name]; if action then return action.fn(name, state, input) end end)

    for _, name in ipairs({ "Heartbeat", "RenderStepped", "Stepped", "PreSimulation", "PostSimulation", "PreAnimation", "PreRender", "Misprediction", "Rollback" }) do
        property("RunService", name, function(self) return signalFor(self, name) end)
    end
    method("RunService", "IsClient", function(self) local ctx = contextOf(self); return not (ctx and ctx.options.server) end)
    method("RunService", "IsServer", function(self) local ctx = contextOf(self); return ctx and ctx.options.server == true or false end)
    method("RunService", "IsStudio", function() return false end)
    method("RunService", "IsRunning", function(self) local ctx = contextOf(self); return ctx and not ctx.stopped or false end)
    method("RunService", "IsEdit", function() return false end)
    method("RunService", "IsRunMode", function() return true end)
    method("RunService", "BindToRenderStep", function(self, name, priority, fn)
        local ctx = contextOf(self); if native.type(fn) ~= "function" then error("BindToRenderStep expects a function", 2) end
        for _, b in ipairs(ctx.renderBindings) do if b.name == name then error("render binding already exists", 2) end end
        table.insert(ctx.renderBindings, { name = name, priority = priority or 0, fn = fn, active = true }); table.sort(ctx.renderBindings, function(a, b) return a.priority < b.priority end); startFrames(ctx)
    end)
    method("RunService", "UnbindFromRenderStep", function(self, name)
        local ctx = contextOf(self); for i = #ctx.renderBindings, 1, -1 do if ctx.renderBindings[i].name == name then table.remove(ctx.renderBindings, i) end end
    end)
    method("RunService", "Pause", function(self) local ctx = contextOf(self); if ctx.frameThread then native.pcall(hostTask.cancel, ctx.frameThread); ctx.frameThread = nil end end)
    method("RunService", "Run", function(self) startFrames(contextOf(self)) end)
    method("RunService", "Stop", function(self) local ctx = contextOf(self); if ctx.frameThread then native.pcall(hostTask.cancel, ctx.frameThread); ctx.frameThread = nil end end)

    for _, name in ipairs({ "PlayerAdded", "PlayerRemoving" }) do property("Players", name, function(self) return signalFor(self, name) end) end
    method("Players", "GetPlayers", function(self) local out = {}; for _, child in ipairs(self:GetChildren()) do if child:IsA("Player") then table.insert(out, child) end end; return out end)
    method("Players", "GetPlayerByUserId", function(self, id) for _, p in ipairs(self:GetPlayers()) do if p.UserId == id then return p end end; return nil end)
    method("Players", "GetPlayerFromCharacter", function(self, character) for _, p in ipairs(self:GetPlayers()) do if p.Character == character then return p end end; return nil end)
    method("Players", "GetNameFromUserIdAsync", function(self, id) local p = self:GetPlayerByUserId(id); if p then return p.Name end; error("offline player lookup not found", 2) end)
    method("Players", "GetUserIdFromNameAsync", function(self, name) for _, p in ipairs(self:GetPlayers()) do if p.Name == name then return p.UserId end end; error("offline player lookup not found", 2) end)
    method("Players", "GetUserThumbnailAsync", function(self, id, kind, size) return "rbxthumb://type=" .. (kind and kind.Name or "AvatarHeadShot") .. "&id=" .. tostring(id) .. "&w=150&h=150", false end)
    property("Player", "MembershipType", function(self) return enumValue("MembershipType", contextOf(self).profile.membershipType or "None") end)
    for _, name in ipairs({ "CharacterAdded", "CharacterRemoving" }) do property("Player", name, function(self) return signalFor(self, name) end) end
    method("Player", "Kick", function(self, reason) local ctx = contextOf(self); emit(ctx, "player.kick", { player = self.Name, reason = reason, offline = true }); self.Parent = nil end)
    method("Player", "GetRankInGroup", function() return 0 end)
    method("Player", "GetRoleInGroup", function() return "Guest" end)
    method("Player", "IsInGroup", function() return false end)
    method("Player", "IsFriendsWith", function() return false end)
    method("Player", "GetFriendsOnline", function() return {} end)
    method("Player", "GetJoinData", function(self) return { SourcePlaceId = 0, SourceGameId = 0, Members = {}, TeleportData = nil } end)
    method("Player", "GetMouse", function(self)
        local ctx = contextOf(self)
        if not ctx.mouse then
            ctx.mouse = roblox.Instance.new("Mouse"); ctx.mouse.Name = "Mouse"; ctx.mouse.Icon = ""; trackInstance(ctx, ctx.mouse); updateMouse(ctx)
        end
        return ctx.mouse
    end)
    method("Player", "LoadCharacter", function(self)
        local ctx = contextOf(self); if self ~= ctx.player then return end
        if self.Character then fireSignal(signalFor(self, "CharacterRemoving"), self.Character) end
        local character = buildCharacter(ctx, self); self.Character = character; ctx.character = character
        fireSignal(signalFor(self, "CharacterAdded"), character)
    end)

    method("HttpService", "JSONEncode", function(self, value) return serde.encode("json", value) end)
    method("HttpService", "JSONDecode", function(self, value) return serde.decode("json", value) end)
    method("HttpService", "UrlEncode", function(self, value)
        if native.type(value) ~= "string" then error("UrlEncode expects a string", 2) end
        return (string.gsub(value, "([^A-Za-z0-9%-%._~])", function(c) return string.format("%%%02X", string.byte(c)) end))
    end)
    method("HttpService", "GenerateGUID", function(self, curly)
        local ctx = contextOf(self); ctx.guidCounter = (ctx.guidCounter or 0) + 1
        local hash = sha256(tostring(ctx.started) .. ":" .. tostring(ctx.guidCounter))
        local id = string.sub(hash, 1, 8) .. "-" .. string.sub(hash, 9, 12) .. "-" .. string.sub(hash, 13, 16) .. "-" .. string.sub(hash, 17, 20) .. "-" .. string.sub(hash, 21, 32)
        return curly == false and id or "{" .. id .. "}"
    end)
    method("HttpService", "GetAsync", function(self, url) local response = httpRequest(contextOf(self), { Url = url, Method = "GET" }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end)
    method("HttpService", "PostAsync", function(self, url, body) local response = httpRequest(contextOf(self), { Url = url, Method = "POST", Body = body }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end)
    method("HttpService", "RequestAsync", function(self, options) return httpRequest(contextOf(self), options) end)
    method("DataModel", "HttpGet", function(self, url) local response = httpRequest(contextOf(self), { Url = url, Method = "GET" }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end)
    method("DataModel", "HttpGetAsync", function(self, url) return self:HttpGet(url) end)
    method("DataModel", "HttpPost", function(self, url, body) local response = httpRequest(contextOf(self), { Url = url, Method = "POST", Body = body }); if not response.Success then error(response.StatusMessage, 2) end; return response.Body end)
    method("DataModel", "HttpPostAsync", function(self, url, body) return self:HttpPost(url, body) end)
    method("DataModel", "HttpQueueAsync", function(self, url, methodName, body)
        local ctx = contextOf(self); local options = native.type(url) == "table" and url or { Url = url, Method = native.type(methodName) == "string" and methodName or "GET", Body = native.type(methodName) == "string" and body or nil }
        emit(ctx, "http.queue", { url = redactURL(options.Url or options.url), method = options.Method or options.method or "GET", note = "offline compatibility alias; queue scheduling semantics are not modeled" })
        local response = httpRequest(ctx, options); if not response.Success then error(response.StatusMessage, 2) end; return response.Body
    end)

    property("BindableEvent", "Event", function(self) return signalFor(self, "Event") end)
    method("BindableEvent", "Fire", function(self, ...) fireSignal(signalFor(self, "Event"), ...) end)
    property("BindableFunction", "OnInvoke", function(self) local ctx = contextOf(self); ctx.callbacks = ctx.callbacks or {}; return ctx.callbacks[self] end, function(self, fn) local ctx = contextOf(self); ctx.callbacks = ctx.callbacks or {}; ctx.callbacks[self] = fn end)
    method("BindableFunction", "Invoke", function(self, ...) local ctx = contextOf(self); local fn = ctx.callbacks and ctx.callbacks[self]; if not fn then error("BindableFunction callback not set", 2) end; local result = callbackInvoke(ctx, fn, "BindableFunction.Invoke", table.pack(...)); if not result[1] then error(result[2], 2) end; return table.unpack(result, 2, result.n) end)
    for _, class in ipairs({ "RemoteEvent", "UnreliableRemoteEvent" }) do
        property(class, "OnClientEvent", function(self) return signalFor(self, "OnClientEvent") end)
        property(class, "OnServerEvent", function(self) return signalFor(self, "OnServerEvent") end)
        method(class, "FireServer", function(self, ...) local ctx = contextOf(self); local args = table.pack(...); emit(ctx, "remote.fireServer", { remote = labelInstance(self), instance = eventValue(ctx, self), direction = "client->server", player = eventValue(ctx, ctx.player), args = packedValues(args), argsCount = args.n, network = false }); local delivered = { n = args.n + 1, [1] = ctx.player }; for i = 1, args.n do delivered[i + 1] = args[i] end; labRemote.fire(ctx, self, "OnServerEvent", delivered) end)
        method(class, "FireClient", function(self, player, ...) local ctx = contextOf(self); local args = table.pack(...); player = unwrapValue(player); emit(ctx, "remote.fireClient", { remote = labelInstance(self), instance = eventValue(ctx, self), direction = "server->client", player = eventValue(ctx, player), args = packedValues(args), argsCount = args.n, network = false }); if player == ctx.player then labRemote.fire(ctx, self, "OnClientEvent", args) end end)
        method(class, "FireAllClients", function(self, ...) local ctx = contextOf(self); local args = table.pack(...); emit(ctx, "remote.fireAllClients", { remote = labelInstance(self), instance = eventValue(ctx, self), direction = "server->all-clients", args = packedValues(args), argsCount = args.n, network = false }); labRemote.fire(ctx, self, "OnClientEvent", args) end)
    end
    for _, name in ipairs({ "OnServerInvoke", "OnClientInvoke" }) do
        property("RemoteFunction", name, function(self) local ctx = contextOf(self); ctx.callbacks = ctx.callbacks or {}; return ctx.callbacks[self] and ctx.callbacks[self][name] or nil end, function(self, fn) local ctx = contextOf(self); ctx.callbacks = ctx.callbacks or {}; ctx.callbacks[self] = ctx.callbacks[self] or {}; ctx.callbacks[self][name] = fn; emit(ctx, "remote.callback", { remote = labelInstance(self), instance = eventValue(ctx, self), name = name, callback = eventValue(ctx, fn) }); if native.type(fn) == "function" then labRemote.wake(ctx, self, name) end end)
    end
    method("RemoteFunction", "InvokeServer", function(self, ...) local ctx = contextOf(self); local args = table.pack(...); emit(ctx, "remote.invokeServer", { remote = labelInstance(self), instance = eventValue(ctx, self), direction = "client->server", player = eventValue(ctx, ctx.player), args = packedValues(args), argsCount = args.n, network = false }); return labRemote.invoke(ctx, self, "OnServerInvoke", args, ctx.player) end)
    method("RemoteFunction", "InvokeClient", function(self, player, ...) local ctx = contextOf(self); local args = table.pack(...); player = unwrapValue(player); emit(ctx, "remote.invokeClient", { remote = labelInstance(self), instance = eventValue(ctx, self), direction = "server->client", player = eventValue(ctx, player), args = packedValues(args), argsCount = args.n, network = false }); if player ~= ctx.player then error("offline player not found", 2) end; return labRemote.invoke(ctx, self, "OnClientInvoke", args, player) end)

    method("CollectionService", "AddTag", function(self, instance, tag)
        local ctx = contextOf(self); instance = unwrapValue(instance); if native.typeof(instance) ~= "Instance" then error("CollectionService:AddTag expects an Instance", 2) end; if native.type(tag) ~= "string" then error("CollectionService:AddTag expects a string tag", 2) end
        trackInstance(ctx, instance); startTagWatcher(ctx)
        local ok, err = native.pcall(function() instance:AddTag(tag) end)
        if not ok then local tags = v8.collectionTag.localTags(ctx, instance, true); if not table.find(tags, tag) then table.insert(tags, tag) end; v8.collectionTag.fallback(ctx, instance, "AddTag", tag, err) end
    end)
    method("CollectionService", "RemoveTag", function(self, instance, tag)
        local ctx = contextOf(self); instance = unwrapValue(instance); if native.typeof(instance) ~= "Instance" then error("CollectionService:RemoveTag expects an Instance", 2) end; if native.type(tag) ~= "string" then error("CollectionService:RemoveTag expects a string tag", 2) end
        trackInstance(ctx, instance); startTagWatcher(ctx)
        local tags = v8.collectionTag.localTags(ctx, instance); local index = tags and table.find(tags, tag)
        local nativeHad = not index and v8.collectionTag.has(ctx, instance, tag)
        local ok, err = native.pcall(function() instance:RemoveTag(tag) end)
        if index then table.remove(tags, index) end
        if not ok and index then v8.collectionTag.fallback(ctx, instance, "RemoveTag", tag, err)
        elseif not ok and nativeHad then error(err, 2) end
    end)
    method("CollectionService", "HasTag", function(self, instance, tag)
        local ctx = contextOf(self); instance = unwrapValue(instance); if native.typeof(instance) ~= "Instance" then error("CollectionService:HasTag expects an Instance", 2) end; if native.type(tag) ~= "string" then error("CollectionService:HasTag expects a string tag", 2) end
        return v8.collectionTag.has(ctx, instance, tag)
    end)
    method("CollectionService", "GetTags", function(self, instance)
        local ctx = contextOf(self); instance = unwrapValue(instance); if native.typeof(instance) ~= "Instance" then error("CollectionService:GetTags expects an Instance", 2) end
        return v8.collectionTag.list(ctx, instance)
    end)
    method("CollectionService", "GetTagged", function(self, tag)
        if native.type(tag) ~= "string" then error("CollectionService:GetTagged expects a string tag", 2) end
        return v8.collectionTag.tagged(contextOf(self), tag)
    end)
    method("CollectionService", "GetCollection", function(self, tag)
        if native.type(tag) ~= "string" then error("CollectionService:GetCollection expects a string tag", 2) end
        return v8.collectionTag.tagged(contextOf(self), tag)
    end)
    method("CollectionService", "GetAllTags", function(self)
        local ctx = contextOf(self); local out, seen = {}, {}; for _, inst in ipairs(collectionInstances(ctx)) do for _, tag in ipairs(v8.collectionTag.list(ctx, inst)) do if not seen[tag] then seen[tag] = true; table.insert(out, tag) end end end; table.sort(out); return out
    end)
    method("CollectionService", "GetInstanceAddedSignal", function(self, tag) return signalFor(self, "tagAdded:" .. tag) end)
    method("CollectionService", "GetInstanceRemovedSignal", function(self, tag) return signalFor(self, "tagRemoved:" .. tag) end)
    for _, name in ipairs({ "ItemAdded", "ItemRemoved" }) do property("CollectionService", name, function(self) return signalFor(self, name) end) end
    method("Debris", "AddItem", function(self, item, lifetime)
        local ctx = contextOf(self); if native.typeof(item) ~= "Instance" then error("Debris:AddItem expects an Instance", 2) end
        local thread = hostTask.delay(lifetime or 10, function() if not ctx.stopped then item:Destroy() end end); table.insert(ctx.threads, thread)
    end)
    for _, class in ipairs({ "DataStoreIncrementOptions", "DataStoreSetOptions" }) do
        method(class, "SetMetadata", function(self, attributes)
            if native.type(attributes) ~= "table" then error("SetMetadata expects a dictionary", 2) end
            local ctx = contextOf(self); ctx.datastoreMetadata = ctx.datastoreMetadata or setmetatable({}, { __mode = "k" }); ctx.datastoreMetadata[self] = copyTable(attributes)
            emit(ctx, "datastore.metadata", { class = self.ClassName, method = "SetMetadata", attributes = attributes, offline = true })
        end)
        method(class, "GetMetadata", function(self)
            local ctx = contextOf(self); local value = ctx.datastoreMetadata and ctx.datastoreMetadata[self]; return value and copyTable(value) or {}
        end)
    end
    method("DataStoreService", "GetDataStore", function(self, name, scope) return dataStore(contextOf(self), name, scope) end)
    method("DataStoreService", "GetGlobalDataStore", function(self) return dataStore(contextOf(self), "global", "global") end)
    method("DataStoreService", "GetOrderedDataStore", function(self, name, scope) return dataStore(contextOf(self), name, scope) end)
    method("TeleportService", "Teleport", function(self) unsupported(contextOf(self), "TeleportService:Teleport", "offline; no Roblox teleport") end)
    method("MarketplaceService", "UserOwnsGamePassAsync", function(self, userId, passId) emit(contextOf(self), "marketplace.ownership", { userId = userId, passId = passId, offline = true }); return false end)
    method("MarketplaceService", "PlayerOwnsAsset", function(self, player, assetId) emit(contextOf(self), "marketplace.ownership", { player = labelInstance(player), assetId = assetId, offline = true }); return false end)
    method("MarketplaceService", "GetProductInfo", function(self, assetId, infoType)
        local ctx = contextOf(self); hostTask.wait(0.01)
        emit(ctx, "marketplace.product", { assetId = assetId, offline = true, simulatedLatencyMs = 10 })
        return { AssetId = assetId, Name = "Offline Asset " .. tostring(assetId), Description = "", PriceInRobux = 0, ProductId = assetId, Creator = { Name = "Offline" }, AssetTypeId = 0, IsForSale = false, IsPublicDomain = false, ProductType = infoType and infoType.Name or "Asset" }
    end)
    method("MarketplaceService", "GetDeveloperProductsAsync", function(self) return { GetCurrentPage = function() return {} end } end)
    method("MarketplaceService", "PromptPurchase", function(self, player, assetId) emit(contextOf(self), "marketplace.prompt", { player = labelInstance(player), assetId = assetId, network = false }) end)
    method("MarketplaceService", "PromptGamePassPurchase", function(self, player, passId) emit(contextOf(self), "marketplace.prompt", { player = labelInstance(player), passId = passId, network = false }) end)
    method("MarketplaceService", "PromptProductPurchase", function(self, player, productId) emit(contextOf(self), "marketplace.prompt", { player = labelInstance(player), productId = productId, network = false }) end)
    method("BadgeService", "UserHasBadgeAsync", function(self, userId, badgeId) emit(contextOf(self), "badge.lookup", { userId = userId, badgeId = badgeId, offline = true }); return false end)
    method("BadgeService", "AwardBadge", function(self, userId, badgeId) emit(contextOf(self), "badge.award", { userId = userId, badgeId = badgeId, offline = true }); return false end)
    method("BadgeService", "GetBadgeInfoAsync", function(self, badgeId) return { Name = "Offline Badge " .. tostring(badgeId), Description = "", IconImageId = 0, IsEnabled = false } end)
    method("GroupService", "GetGroupInfoAsync", function(self, groupId) return { Id = groupId, Name = "Offline Group", Description = "", Owner = { Name = "Offline", Id = 0 }, MemberCount = 0 } end)
    method("GroupService", "GetGroupsAsync", function(self, userId) return {} end)
    method("Teams", "GetTeams", function(self) local out = {}; for _, item in ipairs(self:GetChildren()) do if item:IsA("Team") then table.insert(out, item) end end; return out end)
    method("Chat", "Chat", function(self, part, message, color) emit(contextOf(self), "chat.message", { part = labelInstance(part), message = message, color = safeValue(color), network = false }) end)
    method("Chat", "CanUserChatAsync", function(self, userId) return true end)
    method("Chat", "FilterStringAsync", function(self, text, playerFrom, playerTo) emit(contextOf(self), "chat.filter", { text = text, playerFrom = playerFrom, playerTo = playerTo, offline = true, filtering = false }); return text end)
    method("Chat", "FilterStringForBroadcast", function(self, text, playerFrom) emit(contextOf(self), "chat.filter", { text = text, playerFrom = playerFrom, offline = true, filtering = false }); return text end)

    emulatedPropertySetters["Camera.ViewportSize"] = function(self, value) self.ViewportSize = value end
    method("Camera", "WorldToViewportPoint", function(self, world) return cameraProject(self, world) end)
    method("Camera", "WorldToScreenPoint", function(self, world) return cameraProject(self, world) end)
    method("Camera", "ScreenPointToRay", function(self, x, y, depth) return cameraRay(self, x, y, depth) end)
    method("Camera", "ViewportPointToRay", function(self, x, y, depth) return cameraRay(self, x, y, depth) end)
    method("Camera", "GetRenderCFrame", function(self) return self.CFrame end)
    method("Camera", "ScreenToViewportPoint", function(self, point) return roblox.Vector2.new(point.X, point.Y) end)
    method("Camera", "ViewportPointToScreenPoint", function(self, point) return roblox.Vector2.new(point.X, point.Y) end)

    method("Model", "GetPivot", function(self) return modelPivot(self) end)
    method("Model", "GetBoundingBox", function(self) return modelBounds(self) end)
    method("Model", "GetExtentsSize", function(self) local _, size = modelBounds(self); return size end)
    method("Model", "GetScale", function(self) local ok, value = nativeProperty(self, "Scale"); return ok and value or 1 end)
    method("Model", "GetPrimaryPartCFrame", function(self) return modelPivot(self) end)
    method("Model", "PivotTo", function(self, cf)
        local old = modelPivot(self); local delta = cf * old:Inverse()
        for _, part in ipairs(modelParts(self)) do part.CFrame = delta * part.CFrame end
        native.pcall(function() self.WorldPivot = cf end)
    end)
    method("Model", "ScaleTo", function(self, scale)
        if native.type(scale) ~= "number" or scale <= 0 then error("ScaleTo expects a positive number", 2) end
        local old = self:GetScale(); local factor = scale / old; local pivot = modelPivot(self)
        for _, part in ipairs(modelParts(self)) do local relative = pivot:Inverse() * part.CFrame; part.Size = part.Size * factor; part.CFrame = pivot * roblox.CFrame.new(relative.Position * factor) * relative.Rotation end
        native.pcall(function() self.Scale = scale end)
    end)
    method("BasePart", "GetPivot", function(self) return self.CFrame end)
    method("BasePart", "PivotTo", function(self, cf) self.CFrame = cf end)
    method("BasePart", "GetTouchingParts", function(self) local out = {}; for part in native.pairs(contextOf(self).touches[self] or {}) do table.insert(out, part) end; return out end)
    method("BasePart", "GetMass", function(self) local ok, mass = nativeProperty(self, "AssemblyMass"); if ok and mass then return mass end; return self.Size.X * self.Size.Y * self.Size.Z * 0.7 end)
    method("BasePart", "GetVelocityAtPoint", function(self, point)
        local ok, linear = nativeProperty(self, "AssemblyLinearVelocity"); local ok2, angular = nativeProperty(self, "AssemblyAngularVelocity")
        linear = ok and linear or roblox.Vector3.zero; angular = ok2 and angular or roblox.Vector3.zero
        return linear + angular:Cross(point - self.CFrame.Position)
    end)
    method("BasePart", "GetConnectedParts", function(self)
        local out, seen = {}, {}; local root = self.Parent or self
        for _, joint in ipairs(root:GetDescendants()) do
            if joint:IsA("JointInstance") or joint.ClassName == "WeldConstraint" then
                local okA, a = nativeProperty(joint, "Part0"); local okB, b = nativeProperty(joint, "Part1")
                if okA and okB then local other = a == self and b or b == self and a or nil; if other and not seen[other] then seen[other] = true; table.insert(out, other) end end
            end
        end
        return out
    end)
    method("BasePart", "GetNetworkOwner", function(self) unsupported(contextOf(self), "BasePart:GetNetworkOwner", "no network ownership in offline mode") end)
    method("BasePart", "SetNetworkOwner", function(self) unsupported(contextOf(self), "BasePart:SetNetworkOwner", "no network ownership in offline mode") end)
    for _, name in ipairs({ "Touched", "TouchEnded" }) do property("BasePart", name, function(self) return signalFor(self, name) end) end

    for _, name in ipairs({ "Died", "MoveToFinished", "StateChanged", "Running", "Jumping", "HealthChanged", "Climbing", "Swimming", "FallingDown", "Seated", "Strafing" }) do property("Humanoid", name, function(self) return signalFor(self, name) end) end
    method("Humanoid", "GetState", function(self) local ctx = contextOf(self); ctx.humanoidStates = ctx.humanoidStates or {}; return ctx.humanoidStates[self] or roblox.Enum.HumanoidStateType.Running end)
    method("Humanoid", "GetStateEnabled", function(self, state) local ctx = contextOf(self); ctx.humanoidEnabled = ctx.humanoidEnabled or {}; return not (ctx.humanoidEnabled[self] and ctx.humanoidEnabled[self][state] == false) end)
    method("Humanoid", "SetStateEnabled", function(self, state, enabled) local ctx = contextOf(self); ctx.humanoidEnabled = ctx.humanoidEnabled or {}; ctx.humanoidEnabled[self] = ctx.humanoidEnabled[self] or {}; ctx.humanoidEnabled[self][state] = enabled == true end)
    method("Humanoid", "ChangeState", function(self, state) local ctx = contextOf(self); ctx.humanoidStates = ctx.humanoidStates or {}; local old = ctx.humanoidStates[self] or roblox.Enum.HumanoidStateType.Running; ctx.humanoidStates[self] = state; fireSignal(signalFor(self, "StateChanged"), old, state) end)
    method("Humanoid", "TakeDamage", function(self, damage)
        local old = self.Health; self.Health = math.max(0, old - math.max(damage, 0)); fireSignal(signalFor(self, "HealthChanged"), self.Health)
        if self.Health == 0 and old > 0 then fireSignal(signalFor(self, "Died")); self:ChangeState(roblox.Enum.HumanoidStateType.Dead) end
    end)
    method("Humanoid", "MoveTo", function(self, point, part) self.WalkToPoint = point; self.WalkToPart = part; fireSignal(signalFor(self, "MoveToFinished"), true) end)
    method("Humanoid", "Move", function(self, direction, relative) self.MoveDirection = direction; if direction.Magnitude > 0 then fireSignal(signalFor(self, "Running"), direction.Magnitude) end end)
    method("StarterGui", "SetCore", function(self, key, value) contextOf(self).core[key] = value; emit(contextOf(self), "core.set", { key = key, value = safeValue(value) }) end)
    method("StarterGui", "GetCore", function(self, key) return contextOf(self).core[key] end)
    method("StarterGui", "SetCoreGuiEnabled", function(self, kind, enabled) contextOf(self).coreGui[kind] = enabled == true end)
    method("StarterGui", "GetCoreGuiEnabled", function(self, kind) return contextOf(self).coreGui[kind] ~= false end)
    method("ContentProvider", "PreloadAsync", function(self, assets, callback)
        if native.type(assets) ~= "table" then assets = { assets } end
        for _, asset in ipairs(assets) do if native.type(callback) == "function" then callback(asset, roblox.Enum.AssetFetchStatus.Success) end end
        emit(contextOf(self), "content.preload", { count = #assets, offline = true, note = "simulated success; assets not fetched" })
    end)
    local function encodingBuffer(value)
        if native.typeof(value) ~= "buffer" then error("EncodingService expects a buffer", 2) end
        return buffer.tostring(value)
    end
    local function encodingAlgorithm(value)
        if value == roblox.Enum.CompressionAlgorithm.Zstd or native.typeof(value) == "EnumItem" and value.EnumType == roblox.Enum.CompressionAlgorithm and value.Name == "Zstd" then return "zstd" end
        error("EncodingService supports Zstd only in offline mode", 2)
    end
    method("EncodingService", "CompressBuffer", function(self, value, algorithm)
        local format = encodingAlgorithm(algorithm); local raw = encodingBuffer(value); local ok, output = native.pcall(serde.compress, format, raw)
        if not ok then emit(contextOf(self), "crypt.compress.failed", { format = format, inputBytes = #raw, error = safeString(output, 240), scope = "runtime", confidence = "observed" }); error(output, 2) end
        emit(contextOf(self), "crypt.compress", { format = format, bytes = #raw, inputSha256 = sha256(raw), outputBytes = #output, outputSha256 = sha256(output), scope = "runtime", confidence = "observed" }); return buffer.fromstring(output)
    end)
    method("EncodingService", "DecompressBuffer", function(self, value, algorithm)
        local format = encodingAlgorithm(algorithm); local raw = encodingBuffer(value); local ctx = contextOf(self); local limit = ctx and ctx.options.decodeOutputBytes or 4 * 1024 * 1024
        local magic, detail, declared, info = staticTools.magic(raw); if magic ~= format then error("EncodingService input is not a Zstd frame", 2) end
        local output, reason, status = staticTools.decompress(format, raw, limit, info)
        if not output then emit(ctx, "crypt.decompress.failed", { format = format, inputBytes = #raw, inputSha256 = sha256(raw), error = reason, status = status, scope = "runtime", confidence = "observed" }); error(reason or "Zstd decompression failed", 2) end
        emit(ctx, "crypt.decompress", { format = format, bytes = #raw, inputSha256 = sha256(raw), outputBytes = #output, outputSha256 = sha256(output), scope = "runtime", confidence = "observed" }); return buffer.fromstring(output)
    end)
    method("Lighting", "GetMinutesAfterMidnight", function(self) local h, m = string.match(self.TimeOfDay or "14:00:00", "^(%d+):(%d+)"); return (tonumber(h) or 14) * 60 + (tonumber(m) or 0) end)
    method("Lighting", "SetMinutesAfterMidnight", function(self, minutes) local m = math.floor(minutes % 1440); self.TimeOfDay = string.format("%02d:%02d:00", math.floor(m / 60), m % 60) end)

    for _, name in ipairs({ "InputBegan", "InputEnded", "InputChanged", "WindowFocused", "WindowFocusReleased", "TouchStarted", "TouchEnded", "TouchMoved" }) do property("UserInputService", name, function(self) return signalFor(self, name) end) end
    method("UserInputService", "IsKeyDown", function(self, key) local ctx = contextOf(self); return ctx.input[key] == true end)
    method("UserInputService", "IsMouseButtonPressed", function(self, button) local ctx = contextOf(self); return ctx.input[button] == true end)
    method("UserInputService", "IsGamepadButtonDown", function(self, gamepad, button) local ctx = contextOf(self); return ctx.input[tostring(gamepad) .. ":" .. tostring(button)] == true end)
    method("UserInputService", "GetMouseLocation", function(self) local ctx = contextOf(self); return ctx.input.mouseLocation or roblox.Vector2.zero end)
    method("UserInputService", "GetMouseDelta", function(self) local ctx = contextOf(self); return ctx.input.mouseDelta or roblox.Vector2.zero end)
    method("UserInputService", "GetFocusedTextBox", function(self) return contextOf(self).input.focusedTextBox end)
    method("UserInputService", "GetStringForKeyCode", function(self, key) return key and key.Name or "" end)
    method("UserInputService", "GetKeysPressed", function(self)
        local out = {}; for key, value in native.pairs(contextOf(self).input) do if value == true and native.typeof(key) == "EnumItem" and key.EnumType == roblox.Enum.KeyCode then table.insert(out, { KeyCode = key, UserInputType = roblox.Enum.UserInputType.Keyboard, UserInputState = roblox.Enum.UserInputState.Begin }) end end; return out
    end)
    method("UserInputService", "GetGamepadState", function(self, gamepad) local out = {}; for key, value in native.pairs(contextOf(self).input) do if native.type(key) == "string" and string.sub(key, 1, #tostring(gamepad) + 1) == tostring(gamepad) .. ":" and value == true then table.insert(out, key) end end; return out end)
    method("UserInputService", "IsGamepadConnected", function(self, gamepad) return false end)
    method("UserInputService", "IsModifierKeyDown", function(self, modifier) local ctx = contextOf(self); return ctx.input[modifier] == true end)
    method("UserInputService", "GetPlatform", function(self) return roblox.Enum.Platform.Windows end)
    method("UserInputService", "GetCurrentInputType", function(self) return contextOf(self).input.currentType or roblox.Enum.UserInputType.MouseMovement end)
    method("GuiService", "GetGuiInset", function() return roblox.Vector2.zero, false end)
    method("TextService", "GetTextSize", function(self, text, size, font, frameSize) local width = math.min(#text * (size or 14) * 0.6, frameSize and frameSize.X or math.huge); return roblox.Vector2.new(width, size or 14) end)
    for _, name in ipairs({ "InputBegan", "InputEnded", "InputChanged" }) do property("GuiObject", name, function(self) return signalFor(self, name) end) end

    for _, name in ipairs({ "Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up", "MouseButton2Click", "MouseEnter", "MouseLeave" }) do property("GuiButton", name, function(self) return signalFor(self, name) end) end
    for _, name in ipairs({ "FocusLost", "Focused" }) do property("TextBox", name, function(self) return signalFor(self, name) end) end
    for _, name in ipairs({ "MouseClick", "MouseHoverEnter", "MouseHoverLeave", "RightMouseClick" }) do property("ClickDetector", name, function(self) return signalFor(self, name) end) end
    property("ProximityPrompt", "Triggered", function(self) return signalFor(self, "Triggered") end)
    for _, name in ipairs({ "Button1Down", "Button1Up", "Button2Down", "Button2Up", "Move", "Idle", "WheelForward", "WheelBackward", "KeyDown", "KeyUp" }) do property("Mouse", name, function(self) return signalFor(self, name) end) end
    property("Sound", "Ended", function(self) return signalFor(self, "Ended") end)
    property("Sound", "IsPlaying", function(self) local ok, playing = nativeProperty(self, "Playing"); return ok and playing == true or false end)
    property("Sound", "IsPaused", function(self) local ctx = contextOf(self); return ctx.sounds and ctx.sounds[self] and ctx.sounds[self].paused == true or false end)
    property("Sound", "TimeLength", function(self) local ctx = contextOf(self); return ctx.sounds and ctx.sounds[self] and ctx.sounds[self].length or 0 end)
    method("Sound", "Play", function(self)
        local ctx = contextOf(self); ctx.sounds = ctx.sounds or {}; local state = ctx.sounds[self] or {}; ctx.sounds[self] = state; state.paused = false; state.playing = true
        native.pcall(function() self.Playing = true end); emit(ctx, "sound.play", { sound = labelInstance(self), audio = false })
    end)
    method("Sound", "Pause", function(self) local ctx = contextOf(self); ctx.sounds = ctx.sounds or {}; ctx.sounds[self] = ctx.sounds[self] or {}; ctx.sounds[self].paused = true; ctx.sounds[self].playing = false; native.pcall(function() self.Playing = false end) end)
    method("Sound", "Resume", function(self) self:Play() end)
    method("Sound", "Stop", function(self) local ctx = contextOf(self); ctx.sounds = ctx.sounds or {}; ctx.sounds[self] = ctx.sounds[self] or {}; ctx.sounds[self].paused = false; ctx.sounds[self].playing = false; native.pcall(function() self.Playing = false end); native.pcall(function() self.TimePosition = 0 end); fireSignal(signalFor(self, "Ended")) end)

    for _, name in ipairs({ "Ended", "Stopped", "DidLoop", "KeyframeReached" }) do property("AnimationTrack", name, function(self) return signalFor(self, name) end) end
    property("AnimationTrack", "Animation", function(self) return animationState(self).animation end)
    property("AnimationTrack", "IsPlaying", function(self) return animationState(self).playing end)
    property("AnimationTrack", "TimePosition", function(self) return animationState(self).position end, function(self, value) animationState(self).position = value end)
    property("AnimationTrack", "Length", function(self) return animationState(self).length end)
    property("AnimationTrack", "Speed", function(self) return animationState(self).speed end)
    property("AnimationTrack", "Priority", function(self) return animationState(self).priority end, function(self, value) animationState(self).priority = value end)
    property("AnimationTrack", "WeightCurrent", function(self) return animationState(self).weight end)
    property("AnimationTrack", "WeightTarget", function(self) return animationState(self).targetWeight end)
    property("AnimationTrack", "Looped", function(self) return animationState(self).looped end, function(self, value) animationState(self).looped = value == true end)
    method("AnimationTrack", "Play", function(self, fade, weight, speed) local state = animationState(self); state.playing = true; state.paused = false; state.weight = weight or 1; state.targetWeight = state.weight; state.speed = speed or 1; emit(contextOf(self), "animation.play", { track = labelInstance(self), fade = fade, weight = state.weight, speed = state.speed, rendering = false }) end)
    method("AnimationTrack", "Stop", function(self, fade) local state = animationState(self); state.playing = false; state.position = 0; fireSignal(signalFor(self, "Stopped")); emit(contextOf(self), "animation.stop", { track = labelInstance(self), fade = fade }) end)
    method("AnimationTrack", "AdjustSpeed", function(self, speed) animationState(self).speed = speed end)
    method("AnimationTrack", "AdjustWeight", function(self, weight, fade) local state = animationState(self); state.weight = weight; state.targetWeight = weight end)
    method("AnimationTrack", "AdjustPriority", function(self, priority) animationState(self).priority = priority end)
    method("AnimationTrack", "GetMarkerReachedSignal", function(self, marker) return signalFor(self, "marker:" .. marker) end)
    method("Animator", "LoadAnimation", function(self, animation)
        if native.typeof(animation) ~= "Instance" or not animation:IsA("Animation") then error("Animator:LoadAnimation expects an Animation", 2) end
        local track = roblox.Instance.new("AnimationTrack"); track.Name = animation.Name; track.Parent = self; native.pcall(function() track.Animation = animation end); trackInstance(contextOf(self), track); animationState(track).animation = animation; emit(contextOf(self), "animation.load", { animation = labelInstance(animation), track = labelInstance(track) }); return track
    end)
    method("Humanoid", "LoadAnimation", function(self, animation)
        local animator = self:FindFirstChildOfClass("Animator")
        if not animator then animator = roblox.Instance.new("Animator"); animator.Name = "Animator"; animator.Parent = self; trackInstance(contextOf(self), animator) end
        return animator:LoadAnimation(animation)
    end)
    method("Humanoid", "GetPlayingAnimationTracks", function(self) local out = {}; for _, track in ipairs(self:GetDescendants()) do if track:IsA("AnimationTrack") and animationState(track).playing then table.insert(out, track) end end; return out end)

    property("Path", "Status", function(self) local state = contextOf(self).paths[self]; return state and state.status or enumValue("PathStatus", "NoPath") end)
    property("Path", "Blocked", function(self) return signalFor(self, "Blocked") end)
    method("Path", "ComputeAsync", function(self, start, finish) computePath(self, start, finish) end)
    method("Path", "GetWaypoints", function(self) local state = contextOf(self).paths[self]; return state and state.waypoints or {} end)
    method("Path", "CheckOcclusionAsync", function(self, index) local state = contextOf(self).paths[self]; if not state or not state.waypoints[index] or not state.waypoints[index + 1] then return 0 end; return pathBlocked(contextOf(self), state.waypoints[index].Position, state.waypoints[index + 1].Position) and 1 or 0 end)
    method("PathfindingService", "CreatePath", function(self, options) local path = roblox.Instance.new("Path"); trackInstance(contextOf(self), path); contextOf(self).paths[path] = { waypoints = {}, status = enumValue("PathStatus", "NoPath"), options = options or {} }; return path end)
    method("PathfindingService", "FindPathAsync", function(self, start, finish) local path = self:CreatePath(); path:ComputeAsync(start, finish); return path end)

    property("Path2D", "ControlPointChanged", function(self) return signalFor(self, "ControlPointChanged") end)
    property("Path2D", "SelectedControlPoint", function(self) return labPath2D.state(self).selected end, function(self, value) local state = labPath2D.state(self); if native.type(value) ~= "number" then error("SelectedControlPoint expects a number", 2) end; state.selected = math.clamp(math.floor(value), 1, math.max(1, #state.points)) end)
    property("Path2D", "SelectedControlPointData", function(self) local state = labPath2D.state(self); return state.points[state.selected] or labPath2D.point() end)
    method("Path2D", "SetControlPoints", function(self, points) labPath2D.set(self, points) end)
    method("Path2D", "GetControlPoints", function(self) local out = {}; for _, point in ipairs(labPath2D.state(self).points) do table.insert(out, point) end; return out end)
    method("Path2D", "GetControlPoint", function(self, index) local state = labPath2D.state(self); if native.type(index) ~= "number" or index < 1 or index > #state.points or index % 1 ~= 0 then error("Path2D control point index is out of range", 2) end; return state.points[index] end)
    method("Path2D", "GetControlPointCount", function(self) return #labPath2D.state(self).points end)
    method("Path2D", "GetMaxControlPoints", function(self) return 100 end)
    method("Path2D", "GetBoundingRect", function(self) return labPath2D.bounds(self) end)
    method("Path2D", "InsertControlPoint", function(self, index, point) local state = labPath2D.state(self); if native.type(index) ~= "number" or index % 1 ~= 0 or index < 1 or index > #state.points + 1 or #state.points >= 100 then error("Path2D control point index is out of range", 2) end; table.insert(state.points, index, labPath2D.validate(point)); state.dirty = true; fireSignal(signalFor(self, "ControlPointChanged")) end)
    method("Path2D", "UpdateControlPoint", function(self, index, point) local state = labPath2D.state(self); if native.type(index) ~= "number" or index % 1 ~= 0 or index < 1 or index > #state.points then error("Path2D control point index is out of range", 2) end; state.points[index] = labPath2D.validate(point); state.dirty = true; fireSignal(signalFor(self, "ControlPointChanged")) end)
    method("Path2D", "RemoveControlPoint", function(self, index) local state = labPath2D.state(self); if native.type(index) ~= "number" or index % 1 ~= 0 or index < 1 or index > #state.points then error("Path2D control point index is out of range", 2) end; table.remove(state.points, index); state.dirty = true; state.selected = math.clamp(state.selected, 1, math.max(1, #state.points)); fireSignal(signalFor(self, "ControlPointChanged")) end)
    method("Path2D", "GetLength", function(self) local _, length = labPath2D.table(self); return length end)
    method("Path2D", "GetPositionOnCurve", function(self, t) return labPath2D.position(self, t) end)
    method("Path2D", "GetTangentOnCurve", function(self, t) return labPath2D.tangent(self, t) end)
    method("Path2D", "GetPositionOnCurveArcLength", function(self, t) return labPath2D.position(self, labPath2D.arc(self, t)) end)
    method("Path2D", "GetTangentOnCurveArcLength", function(self, t) return labPath2D.tangent(self, labPath2D.arc(self, t)) end)

    property("Tween", "Completed", function(self) return signalFor(self, "Completed") end)
    method("Tween", "Play", function(self) playTween(self) end)
    method("Tween", "Pause", function(self) local state = contextOf(self).tweens[self]; if state then state.paused = true; state.playing = false; setTweenState(self, state, "Paused") end end)
    method("Tween", "Cancel", function(self) local state = contextOf(self).tweens[self]; if state then state.cancelled = true; state.playing = false; setTweenState(self, state, "Cancelled"); fireSignal(signalFor(self, "Completed"), enumValue("PlaybackState", "Cancelled")) end end)
    method("TweenService", "Create", function(self, instance, info, properties)
        if native.typeof(instance) ~= "Instance" then error("TweenService:Create expects an Instance", 2) end
        if typeOf(info) ~= "TweenInfo" then error("TweenService:Create expects TweenInfo", 2) end
        local tween = roblox.Instance.new("Tween"); trackInstance(contextOf(self), tween); tween.Instance = instance; tweenState(tween, instance, info, properties); return tween
    end)
    method("TweenService", "GetValue", function(self, alpha, style, direction) return easing(alpha, style, direction) end)

    method("Workspace", "Raycast", function(self, origin, direction, params)
        local best = nil
        for _, inst in ipairs(self:GetDescendants()) do
            if inst:IsA("BasePart") and filterAllows(inst, params) then
                local ok, cf = nativeProperty(inst, "CFrame"); local ok2, size = nativeProperty(inst, "Size")
                if ok and ok2 and cf and size then
                    local hit = rayBox(origin, direction, cf, size)
                    if hit and (not best or hit.t < best.t) then best = hit; best.Instance = inst; best.Material = inst.Material; best.Position = hit.point; best.Normal = hit.normal; best.Distance = direction.Magnitude * hit.t end
                end
            end
        end
        if best then return tagged(best, "RaycastResult") end
        return nil
    end)
    method("Workspace", "GetPartBoundsInBox", function(self, cf, size, params)
        local out = {}; for _, inst in ipairs(self:GetDescendants()) do if inst:IsA("BasePart") and filterAllows(inst, params) then local ok, pos = nativeProperty(inst, "Position"); if not ok or not pos then pos = inst.CFrame.Position end; local delta = cf:PointToObjectSpace(pos); if math.abs(delta.X) <= size.X / 2 and math.abs(delta.Y) <= size.Y / 2 and math.abs(delta.Z) <= size.Z / 2 then table.insert(out, inst) end end end; return out
    end)
    method("Workspace", "GetPartBoundsInRadius", function(self, position, radius, params)
        local out = {}
        for _, inst in ipairs(self:GetDescendants()) do
            if inst:IsA("BasePart") and filterAllows(inst, params) then
                local ok, pos = nativeProperty(inst, "Position")
                if not ok or not pos then pos = inst.CFrame.Position end
                if (pos - position).Magnitude <= radius then table.insert(out, inst) end
            end
        end
        return out
    end)
end

local function reference()
    local environments = {
        { name = "Lune", entry = "T_W-bot/main.luau", strongest = "AST, source capture, executor API registry", adopted = "static call graph, source hashes, dynamic-load journal", relation = "shared engine" },
        { name = "Revea", entry = "T_W-bot/main.luau", strongest = "shared engine with version=1", adopted = "shared implementation deduplicated; not a separate engine", relation = "shared engine" },
        { name = "Aspect", entry = "T_W-bot/mods/aspect.luau", strongest = "broad Roblox/executor surface and reflection", adopted = "camera, input, collection, connection and executor aliases", relation = "standalone" },
        { name = "Aspect-Native", entry = "T_W-bot/mods/aspect_native.luau", strongest = "native-style API surface and executor aliases", adopted = "native datatypes plus explicit unsupported boundaries", relation = "shared with Pengue" },
        { name = "6VDumper", entry = "T_W-bot/main.luau", strongest = "output variable rename over shared engine", adopted = "origin/source labels and stable event IDs", relation = "shared engine" },
        { name = "T_W / 6vms", entry = "T_W-bot/main.luau", strongest = "shared service/instance hooks", adopted = "instance tracking and local service behavior", relation = "shared engine" },
        { name = "UnveilR", entry = "T_W-bot/main.luau", strongest = "shared engine version=1", adopted = "explicit distinction between registered label and implementation", relation = "shared engine" },
        { name = "25ms", entry = "T_W-bot/main.luau", strongest = "shared engine version=1", adopted = "bounded event journal and source capture", relation = "shared engine" },
        { name = "45ms", entry = "T_W-bot/45ms.luau", strongest = "loop repetition detection and proxy serialization", adopted = "static loop/repeated-call, concatenation/number heuristics and bounded recursive decode", relation = "standalone" },
        { name = "Kolenv", entry = "T_W-bot/Kolenv/Kolenv.lua", strongest = "call graph, string references and runtime statistics", adopted = "qualified calls, lookups, risk indicators and event metrics", relation = "standalone" },
        { name = "Mimic", entry = "T_W-bot/Mimic/main.luau", strongest = "modular proxy, constructors, events and serialization", adopted = "signal/connection semantics and serialization boundaries", relation = "shared modules with Mimic2" },
        { name = "Mimic2", entry = "T_W-bot/Mimic2/main.luau", strongest = "expanded sandbox globals/spoofs, task and codegen", adopted = "per-script task origin and explicit spoof limitations", relation = "shared modules with Mimic" },
        { name = "Old-45ms", entry = "T_W-bot/45ms.luau (archive says byte-identical)", strongest = "same 45ms implementation", adopted = "deduplicated; not counted as a separate engine", relation = "identical alias" },
        { name = "FlameCoderV3", entry = "T_W-bot/FlamecoderV3/flamecoder.lua", strongest = "broad executor aliases and control-flow instrumentation", adopted = "bit aliases, compression, console and input families", relation = "standalone" },
        { name = "Pengue", entry = "T_W-bot/mods/aspect_native.luau", strongest = "same implementation as Aspect-Native", adopted = "deduplicated; not counted as a separate engine", relation = "shared with Aspect-Native" },
        { name = "Polyester", entry = "T_W-bot/Polyester/run.lua + EMJKaQ.lua", strongest = "function-call logging and event enhancement", adopted = "api.call journal and callback/connection state", relation = "standalone" },
        { name = "Old-Larry", entry = "T_W-bot/Old-larry/larry.lua", strongest = "bounded output, call graph and string references", adopted = "journal cap and static URL/asset/lookup extraction", relation = "standalone" },
        { name = "Larry-v2", entry = "T_W-bot/Larry-v2/larry old src/dumper.luau", strongest = "VM indicators and structured statistics", adopted = "Luraph/Ironbrew identifier indicators, explicitly non-verifying", relation = "standalone" },
        { name = "Zala", entry = "T_W-bot/zala-src-main/dumper.lua", strongest = "bounded tracing and callback instrumentation", adopted = "origin/line journal and event limits", relation = "standalone" },
    }
    return { archive = "T_W_All_Environments_PlainTXT_25MB.txt", archiveBytes = 24651495, markers = 111, registered = 19, environments = environments, supporting = { "Dex-Bot/25ms, 6vms, Aspect and generated prelude", "Dex-Bot/Luraph-Environment v14.7/v15.1/v15.2 (static indicators only)", "Dex-Bot/Threaded-UnveilR-v3 (API names, not a separate registered engine)", "oxygen.env.txt (supporting source, not a separate registered engine)", "six formatted JSON databases; API/enum reflection and dictionary references" }, sourceExecuted = false, mergeReference = { file = "estp_lune.txt", sha256 = "93200325f3696246dd723e895c28aca5af0f0222abfdc0b9625e5814192bb047", sourceExecuted = false, note = "Static inspection only; unsafe network/execute and hack code were not run or adopted." }, note = "Reference source was inspected statically. Placeholders were not copied as working features. No Roblox/Delta parity or anti-tamper guarantee." }
end

local API_CATALOG_B64 = [=[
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
j5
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
DJ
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
]=]
local apiCatalogCache
local function apiCatalog(className)
    if not apiCatalogCache then
        local encoded = string.gsub(API_CATALOG_B64, "%s+", "")
        local raw = serde.decompress("brotli", base64Decode(encoded))
        apiCatalogCache = {}
        for line in string.gmatch(raw, "[^\n]+") do
            local fields = {}; for field in string.gmatch(line .. "|", "([^|]*)|") do table.insert(fields, field) end
            local entry = { name = fields[1], superclass = fields[2] ~= "" and fields[2] or nil, functions = {}, events = {}, callbacks = {} }
            for index, key in ipairs({ "functions", "events", "callbacks" }) do
                for member in string.gmatch((fields[index + 2] or "") .. ",", "([^,]*),") do if member ~= "" then table.insert(entry[key], member) end end
            end
            apiCatalogCache[entry.name] = entry
        end
    end
    local explicitUnsupported = { ["TeleportService.Teleport"] = true, ["BasePart.GetNetworkOwner"] = true, ["BasePart.SetNetworkOwner"] = true }
    local function status(owner, name, kind, instance)
        local key = owner .. "." .. name
        if explicitUnsupported[key] then return "unsupported" end
        if (kind == "Function" and emulatedMethods[key]) or (kind ~= "Function" and emulatedProperties[key]) then return "emulated" end
        if owner == "Object" and ((kind == "Function" and emulatedMethods["Instance." .. name]) or (kind ~= "Function" and emulatedProperties["Instance." .. name])) then return "emulated" end
        if instance then local ok, value = native.pcall(function() return instance[name] end); if ok and value ~= nil then return native.type(value) == "function" and "native" or "native-property" end end
        return "catalog-only"
    end
    local names = sortedKeys(apiCatalogCache)
    if not className then
        local classes = {}; local totals = { functions = 0, events = 0, callbacks = 0 }
        for _, name in ipairs(names) do local c = apiCatalogCache[name]; totals.functions += #c.functions; totals.events += #c.events; totals.callbacks += #c.callbacks; table.insert(classes, { name = name, superclass = c.superclass, functions = #c.functions, events = #c.events, callbacks = #c.callbacks }) end
        return { source = "T_W-bot/core/io/apidump.json", archiveVersion = 1, archiveEnums = 611, classes = classes, classCount = #classes, totals = totals, note = "Archived names only; use --api Class for inherited members and native/emulated/catalog-only status. Properties are available via --reflection." }
    end
    local entry = apiCatalogCache[className]
    if not entry then error("API catalog class not found: " .. className, 2) end
    local chain, members = {}, {}; local current = entry; local seen = {}; local instanceOK, instance = native.pcall(function() return roblox.Instance.new(className) end); if not instanceOK then instance = nil end
    while current and not seen[current.name] do
        seen[current.name] = true; table.insert(chain, current.name)
        for _, group in ipairs({ { "functions", "Function" }, { "events", "Event" }, { "callbacks", "Callback" } }) do
            for _, name in ipairs(current[group[1]]) do table.insert(members, { name = name, kind = group[2], owner = current.name, status = status(current.name, name, group[2], instance) }) end
        end
        current = current.superclass and apiCatalogCache[current.superclass] or nil
    end
    if instance then native.pcall(function() instance:Destroy() end) end
    table.sort(members, function(a, b) return a.name < b.name or a.name == b.name and a.kind < b.kind end)
    return { source = "T_W-bot/core/io/apidump.json", archiveVersion = 1, class = className, superclassChain = chain, members = members, memberCount = #members, note = "catalog-only means the archive names it but this offline runtime does not implement it; native status is observed only when Lune can instantiate the class." }
end

local function inventory()
    local nativeTypes = {}
    for _, name in ipairs({ "Vector2", "Vector3", "Vector2int16", "Vector3int16", "CFrame", "Color3", "UDim", "UDim2", "Rect", "NumberRange", "NumberSequence", "NumberSequenceKeypoint", "ColorSequence", "ColorSequenceKeypoint", "BrickColor", "Ray", "Region3", "Region3int16", "Axes", "Faces", "PhysicalProperties", "Font", "Content", "UniqueId", "Enum" }) do if roblox[name] then table.insert(nativeTypes, name) end end
    local emulated = { "Instance.new", "Instance.fromExisting (shim)", "WaitForChild", "GetPropertyChangedSignal", "GetAttributeChangedSignal", "BindableEvent", "BindableFunction", "RemoteEvent (local loopback)", "RemoteFunction (local loopback)", "RunService frames and bindings", "Players R6 local player, lookups and Mouse", "HttpService JSON/GUID/offline HTTP", "game:HttpGet/HttpPost offline", "TweenService basic tween", "Workspace raycast/bounds (AABB)", "CollectionService tags and tag signals (polling)", "Camera projection/rays (perspective math)", "Model pivot/bounds/scale (AABB)", "BasePart pivot/touch/velocity (simulated)", "Humanoid damage/state/move (simulated)", "StarterGui core state", "ContentProvider preload (simulated success)", "Lighting time helpers", "Debris.AddItem", "DataStoreService in-memory", "UserInputService state/events and executor input aliases", "GuiService.GetGuiInset", "TextService.GetTextSize (approximate)", "GuiObject InputBegan/InputEnded/InputChanged (headless signals)", "EncodingService Zstd buffer compression/decompression (bounded)", "Random (PCG32 XSH-RR)", "Enum compatibility identities and native closure names (--anti-tamper)", "Path2DControlPoint and Path2D cubic sampling (128 samples per segment)", "utf8 NFC/NFD and common grapheme rules (Unicode 15.1)", "TweenInfo", "RaycastParams", "OverlapParams", "DateTime", "Drawing headless", "virtual filesystem", "offline HTTP fixtures", "base64/hex/hash/HMAC/LZ4/Zstd/Gzip/Brotli/Zlib", "loadstring source-only", "require ModuleScript/preloaded paths", "getgenv/getrenv/getreg (safe tables)", "getinstances/getnilinstances/getgc (tracked only)", "filtergc (known tracked functions/tables only)", "getactors (tracked local enumeration)", "getinfo (stack levels and option filtering)", "getconnections/firesignal/disableconnection/enableconnection (emulated signals only)", "getscriptclosure/getscriptbytecode/decompile/dumpstring (local source only)", "gethiddenproperty/sethiddenproperty (native or emulated accessible properties only)", "console/rconsole headless", "getobjects (virtual local model only)", "Delta namespace (local metadata only)", "static call graph, lookups, URLs/assets, loop/repeated-call, aliases, headers, VM/control-flow and protection evidence, risk heuristics", "target-facing instance proxies with audited reads/writes/calls/results", "offline identity profiles and settings()", "Sound/AnimationTrack/Animator state", "Pathfinding direct path and one AABB detour (no navmesh)", "LogService history and ContextActionService action bindings", "Marketplace/Badge/Group/Teams/Chat offline defaults", "archived API catalog: 903 classes, 3150 functions, 1067 events, 18 callbacks", "observed trace reconstruction with captured sources", "full event/value capture without default caps", "durable JSONL journal chunks", "function-entry/return instrumentation (opt-out)", "RemoteEvent/RemoteFunction/UnreliableRemoteEvent payloads and results", "Instance lifecycle and hierarchy events", "Position/CFrame synchronization", "AES-128/192/256 CBC/CTR/GCM with known keys and authentication", "static nested encoding/compression, constant folding, XOR with supplied keys, evidence pipeline and artifact hashes", "static straight-line dispatcher lifting, typed indexed dictionaries/range reversals and readable Luau emission", "deep/cyclic value graph capture", "simulated anti-tamper identity and audited hook dispatch" }
    local unsupported = {}
    for name, meta in native.pairs(WATCH) do if meta.status == "unsupported" then table.insert(unsupported, name) end end
    table.sort(unsupported)
    return { version = VERSION, lune = _VERSION, nativeDatatypes = nativeTypes, emulated = emulated, unsupported = unsupported, limitations = { "No Roblox engine, rendering, physics, networking, or injection", "No native GC/registry/closure/memory introspection", "No anti-tamper evasion guarantee", "Native internal calls are not interceptable; target-facing audited calls are logged", "Some native engine events are not auto-fired", "Physics and native engine timing remain approximate", "Camera and physics are mathematical approximations; input and GUI are headless", "Path2D geometry is approximate and release-specific precision is not guaranteed", "Remote queues and payload size are bounded emulations; no real network rate or loss modeling", "UTF-8 normalization uses Unicode 15.1; grapheme rules cover common clusters, not all Unicode properties", "Watchdog limits wall time, not memory; use an OS sandbox for untrusted code" }, reflectionClasses = #roblox.getReflectionDatabase():GetClassNames(), archiveEnvironments = 19, archiveApi = { classes = 903, functions = 3150, events = 1067, callbacks = 18, enums = 611, note = "catalog names only; enum values are provided by Lune, not all archived enums are embedded" }, implementedMethods = #sortedKeys(emulatedMethods), implementedProperties = #sortedKeys(emulatedProperties) }
end

local function reflection(className)
    local db = roblox.getReflectionDatabase()
    if not className then return { classes = db:GetClassNames(), count = #db:GetClassNames() } end
    local ok, class = native.pcall(function() return db:GetClass(className) end)
    if not ok or not class then error("reflection class not found: " .. className, 2) end
    local properties, chain = {}, {}
    local current = class
    while current do
        table.insert(chain, current.Name)
        for name, prop in native.pairs(current.Properties) do
            local entry = { name = name, datatype = prop.Datatype, owner = current.Name }
            table.insert(properties, entry)
        end
        if not current.Superclass or current.Superclass == "" then break end
        local found, parent = native.pcall(function() return db:GetClass(current.Superclass) end)
        if not found then break end
        current = parent
    end
    table.sort(properties, function(a, b) return a.name < b.name end)
    return { class = className, superclassChain = chain, properties = properties, propertyCount = #properties }
end

local HELP = [[Lune Roblox Lab v10.0.0 — single TXT / offline
Usage: lune run - [command] [options] < lune-roblox-lab.txt
Commands:
  --help                     Show this help
  --version                  Show versions
  --selftest                 Run built-in tests
  --inventory                Show implemented/limited/unsupported APIs
  --reference                Compare all 19 archive environments and adopted features
  --reflection [Class]       List reflection classes or class properties
  --api [Class]              Archived Roblox API catalog and support status
  --scan FILE                Static scan + syntax check (no execution)
  --scan-dir DIR             Scan flat .lua/.luau/.txt directory without execution
  --exclude NAME             Exclude exact filename from directory commands (repeatable)
  --run FILE                 Run target in a supervised child process
  --run-dir DIR              Run and record a flat corpus in supervised children
  --analyze-dir DIR          Run corpus with native logic tracing and capture (recommended)
Options:
  --direct                   Run without watchdog (not recommended)
  --timeout SECONDS          Child wall timeout, default 5 (120 for --analyze-dir), max 180
  --duration SECONDS         Wait after main returns, default 0.25 (0.5 for --analyze-dir)
  --json FILE                Save full JSON report
  --journal DIR              Durable JSONL event chunks (fresh directory); default flush every event
  --journal-batch N         Events per journal chunk; default 1, max 10000; --analyze-dir defaults to 1000
  --journal-mode MODE       full (default) or focused; focused skips repetitive math/string/bit/table/iteration/metatable calls but keeps behavior and errors
  --trace-errors            Record explicit and caught pcall/xpcall errors with native VM context
  --vm-trace                Trace VM instruction arrays, PCs, recent stack values and recognized constants natively
  --follow-output           Capture and execute syntax-valid printed Luau (bounded to 16 candidates)
  --probe-ui               Inventory GUI and synthesize up to four safe-looking connected button clicks
  --artifact-dir DIR        Save captured printed, dynamic and repaired sources by SHA-256
  --output-dir DIR          Corpus reports, journals and sources; default lune-lab-analysis (use a fresh directory)
  --trace                    Print event journal
  --silent                   Suppress target console output (journal still records it)
  --audit                    Audit target-facing instances and calls (default)
  --audit-dedup              Log every call; repeated large strings use value.string references (default)
  --audit-full               Repeat large string values in every event (legacy; slower)
  --native                   Disable audit proxies; use native Lune instances
  --namecall                 Rewrite eligible colon calls for newproxy __namecall method context
  --no-namecall              Disable namecall compatibility (default: auto when newproxy/getnamecallmethod/__namecall is visible)
  --anti-tamper              Opt-in compatibility for known checks; generic simulated identity unless --profile; not a guarantee
  --profile FILE             Offline Roblox identity/executor profile JSON
  --rebuild FILE             Full observed trace reconstruction; reads journal when memory is capped (not decompilation)
  --capture-source           Full source capture (default)
  --no-capture-source        Disable source text capture
  --instrument               Log function entries and returns (default for single files; opt-in for --analyze-dir)
  --no-instrument            Disable function instrumentation (default for --analyze-dir)
  --decode                   Static base64/base32/hex/ASCII85/percent/escapes/string.char and known compression
  --deobfuscate [FILE]       Static logic recovery and readable Luau; with --scan/--scan-dir or as a standalone command; implies --decode
  --repair-headers           Opt in to known malformed watermark/formatter repairs; preserve original and report edits
  --no-repair-headers        Keep malformed headers literally unchanged (default)
  --emit PATH                Write recovered Luau to a .lua/.luau file or directory; implies --deobfuscate; skips unchanged/invalid output
  --logic-max-tokens N       Lifting/folding/formatting token cap, default 200000; dictionaries may still be extracted above it
  --decode-depth N           Recursive decode depth, default 16, range 1-16
  --decode-bytes N           Literal byte limit for decode; 0 = unlimited (default)
  --decode-nodes N           Unique transform node cap per file, default 64, range 1-4096
  --decode-total-bytes N      Total decoded output cap per file, default 16MiB, range 1-64MiB
  --decode-output-bytes N     Single output cap, default 4MiB, range 1-64MiB
  --xor-key HEX              Repeating XOR with 1-256 supplied key bytes; requires --decode; not plaintext proof
  --place FILE               Load a local .rbxl/.rbxlx
  --modules DIR              Preload local modules into ReplicatedStorage.Modules
  --http-fixtures FILE       Offline HTTP fixture JSON
  --server                   Simulate server context
  --max-events N             In-memory event cap; 0 = unlimited (default); without journal/trace, ordinary calls after cap are counted and sampled every 256 events; outputs/dynamic loads/errors and up to 256 special observations retained
  --max-calls N              Audit call cap; aborts at explicit cap; 0 = unlimited (default)
  --max-source N             Source byte cap; 0 = unlimited (default)
  --max-dynamic N            Dynamic load cap; 0 = unlimited (default)
  --max-depth N              Module nesting cap; 0 = unlimited (default)
  --max-instances N          Tracked instance cap; 0 = unlimited (default)
  --max-connections N        Signal connection cap; 0 = unlimited (default)
  --max-waiters N            Signal waiter cap; 0 = unlimited (default)
  --max-value N              Per-string event capture cap; 0 = unlimited (default)
  --max-value-depth N        Event serialization depth cap; 0 = unlimited (default)
  --max-scan N               Per-list static scan cap; 0 = unlimited (default)
  --self FILE                This TXT path (default lune-roblox-lab.txt)
  --lune FILE                Lune executable (default lune)
Notes: Static evidence is distinct from successful transforms, recovered source and runtime observations. --deobfuscate never executes targets: it lifts single-successor integer dispatchers, folds pure constants and extracts typed indexed dictionaries/range reversals. A decoded syntax-valid source is not proof of original/full VM semantics. Zstd frame bounds are checked; gzip/zlib use conservative DEFLATE expansion bounds; standard LZ4 is bounded (checksums not verified); Brotli has no reliable magic and is not auto-decompressed without a safe size. Dynamic sources get a capped static analysis event; no target is executed by --scan/--scan-dir. Path2D uses 128 cubic samples per segment; UTF-8 normalization uses Unicode 15.1; remote queues are offline emulations.
Examples:
  lune run - --selftest < lune-roblox-lab.txt
  lune run - --scan target.lua --decode --json scan.json < lune-roblox-lab.txt
  lune run - --scan-dir ./samples --decode --no-capture-source --json evidence.json < lune-roblox-lab.txt
  lune run - --scan target.lua --deobfuscate --emit recovered.luau --json recovery.json < lune-roblox-lab.txt
  lune run - --deobfuscate target.lua --emit recovered.luau < lune-roblox-lab.txt
  lune run - --run target.lua --journal journal --json report.json < lune-roblox-lab.txt
  lune run - --analyze-dir ./uploads --output-dir ./lune-lab-analysis --timeout 30 < lune-roblox-lab.txt
  lune run - --run target.lua --trace-errors --vm-trace --follow-output --probe-ui --no-instrument < lune-roblox-lab.txt
Notes for analysis: --analyze-dir enables header repair, error/VM tracing, printed following, GUI probes and focused journaling. It excludes estp_lune.txt and T_W_All_Environments_PlainTXT_25MB.txt by default; all target network remains blocked. Printed code is executed explicitly as a follow-up; UI probes are synthetic and not proof of remote execution. VM constants are exposed only when a recognized local layout and seed are available.
PowerShell: Get-Content -Raw .\lune-roblox-lab.txt | lune run - --selftest
]]

local function parseArgs(args)
    local options = { mode = "help", target = nil, json = nil, journal = nil, journalBatch = 1, journalWire = false, journalMode = "full", trace = false, silent = false, audit = true, auditMode = "dedup", namecall = "auto", antiTamper = false, profile = nil, rebuild = nil, captureSource = true, decode = false, deobfuscate = false, repairHeaders = false, emit = nil, logicMaxTokens = 200000, decodeDepth = 16, decodeBytes = 0, decodeNodes = 64, decodeTotalBytes = 16 * 1024 * 1024, decodeOutputBytes = 4 * 1024 * 1024, xorKey = nil, exclude = {}, instrument = true, direct = false, timeout = 5, duration = 0.25, maxEvents = 0, maxCalls = 0, maxSource = 0, maxDynamic = 0, maxDepth = 0, maxInstances = 0, maxConnections = 0, maxWaiters = 0, maxValue = 0, maxValueDepth = 0, maxScan = 0, self = "lune-roblox-lab.txt", lune = "lune", worker = false, server = false, traceErrors = false, vmTrace = false, followOutput = false, artifactDir = nil, outputDir = nil, probeUI = false, analyze = false }
    local i = 1
    if args[1] == "--" then i = 2 end
    while i <= #args do
        local arg = args[i]
        if arg == "--help" or arg == "-h" then options.mode = "help"
        elseif arg == "--version" then options.mode = "version"
        elseif arg == "--selftest" then options.mode = "selftest"
        elseif arg == "--inventory" then options.mode = "inventory"
        elseif arg == "--reference" then options.mode = "reference"
        elseif arg == "--reflection" then options.mode = "reflection"; if args[i + 1] and string.sub(args[i + 1], 1, 2) ~= "--" then options.class = args[i + 1]; i += 1 end
        elseif arg == "--api" then options.mode = "api"; if args[i + 1] and string.sub(args[i + 1], 1, 2) ~= "--" then options.class = args[i + 1]; i += 1 end
        elseif arg == "--scan" or arg == "--scan-dir" or arg == "--run" or arg == "--run-dir" or arg == "--analyze-dir" then
            options.mode = (arg == "--run-dir" or arg == "--analyze-dir") and "run-dir" or string.sub(arg, 3); if arg == "--analyze-dir" then options.analyze = true end
            if not args[i + 1] or string.sub(args[i + 1], 1, 2) == "--" then error(arg .. " requires " .. (string.sub(options.mode, -3) == "dir" and "a directory" or "a file"), 2) end; options.target = args[i + 1]; i += 1
        elseif arg == "--json" or arg == "--journal" or arg == "--self" or arg == "--lune" or arg == "--place" or arg == "--modules" or arg == "--http-fixtures" or arg == "--profile" or arg == "--rebuild" or arg == "--emit" or arg == "--journal-mode" or arg == "--artifact-dir" or arg == "--output-dir" then
            local key = string.gsub(string.sub(arg, 3), "-", "")
            if key == "httpfixtures" then key = "httpFixtures" elseif key == "journalmode" then key = "journalMode" elseif key == "artifactdir" then key = "artifactDir" elseif key == "outputdir" then key = "outputDir" end
            if not args[i + 1] or string.sub(args[i + 1], 1, 2) == "--" then error(arg .. " requires a value", 2) end
            options[key] = args[i + 1]; i += 1
        elseif arg == "--timeout" or arg == "--duration" or arg == "--max-events" or arg == "--max-calls" or arg == "--max-source" or arg == "--max-dynamic" or arg == "--max-depth" or arg == "--max-instances" or arg == "--max-connections" or arg == "--max-waiters" or arg == "--max-value" or arg == "--max-value-depth" or arg == "--max-scan" or arg == "--logic-max-tokens" or arg == "--decode-depth" or arg == "--decode-bytes" or arg == "--decode-nodes" or arg == "--decode-total-bytes" or arg == "--decode-output-bytes" or arg == "--journal-batch" then
            local value = tonumber(args[i + 1]); if not value or value ~= value then error(arg .. " requires a number", 2) end
            local key = string.gsub(string.sub(arg, 3), "-([a-z])", function(c) return string.upper(c) end)
            options[key] = value; if arg == "--timeout" then options.timeoutExplicit = true elseif arg == "--duration" then options.durationExplicit = true end; i += 1
        elseif arg == "--trace" then options.trace = true
        elseif arg == "--trace-errors" then options.traceErrors = true
        elseif arg == "--vm-trace" then options.vmTrace = true
        elseif arg == "--follow-output" then options.followOutput = true
        elseif arg == "--probe-ui" then options.probeUI = true
        elseif arg == "--silent" then options.silent = true
        elseif arg == "--audit" then options.audit = true
        elseif arg == "--audit-dedup" then options.auditMode = "dedup"
        elseif arg == "--audit-full" then options.auditMode = "full"
        elseif arg == "--namecall" then options.namecall = "on"
        elseif arg == "--no-namecall" then options.namecall = "off"
        elseif arg == "--native" then options.audit = false
        elseif arg == "--anti-tamper" then options.antiTamper = true
        elseif arg == "--capture-source" then options.captureSource = true
        elseif arg == "--no-capture-source" then options.captureSource = false
        elseif arg == "--instrument" then options.instrument = true; options.instrumentExplicit = true
        elseif arg == "--no-instrument" then options.instrument = false; options.instrumentExplicit = true
        elseif arg == "--repair-headers" then options.repairHeaders = true
        elseif arg == "--no-repair-headers" then options.repairHeaders = false
        elseif arg == "--decode" then options.decode = true
        elseif arg == "--deobfuscate" then
            options.deobfuscate = true
            if options.mode == "help" and args[i + 1] and string.sub(args[i + 1], 1, 2) ~= "--" then options.mode = "scan"; options.target = args[i + 1]; i += 1 end
        elseif arg == "--exclude" then
            if not args[i + 1] or string.sub(args[i + 1], 1, 2) == "--" then error(arg .. " requires a filename", 2) end
            options.exclude[args[i + 1]] = true; i += 1
        elseif arg == "--xor-key" then
            if not args[i + 1] or string.sub(args[i + 1], 1, 2) == "--" then error(arg .. " requires hexadecimal key bytes", 2) end
            local raw = string.gsub(args[i + 1], "^0[xX]", ""); raw = string.gsub(raw, "[%s:]", "")
            if #raw == 0 or #raw > 512 or #raw % 2 ~= 0 or string.find(raw, "[^0-9a-fA-F]") then error("--xor-key requires 1–256 hexadecimal bytes", 2) end
            options.xorKey = hexDecode(raw); i += 1
        elseif arg == "--direct" then options.direct = true
        elseif arg == "--worker" then options.worker = true
        elseif arg == "--journal-wire" then options.journalWire = true
        elseif arg == "--server" then options.server = true
        else error("unknown argument: " .. arg, 2) end
        i += 1
    end
    if options.journalMode ~= "full" and options.journalMode ~= "focused" then error("--journal-mode requires full or focused", 2) end
    if options.analyze then
        options.repairHeaders = true; options.traceErrors = true; options.vmTrace = true; options.followOutput = true; options.probeUI = true; options.journalMode = "focused"
        if not options.instrumentExplicit then options.instrument = false end
        if not options.timeoutExplicit then options.timeout = 120 end
        if not options.durationExplicit then options.duration = 0.5 end
        if options.maxEvents == 0 then options.maxEvents = 100 end
        if options.journalBatch == 1 then options.journalBatch = 1000 end
    end
    options.timeout = math.clamp(options.timeout, 0.1, 180)
    options.duration = math.clamp(options.duration, 0, 60)
    local function nonnegative(value) return math.floor(math.max(0, value)) end
    options.maxEvents = nonnegative(options.maxEvents); options.maxCalls = nonnegative(options.maxCalls); options.maxSource = nonnegative(options.maxSource); options.maxDynamic = nonnegative(options.maxDynamic); options.maxDepth = nonnegative(options.maxDepth); options.maxInstances = nonnegative(options.maxInstances); options.maxConnections = nonnegative(options.maxConnections); options.maxWaiters = nonnegative(options.maxWaiters); options.maxValue = nonnegative(options.maxValue); options.maxValueDepth = nonnegative(options.maxValueDepth); options.maxScan = nonnegative(options.maxScan); options.decodeBytes = nonnegative(options.decodeBytes)
    options.decodeDepth = math.floor(math.clamp(options.decodeDepth, 1, 16)); options.journalBatch = math.floor(math.clamp(options.journalBatch, 1, 10000)); options.logicMaxTokens = math.floor(math.clamp(options.logicMaxTokens, 1000, 1000000))
    options.decodeNodes = options.decodeNodes > 0 and math.floor(math.clamp(options.decodeNodes, 1, 4096)) or 64
    options.decodeTotalBytes = options.decodeTotalBytes > 0 and math.floor(math.clamp(options.decodeTotalBytes, 1, 64 * 1024 * 1024)) or 16 * 1024 * 1024
    options.decodeOutputBytes = options.decodeOutputBytes > 0 and math.floor(math.clamp(options.decodeOutputBytes, 1, 64 * 1024 * 1024)) or 4 * 1024 * 1024
    if options.emit then options.deobfuscate = true end
    if options.deobfuscate then options.decode = true end
    if options.xorKey and not options.decode then error("--xor-key requires --decode", 2) end
    if options.deobfuscate and options.mode ~= "scan" and options.mode ~= "scan-dir" and options.mode ~= "selftest" then error("--deobfuscate/--emit requires --scan FILE or --scan-dir DIR (or --deobfuscate FILE)", 2) end
    if options.outputDir and options.mode ~= "run-dir" then error("--output-dir requires --run-dir or --analyze-dir", 2) end
    if options.rebuild then options.captureSource = true end
    local function absolute(path)
        if not path then return nil end; path = string.gsub(path, "\\", "/"); if string.sub(path, 1, 1) ~= "/" and not string.match(path, "^[A-Za-z]:") then path = pathJoin(process.cwd, path) end
        local prefix = string.sub(path, 1, 1) == "/" and "/" or ""; local parts = {}
        for part in string.gmatch(path, "[^/]+") do if part == ".." then if #parts > 0 then table.remove(parts) end elseif part ~= "." and part ~= "" then table.insert(parts, part) end end
        return prefix .. table.concat(parts, "/")
    end
    if options.json and (absolute(options.json) == absolute(options.target) or absolute(options.json) == absolute(options.self) or absolute(options.json) == absolute(options.profile) or absolute(options.json) == absolute(options.rebuild) or absolute(options.json) == absolute(options.journal) or absolute(options.json) == absolute(options.emit)) then error("report path must not overwrite input, profile, rebuild, journal, emit or project file", 2) end
    if options.rebuild and (absolute(options.rebuild) == absolute(options.target) or absolute(options.rebuild) == absolute(options.self) or absolute(options.rebuild) == absolute(options.profile) or absolute(options.rebuild) == absolute(options.journal) or absolute(options.rebuild) == absolute(options.emit)) then error("rebuild path must not overwrite input, profile, journal, emit or project file", 2) end
    if options.emit and (absolute(options.emit) == absolute(options.target) or absolute(options.emit) == absolute(options.self) or absolute(options.emit) == absolute(options.profile) or absolute(options.emit) == absolute(options.journal)) then error("emit path must not overwrite input, profile, journal or project file", 2) end
    if options.journal and (absolute(options.journal) == absolute(options.target) or absolute(options.journal) == absolute(options.self) or absolute(options.journal) == absolute(options.profile)) then error("journal must not overwrite input, profile or project file", 2) end
    return options
end

local function reportBase(options, source)
    return { tool = "Lune Roblox Lab", version = VERSION, lune = _VERSION, mode = options.mode, target = options.target, source = source and sourceInfo(source, options.captureSource) or nil, static = source and scanSource(source, options) or nil, events = {}, summary = {}, audit = options.audit ~= false, auditMode = options.auditMode or "dedup", namecall = options.namecall or "auto", antiTamper = options.antiTamper == true, instrumentation = options.instrument ~= false, captureSource = options.captureSource ~= false, journal = options.journal, journalMode = options.journalMode, traceErrors = options.traceErrors == true, vmTrace = options.vmTrace == true, followOutput = options.followOutput == true, probeUI = options.probeUI == true, artifactDir = options.artifactDir, limits = { timeout = options.timeout, duration = options.duration, maxEvents = options.maxEvents, maxCalls = options.maxCalls, maxSource = options.maxSource, maxDynamic = options.maxDynamic, maxDepth = options.maxDepth, maxInstances = options.maxInstances, maxConnections = options.maxConnections, maxWaiters = options.maxWaiters, maxValue = options.maxValue, maxValueDepth = options.maxValueDepth, maxScan = options.maxScan, decodeDepth = options.decodeDepth, decodeBytes = options.decodeBytes, decodeNodes = options.decodeNodes, decodeTotalBytes = options.decodeTotalBytes, decodeOutputBytes = options.decodeOutputBytes, xorKeyBytes = options.xorKey and #options.xorKey or nil, xorKeySha256 = options.xorKey and sha256(options.xorKey) or nil, journalBatch = options.journalBatch } }
end

local function writeReport(options, report)
    if options.json then writeHost(options.json, serde.encode("json", report, true)) end
end

staticTools.ensureHostDir = function(path)
    path = string.gsub(path, "\\", "/")
    if fs.isDir(path) then return end
    if fs.isFile(path) then error("output path is a file: " .. path, 2) end
    local parent = string.match(path, "^(.*)/[^/]+$"); if parent and parent ~= "" and parent ~= path then staticTools.ensureHostDir(parent) end
    fs.writeDir(path)
end

staticTools.emitRecovery = function(options, recovery, target, directory)
    if not options.emit or not recovery then return end
    if not recovery.changed or not recovery.syntax or not recovery.syntax.ok then recovery.emit = { status = "skipped", reason = not recovery.changed and "no recovered source change" or "recovered source did not compile" }; return end
    local value = recovery._source or recovery.source; if native.type(value) ~= "string" then recovery.emit = { status = "skipped", reason = "recovered source not retained" }; return end
    local output = options.emit
    if directory and not fs.isDir(output) and string.match(string.lower(output), "%.luau?$") then error("--emit for --scan-dir must be a directory", 2) end
    if directory or fs.isDir(output) or not string.match(string.lower(output), "%.luau?$") then
        if fs.isFile(output) then error("--emit for --scan-dir must be a directory", 2) end
        staticTools.ensureHostDir(output)
        local name = directory and string.match(target, "([^/\\]+)$") or "recovered.luau"
        if directory then name = string.gsub(name, "%.[Ll][Uu][Aa]$", ""); name = string.gsub(name, "%.[Ll][Uu][Aa][Uu]$", ""); name = string.gsub(name, "%.[Tt][Xx][Tt]$", ""); options._emitNames = options._emitNames or {}; if options._emitNames[string.lower(name)] then name ..= "-" .. string.sub(sha256(target), 1, 8) end; options._emitNames[string.lower(name)] = true; name ..= ".luau" end
        output = pathJoin(options.emit, name)
    else
        local parent = string.match(string.gsub(output, "\\", "/"), "^(.*)/[^/]+$"); if parent and parent ~= "" then staticTools.ensureHostDir(parent) end
    end
    if fs.isFile(output) and fs.isFile(target) and output == target then error("emit output must not overwrite target", 2) end
    writeHost(output, value); recovery.emit = { status = "written", path = output, bytes = #value, sha256 = sha256(value) }
end

staticTools.attachRecovery = function(options, data, source, directory)
    if not options.deobfuscate then return end
    local repaired, header = data._repairedSource, data.headerRepair; data._repairedSource = nil
    if not repaired then repaired, header = staticTools.repairHeader(source, options.repairHeaders) end
    data.recovery = staticTools.logic.recover(repaired, options, data)
    if header then data.recovery.headerRepair = header; if not data.recovery.changed and repaired ~= source then data.recovery.changed = true; data.recovery._source = repaired end end
    staticTools.emitRecovery(options, data.recovery, data.target or options.target, directory)
    data.recovery._source = nil
end

local function reconstruct(report)
    local lines = { "-- Lune Roblox Lab " .. VERSION .. " / observed trace reconstruction", "-- This is not a decompiler or the original source; comments preserve captured evidence." }
    local function comment(value) return string.gsub(cleanTerminal(value), "[\r\n]", " ") end
    table.insert(lines, "-- target: " .. comment(report.target or "scan")); table.insert(lines, "-- source-sha256: " .. comment(report.source and report.source.sha256 or "unknown"))
    if report.summary and report.summary.totalEvents then table.insert(lines, "-- retention: " .. tostring(report.summary.eventCount or #(report.events or {})) .. "/" .. tostring(report.summary.totalEvents) .. "; dropped=" .. tostring(report.summary.dropped or 0) .. "; journal=" .. comment(report.journal or "none") .. (report.rebuildFromJournal and "; reconstruction uses full journal" or "")) end
    local function add(value) table.insert(lines, value) end
    local function source(name, text)
        if native.type(text) ~= "string" then return end
        add("-- BEGIN CAPTURED SOURCE: " .. comment(name)); local lineNo = 0
        for line in string.gmatch(text .. "\n", "([^\n]*)\n") do lineNo += 1; add("-- " .. string.gsub(line, "\r$", "")) end
        add("-- END CAPTURED SOURCE")
    end
    if report.source and report.source.text then source("root", report.source.text) end
    if report.static then
        add("-- STATIC ANALYSIS"); add("-- syntax=" .. tostring(report.static.syntax and report.static.syntax.ok) .. " calls=" .. tostring(#(report.static.calls or {})) .. " anti-tamper=" .. tostring(#(report.static.antiTamper or {})))
        for _, call in ipairs(report.static.calls or {}) do add("-- static call line " .. tostring(call.line) .. ": " .. comment(call.name) .. " (count=" .. tostring(call.count or 1) .. ")") end
        for _, item in ipairs(report.static.services or {}) do add("-- service line " .. tostring(item.line) .. ": " .. comment(item.name)) end
        for _, item in ipairs(report.static.instances or {}) do add("-- instance line " .. tostring(item.line) .. ": " .. comment(item.name)) end
        for _, item in ipairs(report.static.lookups or {}) do add("-- lookup line " .. tostring(item.line) .. ": " .. comment(item.method) .. " " .. comment(item.name)) end
        for _, item in ipairs(report.static.urls or {}) do add("-- URL line " .. tostring(item.line) .. ": " .. comment(item.url)) end
        for _, item in ipairs(report.static.assets or {}) do add("-- asset line " .. tostring(item.line) .. ": " .. comment(item.value)) end
        for _, item in ipairs(report.static.obfuscation or {}) do add("-- obfuscation line " .. tostring(item.line) .. ": " .. comment(item.name) .. " / " .. comment(item.detail)) end
        for _, item in ipairs(report.static.antiTamper or {}) do add("-- anti-tamper indicator line " .. tostring(item.line) .. ": " .. comment(item.name) .. " [" .. comment(item.kind) .. "]") end
        for _, item in ipairs(report.static.evidence or {}) do add("-- evidence " .. comment(item.kind) .. " / " .. comment(item.name) .. " line=" .. tostring(item.line) .. " scope=" .. comment(item.scope or "static") .. " confidence=" .. comment(item.confidence or "heuristic") .. " count=" .. tostring(item.occurrences or 1) .. " / " .. comment(item.detail or "")) end
        for _, item in ipairs(report.static.pipeline or {}) do add("-- pipeline " .. comment(item.method) .. " status=" .. comment(item.status) .. " from=" .. comment(item.from or "-") .. " to=" .. comment(item.to or "-") .. " input=" .. tostring(item.inputBytes or 0) .. " output=" .. tostring(item.outputBytes or 0) .. " / " .. comment(item.detail or "")) end
        for _, item in ipairs(report.static.decoded or {}) do add("-- decoded " .. comment(item.kind) .. " line " .. tostring(item.line) .. ": " .. comment(item.preview or "")); if item.text then source("decoded line " .. tostring(item.line), item.text) end end
    end
    local kinds, runtimeCalls, captured, seen = {}, {}, {}, {}
    for _, event in ipairs(report.events or {}) do
        kinds[event.kind] = (kinds[event.kind] or 0) + 1
        if event.kind == "instance.call" or event.kind == "global.call" or event.kind == "api.call" then
            local d = event.data or {}; local name = d.name or ((d.class or "") .. ":" .. (d.method or "")); runtimeCalls[name] = (runtimeCalls[name] or 0) + 1
        end
        if event.kind == "compile.dynamic" and event.data and event.data.source and event.data.source.text then
            local d = event.data; local key = tostring(d.name or event.kind) .. ":" .. tostring(d.source.sha256 or d.source.text)
            if not seen[key] then seen[key] = true; table.insert(captured, d) end
        end
    end
    add("-- CAPTURED DYNAMIC SOURCES: " .. tostring(#captured))
    for _, item in ipairs(captured) do source(item.name or "dynamic", item.source.text) end
    add("-- EVENT GROUPS")
    for _, kind in ipairs(sortedKeys(kinds)) do add("-- " .. kind .. " = " .. tostring(kinds[kind])) end
    add("-- OBSERVED CALLS")
    for _, name in ipairs(sortedKeys(runtimeCalls)) do add("-- " .. comment(name) .. " = " .. tostring(runtimeCalls[name])) end
    add("-- CHRONOLOGICAL TRACE")
    for _, event in ipairs(report.events or {}) do
        local data = serde.encode("json", event.data or {})
        add("-- #" .. tostring(event.id) .. " " .. comment(event.kind) .. " origin=" .. comment(event.origin or "-") .. " line=" .. tostring(event.line or "-") .. " data=" .. data)
        if event.kind == "compile.dynamic" and event.data and event.data.source and event.data.source.text then source(event.data.name or event.kind, event.data.source.text) end
    end
    if report.summary then add("-- SUMMARY: " .. serde.encode("json", report.summary)) end
    add("-- END / full captured evidence; explicit limits, if set, are reported in summary")
    return table.concat(lines, "\n") .. "\n"
end

local function writeRebuild(options, report)
    if not options.rebuild then return end
    if options.journal and report.summary and (report.summary.dropped or 0) > 0 then
        local names = fs.readDir(options.journal); table.sort(names); local events = {}
        for _, name in ipairs(names) do if string.match(name, "^%d%d%d%d%d%d%d%d%.jsonl$") then
            local data = fs.readFile(journalPath(options.journal, name))
            for line in string.gmatch(data, "([^\n]+)") do local ok, event = native.pcall(function() return serde.decode("json", line) end); if not ok or native.type(event) ~= "table" or event.id ~= #events + 1 then error("cannot reconstruct invalid journal chunk: " .. name, 2) end; table.insert(events, event) end
        end end
        if #events ~= (report.summary.totalEvents or #events) then error("journal is incomplete for reconstruction", 2) end
        report.events = events; report.rebuildFromJournal = true
    end
    writeHost(options.rebuild, reconstruct(report))
end

v10.vmSummary = function(ctx)
    local result = {}; if not ctx.vmStates then return result end
    for _, state in native.pairs(ctx.vmStates) do table.insert(result, { tag = state.tag, arrayId = state.arrayId, ownerField16 = state.ownerField16, steps = state.steps, uniquePcs = state.uniqueCount, minPc = state.minPc, maxPc = state.maxPc, recent = state.recent, constants = state.constants, constantDiagnostics = state.constantDiagnostics, seed = state.seed, packedAvailable = state.packedAvailable }) end
    table.sort(result, function(a, b) if a.tag == b.tag then return (a.arrayId or 0) < (b.arrayId or 0) end; return a.tag < b.tag end); return result
end

local function runDirect(options, source)
    local ctx = newRuntime(options)
    ctx.worker = options.worker == true
    local ok, values = runSource(ctx, source, options.target or "target")
    if ok then waitAfter(ctx) end
    v10.probeUI(ctx)
    v10.followOutput(ctx, ctx.script)
    stopRuntime(ctx)
    local summary = { ok = ok, timedOut = false, elapsedMs = ms(now() - ctx.started), eventCount = #ctx.events + 1, totalEvents = ctx.totalEvents + 1, dropped = ctx.dropped, focusedSkipped = ctx.focusedSkipped or 0, dynamicLoads = ctx.dynamicLoads, dynamicObserved = ctx.observedDynamic, targetDynamicLoads = ctx.targetDynamicLoads or 0, printedCompileLoads = ctx.printedCompileLoads or 0, execution = ctx.execution or { started = false, phase = "not-started", rootCompiled = false }, unsupported = ctx.unsupported, returns = ok and values or nil, audit = auditSummary(ctx), journal = options.journal, vmTrace = v10.vmSummary(ctx), logic = ctx.logic or {}, httpAttempts = ctx.httpAttempts or 0 }
    if not ok then summary.error = safeString(values); summary.errorType = native.type(values); if summary.errorType ~= "string" then summary.errorValue = eventValue(ctx, values) end end
    if ctx.journalError then summary.ok = false; summary.journalError = ctx.journalError end
    emit(ctx, "runtime.done", summary)
    flushJournal(ctx, true)
    summary.dropped = ctx.dropped; summary.eventCount = #ctx.events; summary.totalEvents = ctx.totalEvents
    summary.outputs = {}; for _, event in ipairs(ctx.observedOutputs) do table.insert(summary.outputs, { event = event.id, level = event.data.level, message = event.data.message }) end
    summary.observationsLimited = ctx.observedSpecialLimited
    if ctx.journalError then summary.ok = false; summary.journalError = ctx.journalError; ok = false end
    if options.journal and not options.worker then local manifestOK, manifestError = native.pcall(fs.writeFile, journalPath(options.journal, "manifest.json"), serde.encode("json", { version = VERSION, target = options.target, summary = summary, chunks = ctx.journalChunk, batch = options.journalBatch }, true)); if not manifestOK then summary.journalError = safeString(manifestError); summary.ok = false; ok = false end end
    if options.worker then return ok, summary, ctx.events end
    local report = reportBase(options, source); report.events = ctx.events; report.summary = summary; report.terminalEvents = ctx.terminalEvents; report.dynamicEvents = ctx.observedDynamicEvents; report.observations = ctx.observedSpecial
    writeReport(options, report); writeRebuild(options, report)
    if not options.trace then native.print("Lune Roblox Lab: " .. (ok and "OK" or "ERROR") .. " / events=" .. tostring(#ctx.events) .. " / dynamic=" .. tostring(ctx.dynamicLoads)) end
    return ok, summary, ctx.events
end

local function parseWire(line)
    if string.sub(line, 1, #WIRE) ~= WIRE then return nil end
    local ok, value = native.pcall(function() return serde.decode("json", string.sub(line, #WIRE + 1)) end)
    if ok and native.type(value) == "table" and value.kind then return value end
    return nil
end

local function runSupervised(options, source)
    local selfSource = readHost(options.self, 0)
    local args = { "run", "-", "--worker", "--run", options.target, "--duration", tostring(options.duration), "--max-events", tostring(options.maxEvents), "--max-calls", tostring(options.maxCalls), "--max-source", tostring(options.maxSource), "--max-dynamic", tostring(options.maxDynamic), "--max-depth", tostring(options.maxDepth), "--max-instances", tostring(options.maxInstances), "--max-connections", tostring(options.maxConnections), "--max-waiters", tostring(options.maxWaiters), "--max-value", tostring(options.maxValue), "--max-value-depth", tostring(options.maxValueDepth), "--max-scan", tostring(options.maxScan), "--decode-depth", tostring(options.decodeDepth), "--decode-bytes", tostring(options.decodeBytes), "--decode-nodes", tostring(options.decodeNodes), "--decode-total-bytes", tostring(options.decodeTotalBytes), "--decode-output-bytes", tostring(options.decodeOutputBytes), "--journal-batch", tostring(options.journalBatch) }
    if not options.audit then table.insert(args, "--native") end
    table.insert(args, options.auditMode == "full" and "--audit-full" or "--audit-dedup")
    if options.namecall == "on" then table.insert(args, "--namecall") elseif options.namecall == "off" then table.insert(args, "--no-namecall") end
    if options.antiTamper then table.insert(args, "--anti-tamper") end
    if options.profile then table.insert(args, "--profile"); table.insert(args, options.profile) end
    if options.captureSource then table.insert(args, "--capture-source") else table.insert(args, "--no-capture-source") end
    if options.instrument then table.insert(args, "--instrument") else table.insert(args, "--no-instrument") end
    if options.journal then table.insert(args, "--journal-wire") end
    if options.journalMode then table.insert(args, "--journal-mode"); table.insert(args, options.journalMode) end
    if options.traceErrors then table.insert(args, "--trace-errors") end
    if options.vmTrace then table.insert(args, "--vm-trace") end
    if options.followOutput then table.insert(args, "--follow-output") end
    if options.probeUI then table.insert(args, "--probe-ui") end
    if options.artifactDir then table.insert(args, "--artifact-dir"); table.insert(args, options.artifactDir) end
    if options.trace then table.insert(args, "--trace") end
    if options.decode then table.insert(args, "--decode") end
    if options.repairHeaders == false then table.insert(args, "--no-repair-headers") else table.insert(args, "--repair-headers") end
    if options.silent then table.insert(args, "--silent") end
    if options.server then table.insert(args, "--server") end
    if options.place then table.insert(args, "--place"); table.insert(args, options.place) end
    if options.modules then table.insert(args, "--modules"); table.insert(args, options.modules) end
    if options.httpFixtures then table.insert(args, "--http-fixtures"); table.insert(args, options.httpFixtures) end
    local child = process.create(options.lune, args, { cwd = process.cwd })
    child.stdin:write(selfSource); child.stdin:close()
    local events, buffers, done = {}, { out = "", err = "" }, { out = false, err = false, status = false }
    local journalCtx = options.journal and { options = options, journalBuffer = {}, journalChunk = 0, journalAsync = false } or nil
    options._observed = { outputs = {}, terminal = {}, dynamic = 0, dynamicEvents = {}, special = {}, specialLimited = false }
    local lastEventId = 0
    local status, timedOut, finished = nil, false, false
    local function line(kind, text)
        if text == "" then return end
        local event = parseWire(text)
        if event then
            lastEventId = math.max(lastEventId, event.id or 0)
            if event.kind == "observer.progress" then options._observed.progress = event.data; return end
            if event.kind == "output" then table.insert(options._observed.outputs, { event = event.id, level = event.data.level, message = event.data.message }) end
            if event.kind == "compile.dynamic" then options._observed.dynamic += 1; table.insert(options._observed.dynamicEvents, event) end
            if v8.special(event.kind) then if #options._observed.special < 256 then table.insert(options._observed.special, event) else options._observed.specialLimited = true end end
            if event.kind == "runtime.error" then options._observed.error = event.data.error; options._observed.errorType = event.data.errorType; options._observed.errorValue = event.data.errorValue; table.insert(options._observed.terminal, event) end
            if journalCtx and event.kind ~= "log.limit" then journalEvent(journalCtx, event, string.sub(text, #WIRE + 1)) end
            if options.maxEvents > 0 and #events >= options.maxEvents then
                if event.kind == "log.limit" or event.kind == "runtime.done" then events[#events] = event end
            else table.insert(events, event) end
            if event.kind == "output" and not options.silent then
                if event.data.level == "warn" then native.warn(event.data.message) else native.print(event.data.message) end
            end
            if options.trace then native.print("[trace] " .. serde.encode("json", event)) end
            if event.kind == "runtime.done" then finished = true end
        elseif kind == "err" then native.warn(cleanTerminal(text))
        else native.print(cleanTerminal(text)) end
    end
    local function drain(kind, reader)
        while true do
            local chunk = reader:read(4096)
            if not chunk or chunk == "" then break end
            buffers[kind] = buffers[kind] .. chunk
            while true do
                local a, b = string.find(buffers[kind], "\n", 1, true)
                if not a then break end
                line(kind, string.sub(buffers[kind], 1, a - 1)); buffers[kind] = string.sub(buffers[kind], b + 1)
            end
        end
        if buffers[kind] ~= "" then line(kind, buffers[kind]); buffers[kind] = "" end
        done[kind] = true
    end
    hostTask.spawn(function() drain("out", child.stdout) end)
    hostTask.spawn(function() drain("err", child.stderr) end)
    hostTask.spawn(function() status = child:status(); done.status = true end)
    local start = now()
    while not done.status and now() - start < options.timeout do hostTask.wait(0.02) end
    if not done.status then timedOut = true; native.pcall(function() child:kill() end); hostTask.wait(0.1) end
    local drainStart = now()
    while (not done.out or not done.err) and now() - drainStart < 1 do hostTask.wait(0.02) end
    local summary = { ok = false, timedOut = timedOut, elapsedMs = ms(now() - start), eventCount = #events, totalEvents = #events, dropped = 0, dynamicLoads = options._observed.dynamic, dynamicObserved = options._observed.dynamic, unsupported = {}, returns = nil, exitCode = status and status.code or nil, journal = options.journal, outputs = options._observed.outputs, observationsLimited = options._observed.specialLimited, error = options._observed.error, errorType = options._observed.errorType, errorValue = options._observed.errorValue }
    for _, event in ipairs(events) do
        if event.kind == "runtime.done" then
            summary.ok = event.data.ok == true; summary.returns = event.data.returns; summary.dynamicLoads = math.max(options._observed.dynamic, event.data.dynamicLoads or 0); summary.dynamicObserved = math.max(options._observed.dynamic, event.data.dynamicObserved or 0); summary.targetDynamicLoads = event.data.targetDynamicLoads or 0; summary.printedCompileLoads = event.data.printedCompileLoads or 0; summary.execution = event.data.execution; summary.unsupported = event.data.unsupported or {}; summary.dropped = event.data.dropped or 0; summary.focusedSkipped = event.data.focusedSkipped or 0; summary.audit = event.data.audit; summary.totalEvents = event.data.totalEvents or #events; summary.observationsLimited = event.data.observationsLimited == true or options._observed.specialLimited; summary.vmTrace = event.data.vmTrace or {}; summary.logic = event.data.logic or {}; summary.httpAttempts = event.data.httpAttempts or 0
            if event.data.error then summary.error = event.data.error; summary.errorType = event.data.errorType; summary.errorValue = event.data.errorValue end
        end
        if event.kind == "runtime.error" then summary.error = event.data.error; summary.errorType = event.data.errorType; summary.errorValue = event.data.errorValue end
        if event.kind == "log.limit" then summary.dropped = math.max(summary.dropped, event.data.dropped or 0) end
    end
    if timedOut then
        summary.ok = false; summary.error = "watchdog timeout after " .. tostring(options.timeout) .. " seconds"
        if options._observed.progress then
            local progress = options._observed.progress; summary.progress = progress; summary.totalEventsExact = false
            summary.audit = { enabled = options.audit, mode = options.auditMode, calls = progress.calls, counts = progress.counts, recent = progress.recent }
        end
        lastEventId += 1; local event = { id = lastEventId, t = ms(now() - start), kind = "watchdog.timeout", data = { timeout = options.timeout } }
        table.insert(options._observed.terminal, event)
        if options.maxEvents > 0 and #events >= options.maxEvents then events[#events] = event else table.insert(events, event) end
        if journalCtx then journalEvent(journalCtx, event) end
    elseif not finished then
        lastEventId += 1; local event = { id = lastEventId, t = ms(now() - start), kind = "worker.exit", data = { exitCode = status and status.code or nil, note = "worker ended without runtime.done" } }
        table.insert(options._observed.terminal, event)
        if options.maxEvents > 0 and #events >= options.maxEvents then events[#events] = event else table.insert(events, event) end
        if journalCtx then journalEvent(journalCtx, event) end
    end
    summary.eventCount = #events; summary.totalEvents = math.max(summary.totalEvents, lastEventId)
    if options.maxEvents > 0 and not finished then summary.dropped = math.max(summary.dropped, summary.totalEvents - #events) end
    if summary.totalEventsExact == nil then summary.totalEventsExact = finished or not (options.maxEvents > 0 and not options.journal and not options.trace) end
    if journalCtx then
        flushJournal(journalCtx, true)
        if journalCtx.journalError then summary.ok = false; summary.journalError = journalCtx.journalError end
        local manifestOK, manifestError = native.pcall(fs.writeFile, journalPath(options.journal, "manifest.json"), serde.encode("json", { version = VERSION, target = options.target, summary = summary, chunks = journalCtx.journalChunk, batch = options.journalBatch }, true)); if not manifestOK then summary.ok = false; summary.journalError = safeString(manifestError) end
    end
    local report = reportBase(options, source); report.events = events; report.summary = summary; report.terminalEvents = options._observed.terminal; report.dynamicEvents = options._observed.dynamicEvents; report.observations = options._observed.special
    writeReport(options, report); writeRebuild(options, report)
    if not options.trace then native.print("Lune Roblox Lab: " .. (summary.ok and "OK" or timedOut and "TIMEOUT" or "ERROR") .. " / events=" .. tostring(#events) .. " / dynamic=" .. tostring(summary.dynamicLoads)) end
    return summary.ok, summary, events
end

v10.runCorpus = function(options)
    if not fs.isDir(options.target) then error("corpus directory not found: " .. options.target, 2) end
    if options.rebuild then error("--rebuild is not supported with --run-dir; run a single file instead", 2) end
    local output = options.outputDir or pathJoin(process.cwd, "lune-lab-analysis")
    if string.gsub(output, "/$", "") == string.gsub(options.target, "/$", "") then error("--output-dir must not be the input directory", 2) end
    staticTools.ensureHostDir(output); local reports = pathJoin(output, "reports"); local sources = options.artifactDir or pathJoin(output, "sources"); local journalBase = options.journal or pathJoin(output, "journals")
    staticTools.ensureHostDir(reports); staticTools.ensureHostDir(sources); staticTools.ensureHostDir(journalBase)
    local names = fs.readDir(options.target); table.sort(names); local files, excluded = {}, {}
    local protected = { ["estp_lune.txt"] = true, ["T_W_All_Environments_PlainTXT_25MB.txt"] = true }
    for _, name in ipairs(names) do
        local path = pathJoin(options.target, name); local lower = string.lower(name)
        if fs.isFile(path) and (protected[name] or options.exclude[name]) then table.insert(excluded, name) end
        if not protected[name] and not options.exclude[name] and fs.isFile(path) and (string.match(lower, "%.lua$") or string.match(lower, "%.luau$") or string.match(lower, "%.txt$")) then table.insert(files, { name = name, path = path }) end
    end
    local aggregate = { tool = "Lune Roblox Lab", version = VERSION, lune = _VERSION, mode = options.mode, target = options.target, outputDir = output, artifactDir = sources, journalMode = options.journalMode, offline = true, excluded = excluded, files = {}, summary = { files = #files, attempted = 0, completed = 0, executed = 0, compileFailed = 0, errors = 0, timeouts = 0, recorded = 0, dynamic = 0, printedCompileLoads = 0, printedSources = 0, uiButtons = 0, httpAttempts = 0, vmSteps = 0 } }
    local markdown = { "# Lune Roblox Lab / corpus analysis", "", "الإصدار: **" .. VERSION .. "**؛ التشغيل داخل Lune نفسه. الشبكة محظورة محليًا؛ طلبات HTTP المسجّلة ليست اتصالات فعلية.", "", "| # | الملف | النتيجة | الاستدعاءات | مصادر ديناميكية | مصادر مطبوعة | خطوات VM | أزرار UI | HTTP | الخطأ |", "|---:|---|---|---:|---:|---:|---:|---:|---:|---|" }
    local function safe(value) return string.gsub(string.gsub(cleanTerminal(value or ""), "|", "\\|"), "[\r\n]", " ") end
    for index, file in ipairs(files) do
        local slug = string.format("%02d-", index) .. string.gsub(string.gsub(file.name, "%.", "-"), "[^%w%-_]", "-")
        local rowOptions = {}; for key, value in native.pairs(options) do rowOptions[key] = value end
        rowOptions.mode = "run"; rowOptions.target = file.path; rowOptions.json = pathJoin(reports, slug .. ".json"); rowOptions.journal = pathJoin(journalBase, slug); rowOptions.artifactDir = sources; rowOptions.outputDir = nil; rowOptions._observed = nil
        local ok, source = native.pcall(readHost, file.path, options.maxSource); local summary, result
        if ok then
            local journalOK, journalError = native.pcall(initializeJournal, rowOptions)
            if not journalOK then summary = { ok = false, error = safeString(journalError), elapsedMs = 0, outputs = {}, audit = { calls = 0 }, dynamicLoads = 0, logic = {} }; result = false
            else result, summary = runSupervised(rowOptions, source) end
        else summary = { ok = false, error = safeString(source), elapsedMs = 0, outputs = {}, audit = { calls = 0 }, dynamicLoads = 0, logic = {} }; result = false end
        aggregate.summary.attempted += 1
        if result then aggregate.summary.completed += 1 else aggregate.summary.errors += 1 end
        if summary.timedOut then aggregate.summary.timeouts += 1 end
        if fs.isFile(rowOptions.json) then aggregate.summary.recorded += 1 end
        local execution = summary.execution or { started = false, phase = "not-started", rootCompiled = false }
        if execution.started then aggregate.summary.executed += 1 elseif execution.phase == "compile" then aggregate.summary.compileFailed += 1 end
        local outputs = {}; for _, entry in ipairs(summary.outputs or {}) do local item = { event = entry.event, level = entry.level, message = clip(entry.message, 4096) }; if native.type(entry.message) == "string" and #entry.message > 4096 then item.bytes = #entry.message; item.truncated = true end; table.insert(outputs, item) end
        local data = { index = index, name = file.name, target = file.path, report = rowOptions.json, journal = rowOptions.journal, ok = result == true, timedOut = summary.timedOut == true, execution = execution, error = summary.error, elapsedMs = summary.elapsedMs, auditCalls = summary.audit and summary.audit.calls or 0, dynamic = summary.dynamicLoads or 0, targetDynamic = summary.targetDynamicLoads or 0, printedCompileLoads = summary.printedCompileLoads or 0, outputs = outputs, logic = summary.logic or {}, vmTrace = summary.vmTrace or {} }
        local followed = data.logic.followed and #data.logic.followed or 0; local buttons = 0; local vmSteps = 0
        for _, item in ipairs(data.logic.ui or {}) do if item.class == "TextButton" or item.class == "ImageButton" then buttons += 1 end end
        for _, state in ipairs(data.vmTrace) do vmSteps += state.steps or 0 end
        local http = summary.httpAttempts or 0
        if http == 0 and fs.isFile(rowOptions.json) then
            local loaded, report = native.pcall(function() return serde.decode("json", fs.readFile(rowOptions.json)) end)
            if loaded and report.observations then for _, event in ipairs(report.observations) do if event.kind == "http.request" then http += 1 end end end
        end
        data.printedSources = followed; data.uiButtons = buttons; data.vmSteps = vmSteps; data.httpAttempts = http
        aggregate.summary.dynamic += data.dynamic; aggregate.summary.printedCompileLoads += data.printedCompileLoads; aggregate.summary.printedSources += followed; aggregate.summary.uiButtons += buttons; aggregate.summary.httpAttempts += http; aggregate.summary.vmSteps += vmSteps
        table.insert(aggregate.files, data)
        local status = summary.timedOut and "مهلة" or result and "اكتمل" or execution.phase == "compile" and "خطأ تجميع" or "خطأ"
        table.insert(markdown, "| " .. tostring(index) .. " | `" .. safe(file.name) .. "` | " .. status .. " | " .. tostring(data.auditCalls) .. " | " .. tostring(data.dynamic) .. " | " .. tostring(followed) .. " | " .. tostring(vmSteps) .. " | " .. tostring(buttons) .. " | " .. tostring(http) .. " | " .. safe(summary.error and string.sub(summary.error, 1, 180) or "") .. " |")
        native.print(string.format("[corpus %02d/%02d] %s / %s", index, #files, file.name, status))
        source = nil; summary = nil; result = nil; rowOptions = nil; outputs = nil
        hostTask.wait(0)
    end
    table.insert(markdown, ""); table.insert(markdown, "- الملفات المسجّلة: **" .. tostring(aggregate.summary.recorded) .. "/" .. tostring(aggregate.summary.files) .. "**؛ دخلت التنفيذ: **" .. tostring(aggregate.summary.executed) .. "**؛ اكتملت: **" .. tostring(aggregate.summary.completed) .. "**؛ أخطاء: **" .. tostring(aggregate.summary.errors) .. "**؛ فشل تجميع: **" .. tostring(aggregate.summary.compileFailed) .. "**؛ مهلات: **" .. tostring(aggregate.summary.timeouts) .. "**.")
    table.insert(markdown, "- مصادر ديناميكية: **" .. tostring(aggregate.summary.dynamic) .. "**؛ منها تجميع مصادر مطبوعة: **" .. tostring(aggregate.summary.printedCompileLoads) .. "**؛ مصادر مطبوعة تم اتباعها: **" .. tostring(aggregate.summary.printedSources) .. "**؛ خطوات VM: **" .. tostring(aggregate.summary.vmSteps) .. "**؛ محاولات HTTP محظورة: **" .. tostring(aggregate.summary.httpAttempts) .. "**.")
    table.insert(markdown, "- التقارير: `reports/`؛ السجلات: `journals/`؛ المصادر الملتقطة: `sources/`. الحالة `اكتمل` تعني انتهاء التنفيذ الأساسي، لا إثبات أن كل زر أو Remote يعمل. الملفات المستبعدة: `" .. table.concat(excluded, "`, `") .. "`.")
    aggregate.summary.ok = aggregate.summary.recorded == aggregate.summary.files
    local jsonPath = options.json or pathJoin(output, "corpus.json")
    local parent = string.match(string.gsub(jsonPath, "\\", "/"), "^(.*)/[^/]+$"); if parent then staticTools.ensureHostDir(parent) end
    writeHost(jsonPath, serde.encode("json", aggregate, true)); writeHost(pathJoin(output, "corpus.md"), table.concat(markdown, "\n") .. "\n")
    native.print("Lune Roblox Lab: corpus " .. tostring(aggregate.summary.recorded) .. "/" .. tostring(aggregate.summary.files) .. " recorded / " .. tostring(aggregate.summary.completed) .. " completed / " .. tostring(aggregate.summary.errors) .. " errors / " .. tostring(aggregate.summary.timeouts) .. " timeouts")
    return aggregate.summary.ok and 0 or 2
end

local function selftest(options)
    local tests = {}
    local function test(name, fn)
        local ok, err = native.pcall(fn)
        table.insert(tests, { name = name, ok = ok, error = not ok and clip(err, 2048) or nil })
        native.print((ok and "PASS " or "FAIL ") .. name .. (not ok and (" — " .. clip(err, 512)) or ""))
    end
    local function case(source, opts)
        opts = opts or {}; opts.silent = true; opts.duration = opts.duration or 0.05; if opts.audit == nil then opts.audit = options.audit end
        local ctx = newRuntime(opts)
        local ok, result = runSource(ctx, source, "selftest")
        if ok then waitAfter(ctx) end
        stopRuntime(ctx)
        if not ok then error(result, 2) end
        return ctx, result
    end
    local function expect(value, message) if not value then error(message or "assertion failed", 2) end end

    test("Luau syntax and native datatypes", function()
        case([=[
            local x: number = 2; x += 3
            local v = Vector3.new(1, 2, 3)
            assert(x == 5 and v.X == 1 and typeof(v) == "Vector3")
            assert(typeof(CFrame.new(1, 2, 3)) == "CFrame")
            assert(typeof(Color3.fromRGB(255, 0, 0)) == "Color3")
            assert(typeof(UDim2.fromScale(1, 1)) == "UDim2")
            assert(Enum.Material.Plastic.Name == "Plastic")
            local n = 0; for i = 1, 3 do if i == 2 then continue end; n += i end; assert(n == 4)
        ]=])
    end)
    test("native game, services, player and character", function()
        case([=[
            assert(typeof(game) == "Instance" and game:IsA("DataModel"))
            assert(game:GetService("Workspace") == workspace)
            assert(game:GetService("RunService"):IsClient() and not game:GetService("RunService"):IsServer())
            local p = game:GetService("Players").LocalPlayer
            assert(p and p.Name == "LocalPlayer" and p.Character:FindFirstChild("HumanoidRootPart"))
            assert(#game:GetService("Players"):GetPlayers() == 1)
        ]=])
    end)
    test("Instance hierarchy and defaults", function()
        case([=[
            local f = Instance.new("Folder", workspace); f.Name = "LabFolder"
            local p = Instance.new("Part", f); p.Name = "PartA"; assert(p.Position == Vector3.zero)
            assert(f:FindFirstChild("PartA") == p and p:IsDescendantOf(workspace))
            assert(p:GetFullName():find("LabFolder"))
            local c = p:Clone(); assert(c ~= p and c.Name == "PartA")
        ]=])
    end)
    test("WaitForChild and property signal", function()
        case([=[
            local f = Instance.new("Folder", workspace)
            task.delay(0.03, function() local c = Instance.new("Folder", f); c.Name = "Later" end)
            assert(f:WaitForChild("Later", 0.2) ~= nil)
            local p = Instance.new("Part", workspace); local changed = false
            p:GetPropertyChangedSignal("Name"):Connect(function() changed = true end)
            p.Name = "Changed"; task.wait(0.08); assert(changed)
        ]=], { duration = 0.1 })
    end)
    test("signals Connect Once Disconnect and Wait", function()
        case([=[
            local b = Instance.new("BindableEvent"); local n = 0
            local c = b.Event:Connect(function(x) n += x end); b:Fire(2); c:Disconnect(); b:Fire(9); assert(n == 2)
            b.Event:Once(function(x) n += x end); b:Fire(3); b:Fire(8); assert(n == 5)
            local got = nil; task.spawn(function() got = b.Event:Wait() end); task.wait(0.02); b:Fire("ok"); task.wait(0.02); assert(got == "ok")
        ]=], { duration = 0.1 })
    end)
    test("getgenv and loadstring source isolation", function()
        case([=[
            getgenv().labValue = 41; assert(labValue == 41)
            local f = assert(loadstring("return labValue + 1", "dynamic")); assert(f() == 42)
            assert(getfenv(0) ~= nil and getfenv(0).require ~= nil)
            local ok = pcall(function() require("@lune/fs") end); assert(not ok)
            local bad, err = loadstring("return +"); assert(bad == nil and type(err) == "string")
        ]=])
    end)
    test("getfenv/setfenv protects host functions", function()
        case([=[
            assert(getfenv(print) == nil)
            local fn = loadstring("return 7"); assert(fn and fn() == 7)
            local ok = pcall(function() setfenv(print, {}) end); assert(not ok)
            local g = getfenv(fn); assert(type(g) == "table")
        ]=])
    end)
    test("ModuleScript require caching and cycle detection", function()
        case([=[
            local m = Instance.new("ModuleScript", game:GetService("ReplicatedStorage")); m.Name = "M"; m.Source = "return {value = 42}"
            local a = require(m); local b = require(m); assert(a == b and a.value == 42)
            local c = Instance.new("ModuleScript", game:GetService("ReplicatedStorage")); c.Name = "Cycle"; c.Source = "return require(script)"
            local ok = pcall(function() require(c) end); assert(not ok)
        ]=])
    end)
    test("getscriptclosure and local bytecode", function()
        case([=[
            local m = Instance.new("ModuleScript"); m.Source = "return 99"
            local fn = getscriptclosure(m); assert(fn() == 99)
            local bytes = getscriptbytecode(m); assert(type(bytes) == "string" and #bytes > 0)
        ]=])
    end)
    test("virtual filesystem and traversal blocking", function()
        case([=[
            makefolder("lab/sub"); writefile("lab/sub/a.txt", "abc"); appendfile("lab/sub/a.txt", "d")
            assert(readfile("lab/sub/a.txt") == "abcd" and isfile("lab/sub/a.txt") and isfolder("lab/sub"))
            assert(#listfiles("lab") >= 2)
            local ok = pcall(function() writefile("../escape", "x") end); assert(not ok)
            local ok2 = pcall(function() readfile("/etc/passwd") end); assert(not ok2)
            delfile("lab/sub/a.txt"); assert(not isfile("lab/sub/a.txt"))
        ]=])
    end)
    test("offline HTTP fixtures and blocked requests", function()
        case([=[
            local r = request({Url="https://example.invalid/demo", Method="GET"}); assert(r.Success and r.StatusCode == 200 and r.Body == "return 42")
            assert(game:HttpGet("https://example.invalid/demo") == "return 42")
            local blocked = request("https://example.invalid/missing"); assert(not blocked.Success and blocked.StatusCode == 0)
        ]=], { fixtures = { ["GET https://example.invalid/demo"] = { status = 200, body = "return 42", headers = {} } } })
    end)
    test("base64 hex hash HMAC and LZ4", function()
        case([=[
            assert(base64decode(base64encode("hello")) == "hello")
            assert(crypt.hexdecode(crypt.hexencode("abc")) == "abc")
            assert(#crypt.hash("abc", "sha256") == 64)
            assert(type(crypt.hmac("abc", "key", "sha256")) == "string")
            assert(lz4decompress(lz4compress("test")) == "test")
        ]=])
    end)
    test("HttpService JSON and GUID", function()
        case([=[
            local h = game:GetService("HttpService"); local j = h:JSONEncode({a=1}); assert(h:JSONDecode(j).a == 1)
            local id = h:GenerateGUID(false); assert(#id == 36 and id:match("%x%x%x%x%x%x%x%x%-%x%x%x%x"))
        ]=])
    end)
    test("task spawn defer delay and cancel", function()
        case([=[
            local n = 0; task.spawn(function() n += 1 end); assert(n == 1)
            task.defer(function() n += 2 end); task.wait(0.02); assert(n == 3)
            local t = task.delay(0.05, function() n += 4 end); task.cancel(t); task.wait(0.08); assert(n == 3)
        ]=], { duration = 0.1 })
    end)
    test("RunService heartbeat and render binding", function()
        case([=[
            local r = game:GetService("RunService"); local frames = 0
            local c = r.Heartbeat:Connect(function(dt) frames += 1 end)
            r:BindToRenderStep("lab", 1, function() end); task.wait(0.08); c:Disconnect(); r:UnbindFromRenderStep("lab")
            assert(frames > 0)
        ]=], { duration = 0.1 })
    end)
    test("TweenInfo and TweenService", function()
        case([=[
            local p = Instance.new("Part", workspace); p.Transparency = 0
            local info = TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
            local t = game:GetService("TweenService"):Create(p, info, {Transparency=1}); t:Play(); task.wait(0.1)
            assert(p.Transparency > 0.95)
        ]=], { duration = 0.15 })
    end)
    test("Drawing headless API", function()
        case([=[
            local d = Drawing.new("Text"); d.Text = "hello"; d.Visible = true
            assert(type(d) == "userdata" and typeof(d) == "Drawing" and d.Text == "hello")
            assert(getrenderproperty(d, "Text") == "hello"); d:Remove(); cleardrawcache()
        ]=])
    end)
    test("RemoteEvent and RemoteFunction loopback", function()
        case([=[
            local e = Instance.new("RemoteEvent", game:GetService("ReplicatedStorage")); local got = nil
            e.OnServerEvent:Connect(function(player, value) got = value end); e:FireServer(42); assert(got == 42)
            local f = Instance.new("RemoteFunction"); f.OnServerInvoke = function(player, x) return x * 2 end; assert(f:InvokeServer(21) == 42)
        ]=])
    end)
    test("BindableFunction callback", function()
        case([=[ local b = Instance.new("BindableFunction"); b.OnInvoke = function(x) return x + 1 end; assert(b:Invoke(41) == 42) ]=])
    end)
    test("DataStoreService in-memory", function()
        case([=[ local d = game:GetService("DataStoreService"):GetDataStore("Lab"); d:SetAsync("x", 4); assert(d:IncrementAsync("x", 2) == 6); assert(d:GetAsync("x") == 6) ]=])
    end)
    test("Workspace raycast AABB", function()
        case([=[
            local p = Instance.new("Part", workspace); p.Size = Vector3.new(2,2,2); p.CFrame = CFrame.new(0,0,0); p.Position = Vector3.zero
            local hit = workspace:Raycast(Vector3.new(0,0,-5), Vector3.new(0,0,10))
            assert(hit and hit.Instance == p and hit.Distance > 3.9 and hit.Distance < 4.1)
        ]=])
    end)
    test("Random and DateTime", function()
        case([=[
            local a = Random.new(123); local b = Random.new(123); assert(a:NextInteger(1,100) == b:NextInteger(1,100))
            assert(typeof(a) == "Random" and typeof(DateTime.fromUnixTimestamp(0)) == "DateTime")
        ]=])
    end)
    test("Random PCG32 exact attachment vectors and clone", function()
        case([=[ local r=Random.new(1515359100); local a={r:NextInteger(532,1117),r:NextNumber(),r:NextNumber(),r:NextInteger(299,786),r:NextInteger(784,1062),r:NextNumber(),r:NextInteger(695,1094),r:NextInteger(30,107),r:NextNumber(),r:NextInteger(999,1013)}; local e={763,0.52705833430898807,0.44671507908619318,397,847,0.61786750792918488,788,81,0.37417195152223198,1008}; for i=1,#e do assert(a[i]==e[i],tostring(i)..':'..tostring(a[i])..'/'..tostring(e[i])) end; local c=r:Clone(); assert(c:NextNumber()==r:NextNumber() and c:NextInteger(-100,100)==r:NextInteger(-100,100)); local t={1,2,3,4}; r:Shuffle(t); assert(#t==4 and table.find(t,1) and table.find(t,4)); assert(math.abs(r:NextUnitVector().Magnitude-1)<0.00001) ]=])
        case([=[ local r=Random.new(177465824); assert(r:NextNumber()==0.9598971928030796 and r:NextInteger(189,1164)==889 and r:NextNumber()==0.027539190730015265 and r:NextNumber()==0.3377740061710911 and r:NextInteger(75,497)==340); local c1=r:Clone(); assert(r:NextInteger(979,1379)==1338 and c1:NextNumber()==0.010722157288309652); local c2=r:Clone(); assert(c2:NextNumber()==0.9163096810250362 and c2:NextNumber()==0.7297156848095374); local c3=c2:Clone(); assert(c3:NextNumber()==0.17877278448733477 and c3:NextInteger(35,888)==665 and c2:NextNumber()==0.17877278448733477 and c2:NextInteger(721,807)==785 and c3:NextInteger(353,1335)==826) ]=])
    end)
    test("signal semantic identity and native closure names", function()
        case([=[ local b=Instance.new('BindableEvent'); local a=b.Event; local c=b.Event; assert(a==c and not rawequal(a,c)); local x=a:Connect(function() end); assert(x.Connected); assert(debug.info(a.Connect,'n')=='Connect' and debug.info(x.Disconnect,'n')=='Disconnect'); x:Disconnect(); assert(not x.Connected); assert(debug.info(task.spawn,'n')=='spawn' and debug.info(Instance.new,'n')=='new' and debug.info(Random.new,'n')=='new'); assert(not rawequal(wait,task.wait) and not rawequal(spawn,task.spawn) and not rawequal(delay,task.delay)); assert(defer==nil) ]=], { antiTamper = true })
    end)
    test("instance method receiver and native metadata", function()
        case([=[ local f=Instance.new('Folder'); assert(debug.info(f.IsA,'n')=='IsA' and debug.info(f.GetChildren,'s')=='[C]'); assert(not pcall(f.GetChildren) and not pcall(f.GetChildren,nil) and f:GetChildren()~=nil); local r=game:GetService('RunService'); assert(not pcall(r.IsStudio) and not pcall(r.IsClient,nil) and type(r:IsStudio())=='boolean') ]=], { antiTamper = true })
    end)
    test("reflection read-only properties reject audited writes with string errors", function()
        local ctx = case([=[ local p=Instance.new('Part'); local ok,err=pcall(function() p.AssemblyMass=9 end); assert(not ok and type(err)=='string' and string.find(err,'AssemblyMass',1,true) and string.find(err,'read only',1,true)); local ok2,err2=pcall(function() p.ClassName='Model' end); assert(not ok2 and type(err2)=='string' and not string.find(err2,'stack traceback',1,true)); local ok3,err3=pcall(function() game:GetService('_invalid_lab_service') end); assert(not ok3 and type(err3)=='string' and not string.find(err3,'stack traceback',1,true)); p.Name='Writable'; assert(p.Name=='Writable') ]=])
        local reflection, native, method = false, false, false; for _, event in ipairs(ctx.events) do if event.kind == 'instance.write.error' then if event.data.property == 'AssemblyMass' and event.data.reflectionReadOnly then reflection = true end; if event.data.property == 'ClassName' and event.data.normalized then native = true end elseif event.kind == 'instance.error' and event.data.method == 'GetService' and event.data.normalized then method = true end end; expect(reflection and native and method, 'read-only reflection and native error audit')
    end)
    test("Enum compatibility identities and native method names", function()
        case([=[ local e=Enum.HumanoidStateType; assert(type(Enum)=='userdata' and typeof(Enum)=='Enums' and getmetatable(Enum)=='The metatable is locked'); assert(type(e)=='userdata' and typeof(e)=='Enum' and getmetatable(e)=='The metatable is locked'); assert(not rawequal(e.FromName,e.FromName) and not rawequal(e.FromValue,e.FromValue)); assert(debug.info(e.FromName,'n')=='FromName' and debug.info(e.FromValue,'n')=='FromValue'); assert(e:FromName('X')==nil and e:FromValue(0)==Enum.HumanoidStateType.FallingDown); assert(typeof(e.FallingDown)=='EnumItem' and e.FallingDown.EnumType==e and getmetatable(e.FallingDown)=='The metatable is locked'); assert(not pcall(e.FromName) and not pcall(e.FromValue)); assert(#e:GetEnumItems()>0 and #Enum:GetEnums()>0); local t=TweenInfo.new(); assert(t.EasingStyle==Enum.EasingStyle.Quad) ]=], { antiTamper = true })
    end)
    test("GothamSemibold missing native font has an explicit audited fallback", function()
        local ctx = case([=[ local p=Instance.new('TextLabel'); p.Font=Enum.Font.GothamSemibold; assert(p.Font==Enum.Font.GothamMedium and Enum.Font:FromName('GothamSemibold')==Enum.Font.GothamMedium and typeof(Enum.Font.GothamSemibold)=='EnumItem') ]=])
        local found = 0; for _, event in ipairs(ctx.events) do if event.kind == "enum.alias" and event.data.requested == "GothamSemibold" and event.data.mapped == "GothamMedium" and event.data.approximation then found += 1 end end; expect(found >= 2, "font compatibility audit")
    end)
    test("Path2D cubic control points and arc length", function()
        case([=[ local f=Instance.new('Frame'); f.Size=UDim2.new(0,130,0,231); local p=Instance.new('Path2D',f); local z=UDim2.new(); local a=Path2DControlPoint.new(UDim2.new(0,3,0,8),z,z); local b=Path2DControlPoint.new(UDim2.new(.5,0,.125,-9),UDim2.new(0,2,.0625,7),UDim2.new(0,6,0,-5)); local c=Path2DControlPoint.new(UDim2.new(.3125,-6,0,-4),UDim2.new(-.125,-4,0,6),z); local changed=0; p.ControlPointChanged:Connect(function(...) assert(select('#',...)==0); changed+=1 end); p:SetControlPoints({a,b,c}); assert(p:GetControlPointCount()==3 and p:GetControlPoint(2)==b and typeof(a)=='Path2DControlPoint' and p:GetMaxControlPoints()==100 and typeof(p:GetBoundingRect())=='Rect'); local q=p:GetPositionOnCurve(.857142866); assert(math.abs(q.X.Scale-.2526211142539978)<.000001 and math.abs(q.Y.Scale-.01074677798897028)<.000001); local v=p:GetTangentOnCurve(.888888896); assert(math.abs(v.X+21.083309173583984)<.0001 and math.abs(v.Y+24.98147964477539)<.0001); local v2=p:GetTangentOnCurve(.800000012); assert(math.abs(v2.X+56.790000915527344)<.0001 and math.abs(v2.Y+27.420000076293945)<.0001); local v3=p:GetTangentOnCurve(.571428597); assert(math.abs(v3.X+27.137767791748047)<.0001 and math.abs(v3.Y+20.846940994262695)<.0001); assert(p:GetLength()>118 and p:GetLength()<121); local arc=p:GetPositionOnCurveArcLength(.5); assert(typeof(arc)=='UDim2'); p:RemoveControlPoint(2); assert(p:GetControlPointCount()==2); p:InsertControlPoint(2,b); p:UpdateControlPoint(2,b); assert(p:GetControlPoint(2)==b and changed==4) ]=])
    end)
    test("Unicode NFC NFD and graphemes", function()
        case([=[ local a=utf8.char(0x65,0x301); assert(utf8.nfcnormalize(a)==utf8.char(0xe9) and utf8.nfdnormalize(utf8.char(0xe9))==a); local h=utf8.char(0x1100,0x1161,0x11a8); assert(utf8.nfcnormalize(h)==utf8.char(0xac01) and utf8.nfdnormalize(utf8.char(0xac01))==h); local n=0; for a,b in utf8.graphemes('a'..utf8.char(0x301)..'b') do n+=1 end; assert(n==2); local function fromHex(s) return (s:gsub('..',function(x) return string.char(tonumber(x,16)) end)) end; local x=utf8.nfcnormalize(fromHex('e1848fe185a9e186ade18492e185a2e186a9e18486e185a8e18481e185a2e186bae18492e185a4e186b5')); assert(#x==15 and crypt.hexencode(x)=='ecbd9aed95b6ebaa8ceab9bbed96ba'); local y=utf8.nfdnormalize(fromHex('eabf94ebbdb0eb9ebaeb91b3ebb9a3eb9a89')); assert(#y==51 and crypt.hexencode(y)=='e18481e185afe18488e185aae186bbe18485e185a3e186ade18483e185afe186aee18488e185a1e186aae18484e185ade186b0'); assert(utf8.nfcnormalize(utf8.char(0x308,0x301))==utf8.char(0x308,0x301)); assert(utf8.nfcnormalize(utf8.char(0x61,0x315,0x301))==utf8.char(0xe1,0x315)); assert(not pcall(utf8.nfcnormalize,string.char(255))); local m=0; for a,b in utf8.graphemes(utf8.char(0x1f469,0x200d,0x1f4bb)..'a') do m+=1 end; assert(m==2) ]=])
    end)
    test("reliable and unreliable remote queues", function()
        case([=[ local e=Instance.new('RemoteEvent'); local u=Instance.new('UnreliableRemoteEvent'); local got={}; e:FireServer(1); e:FireServer(2); u:FireServer(3); e.OnServerEvent:Connect(function(p,x) table.insert(got,x) end); u.OnServerEvent:Connect(function(p,x) table.insert(got,x) end); assert(#got==2 and got[1]==1 and got[2]==2); u:FireServer(4); assert(#got==3 and got[3]==4); local p=game:GetService('Players').LocalPlayer; e:FireClient(p,5); e.OnClientEvent:Connect(function(x) table.insert(got,x) end); assert(got[4]==5); e:FireServer(function() end); assert(got[5]==nil); u:FireServer(string.rep('x',1001)); assert(got[5]==nil); local w=Instance.new('RemoteEvent'); w:FireServer(8); local player,value=w.OnServerEvent:Wait(); assert(player==p and value==8); local b=Instance.new('BindableEvent'); local done=false; local t=task.spawn(function() b.Event:Wait(); done=true end); task.wait(.01); task.cancel(t); b:Fire(); task.wait(.01); assert(not done) ]=])
    end)
    test("RemoteFunction waits for callback and yields", function()
        case([=[ local f=Instance.new('RemoteFunction'); local result; local t=task.spawn(function() result=f:InvokeServer(40) end); task.wait(.01); assert(result==nil); f.OnServerInvoke=function(p,x) task.wait(.01); return x+2 end; task.wait(.05); assert(result==42); f.OnClientInvoke=function(x) return x*2,function() end end; local value,fn=f:InvokeClient(game:GetService('Players').LocalPlayer,3); assert(value==6 and fn==nil); local g=Instance.new('RemoteFunction'); task.delay(.01,function() g.OnServerInvoke=function(p,x) return x+1 end end); assert(g:InvokeServer(8)==9) ]=])
    end)
    test("getinstances getgc and getconnections", function()
        case([=[
            local p = Instance.new("Part"); local found = false; for _, v in ipairs(getinstances()) do if v == p then found = true end end; assert(found)
            local b = Instance.new("BindableEvent"); local c = b.Event:Connect(function() end); assert(#getconnections(b.Event) == 1); c:Disconnect(); assert(#getconnections(b.Event) == 0)
            assert(type(getgc(true)) == "table")
        ]=])
    end)
    test("unsupported APIs fail explicitly", function()
        case([=[ local ok, err = pcall(function() hookfunction(function() end, function() end) end); assert(not ok and tostring(err):find("Unsupported")) ]=])
    end)
    test("static scanner ignores comments and strings", function()
        local result = scanSource("-- hookfunction()\nlocal s = 'loadstring()'; print('ok')", {})
        expect(result.syntax.ok and not result.counts.hookfunction and not result.counts.loadstring, "scanner false positive")
    end)
    test("static scanner records services and instances", function()
        local result = scanSource("local r = game:GetService('RunService'); local p = Instance.new('Part')", {})
        expect(#result.services == 1 and result.services[1].name == "RunService", "service scan")
        expect(#result.instances == 1 and result.instances[1].name == "Part", "instance scan")
    end)
    test("static decode is bounded and non-executing", function()
        local encoded = base64Encode("return 42")
        local result = scanSource("local x = '" .. encoded .. "'", { decode = true })
        expect(#result.decoded == 1 and result.decoded[1].preview == "return 42", "base64 static decode")
    end)
    test("syntax errors are reported without execution", function()
        local result = scanSource("return +", {})
        expect(not result.syntax.ok and result.syntax.error ~= nil, "syntax scan")
    end)
    test("runtime rejects invalid syntax before instrumentation", function()
        local ctx = newRuntime({ instrument = true, silent = true }); local ok, err = runSource(ctx, "local =", "invalid-runtime"); stopRuntime(ctx)
        local runtimeError, instrumented = false, false
        for _, event in ipairs(ctx.events) do if event.kind == "runtime.error" and event.data.phase == "compile" then runtimeError = true elseif event.kind == "instrumentation" or event.kind == "instrumentation.failed" then instrumented = true end end
        expect(not ok and err and runtimeError and not instrumented, "invalid runtime syntax")
        local invalid = newRuntime({ silent = true, duration = 0, instrument = false })
        local invalidOK = runSource(invalid, "local p=newproxy(true); p:Foo(); local =", "invalid-namecall"); stopRuntime(invalid)
        local failed = false; for _, event in ipairs(invalid.events) do if event.kind == "namecall.failed" then failed = true end end
        expect(not invalidOK and not failed, "invalid original is not attributed to namecall rewrite")
    end)
    test("dynamic load limit", function()
        local ctx = newRuntime({ maxDynamic = 2, silent = true, duration = 0 })
        local ok = runSource(ctx, "local a=loadstring('return 1'); local b=loadstring('return 2'); local c,e=loadstring('return 3'); assert(a and b and c == nil and e)", "limit")
        stopRuntime(ctx); expect(ok, "dynamic limit")
    end)
    test("server context", function()
        case([=[ assert(game:GetService("RunService"):IsServer() and not game:GetService("RunService"):IsClient()); assert(game:GetService("Players").LocalPlayer == nil) ]=], { server = true })
    end)
    test("CollectionService and attributes", function()
        case([=[ local p=Instance.new("Part", workspace); p:AddTag("Lab"); p:SetAttribute("x", 7); assert(p:HasTag("Lab") and p:GetAttribute("x") == 7); local cs=game:GetService("CollectionService"); assert(#cs:GetTagged("Lab") == 1); cs:AddTag(p,"ServiceTag"); assert(cs:HasTag(p,"ServiceTag") and table.find(cs:GetTags(p),"ServiceTag")); cs:RemoveTag(p,"ServiceTag"); assert(not cs:HasTag(p,"ServiceTag")) ]=])
    end)
    test("CollectionService Folder tags are idempotent", function()
        case([=[ local f=Instance.new("Folder",workspace); local cs=game:GetService("CollectionService"); cs:AddTag(f,"x"); cs:AddTag(f,"x"); assert(cs:HasTag(f,"x") and #cs:GetTags(f)==1 and #cs:GetTagged("x")==1 and cs:GetCollection("x")[1]==f and table.find(cs:GetAllTags(),"x")); cs:RemoveTag(f,"x"); cs:RemoveTag(f,"x"); assert(not cs:HasTag(f,"x") and #cs:GetTags(f)==0 and #cs:GetTagged("x")==0) ]=])
    end)
    test("gethiddenproperty native-only", function()
        case([=[ local p=Instance.new("Part"); sethiddenproperty(p,"Name","X"); assert(gethiddenproperty(p,"Name") == "X") ]=])
    end)
    test("clipboard and teleport queue are in-memory", function()
        case([=[ setclipboard("x"); assert(getclipboard() == "x"); assert(queue_on_teleport("return 1") == true) ]=])
    end)
    test("collectgarbage mode is restricted", function()
        case([=[ assert(type(collectgarbage("count")) == "number"); local ok=pcall(function() collectgarbage("collect") end); assert(not ok) ]=])
    end)
    test("UserInputService simulated input", function()
        case([=[ local u=game:GetService("UserInputService"); firesignal(u.InputBegan,{KeyCode=Enum.KeyCode.E}); assert(u:IsKeyDown(Enum.KeyCode.E)); firesignal(u.InputEnded,{KeyCode=Enum.KeyCode.E}); assert(not u:IsKeyDown(Enum.KeyCode.E)) ]=])
    end)
    test("event log limit is enforced", function()
        local ctx = newRuntime({ maxEvents = 50, silent = true, duration = 0 })
        local ok = runSource(ctx, "for i=1,100 do print(i) end", "limit"); stopRuntime(ctx)
        expect(ok and #ctx.events <= 50 and ctx.dropped > 0, "event cap")
    end)
    test("base64 unpadded decode", function()
        expect(base64Decode("YQ") == "a", "unpadded base64")
    end)
    test("static URL redaction", function()
        local result = scanSource("local u='https://example.invalid/demo?token=secret'", {})
        expect(#result.urls == 1 and string.find(result.urls[1].url, "<redacted>", 1, true) ~= nil, "URL redaction")
    end)
    test("capture source in compile event", function()
        local ctx = newRuntime({ captureSource = true, silent = true, duration = 0 })
        local ok = runSource(ctx, "return 7", "capture"); stopRuntime(ctx)
        local found = false; for _, event in ipairs(ctx.events) do if event.kind == "compile.root" and event.data.source.text == "return 7" then found = true end end
        expect(ok and found, "source capture")
    end)
    test("R6 character and player containers", function()
        case([=[ local p=game:GetService("Players").LocalPlayer; local c=p.Character; assert(c.PrimaryPart==c:FindFirstChild("HumanoidRootPart")); for _,n in ipairs({"Head","Torso","Left Arm","Right Arm","Left Leg","Right Leg","Humanoid"}) do assert(c:FindFirstChild(n)) end; assert(p:FindFirstChild("Backpack") and p:FindFirstChild("PlayerGui")); assert(game:GetService("Players"):GetPlayerFromCharacter(c)==p) ]=])
    end)
    test("Camera perspective and rays", function()
        case([=[ local c=workspace.CurrentCamera; c.CFrame=CFrame.identity; c.ViewportSize=Vector2.new(800,600); c.FieldOfView=70; local p,on=c:WorldToViewportPoint(Vector3.new(0,0,-10)); assert(on and math.abs(p.X-400)<0.01 and math.abs(p.Y-300)<0.01 and math.abs(p.Z-10)<0.01); local _,behind=c:WorldToScreenPoint(Vector3.new(0,0,10)); assert(not behind); local ray=c:ScreenPointToRay(400,300); assert(typeof(ray)=="Ray" and math.abs(ray.Direction.Z+1)<0.01 and math.abs(ray.Direction.Magnitude-1)<0.01) ]=])
    end)
    test("Model pivot bounds and scale", function()
        case([=[ local m=Instance.new("Model",workspace); local p=Instance.new("Part",m); p.Size=Vector3.new(2,2,2); p.CFrame=CFrame.new(1,2,3); m.PrimaryPart=p; local cf,size=m:GetBoundingBox(); assert(cf.Position==Vector3.new(1,2,3) and size==Vector3.new(2,2,2)); m:PivotTo(CFrame.new(10,0,0)); assert(p.CFrame.Position==Vector3.new(10,0,0)); m:ScaleTo(2); assert(p.Size==Vector3.new(4,4,4) and m:GetScale()==2) ]=])
    end)
    test("Humanoid state damage and movement", function()
        case([=[ local h=game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); local health=0; h.HealthChanged:Connect(function(v) health=v end); h:TakeDamage(20); assert(h.Health==80 and health==80); h:ChangeState(Enum.HumanoidStateType.Jumping); assert(h:GetState()==Enum.HumanoidStateType.Jumping); h:SetStateEnabled(Enum.HumanoidStateType.Seated,false); assert(not h:GetStateEnabled(Enum.HumanoidStateType.Seated)); local done=false; h.MoveToFinished:Connect(function(reached) done=reached end); h:MoveTo(Vector3.new(1,2,3)); assert(done) ]=])
    end)
    test("Player Mouse and executor input simulation", function()
        case([=[ local p=game:GetService("Players").LocalPlayer; local m=p:GetMouse(); assert(typeof(m)=="Instance" and m.ClassName=="Mouse"); local moved=false; m.Move:Connect(function() moved=true end); mousemoveabs(100,200); assert(m.X==100 and m.Y==200 and moved); mousemoverel(5,-10); assert(m.X==105 and m.Y==190); keypress("E"); assert(game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.E)); assert(#game:GetService("UserInputService"):GetKeysPressed()==1); keyrelease("E"); assert(not game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.E)); mouse1press(); assert(game:GetService("UserInputService"):IsMouseButtonPressed(Enum.UserInputType.MouseButton1)); mouse1release(); assert(not game:GetService("UserInputService"):IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) ]=])
    end)
    test("touch simulation and connection controls", function()
        case([=[ local a=Instance.new("Part",workspace); local b=Instance.new("Part",workspace); local n=0; local c=a.Touched:Connect(function(other) if other==b then n+=1 end end); disableconnection(c); firetouchinterest(a,b,1); assert(n==0 and #a:GetTouchingParts()==1); enableconnection(c); firesignal(a.Touched,b); assert(n==1 and isconnectionenabled(c)); firetouchinterest(a,b,0); assert(#a:GetTouchingParts()==0); local x=getsignalarguments(a.Touched); assert(x==b) ]=])
    end)
    test("CollectionService tag signals and GetAllTags", function()
        case([=[ local cs=game:GetService("CollectionService"); local p=Instance.new("Part",workspace); local added,removed=false,false; cs:GetInstanceAddedSignal("LabTag"):Connect(function(i) if i==p then added=true end end); cs:GetInstanceRemovedSignal("LabTag"):Connect(function(i) if i==p then removed=true end end); p:AddTag("LabTag"); task.wait(0.08); assert(added and table.find(cs:GetAllTags(),"LabTag")); p:RemoveTag("LabTag"); task.wait(0.08); assert(removed and #cs:GetTagged("LabTag")==0) ]=], { duration = 0.2 })
    end)
    test("StarterGui and Lighting offline services", function()
        case([=[ local g=game:GetService("StarterGui"); g:SetCore("Lab",42); assert(g:GetCore("Lab")==42); g:SetCoreGuiEnabled(Enum.CoreGuiType.Chat,false); assert(not g:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)); local l=game:GetService("Lighting"); l:SetMinutesAfterMidnight(90); assert(l:GetMinutesAfterMidnight()==90 and l.TimeOfDay=="01:30:00") ]=])
    end)
    test("ContentProvider simulated preload", function()
        case([=[ local got=false; game:GetService("ContentProvider"):PreloadAsync({"rbxassetid://1"},function(asset,status) got=asset=="rbxassetid://1" and status==Enum.AssetFetchStatus.Success end); assert(got) ]=])
    end)
    test("GuiObject input events are emulated and auditable", function()
        local ctx = case([=[ local f=Instance.new("Frame"); local b=Instance.new("TextButton"); local n=0; f.InputBegan:Connect(function() n+=1 end); b.InputBegan:Connect(function() n+=1 end); firesignal(f.InputBegan); firesignal(b.InputBegan); assert(n==2 and typeof(f.InputEnded)=="RBXScriptSignal" and typeof(b.InputChanged)=="RBXScriptSignal") ]=])
        local connections = 0; for _, event in ipairs(ctx.events) do if event.kind == "signal.connect" and event.data.name == "InputBegan" then connections += 1 end end; expect(connections == 2, "GuiObject signal audit")
    end)
    test("EncodingService Zstd buffers are emulated and audited", function()
        local ctx = case([=[ local s=game:GetService("EncodingService"); local raw="runtime-buffer"; local encoded=s:CompressBuffer(buffer.fromstring(raw),Enum.CompressionAlgorithm.Zstd); assert(typeof(encoded)=="buffer" and buffer.tostring(s:DecompressBuffer(encoded,Enum.CompressionAlgorithm.Zstd))==raw) ]=])
        local compress, decompress = false, false; for _, event in ipairs(ctx.events) do if event.kind == "crypt.compress" and event.data.format == "zstd" then compress = true elseif event.kind == "crypt.decompress" and event.data.format == "zstd" then decompress = true end end; expect(compress and decompress, "EncodingService runtime evidence")
    end)
    test("Zstd gzip brotli zlib and bit aliases", function()
        case([=[ local s=string.rep("abc",100); for _,n in ipairs({"zstd","gzip","brotli","zlib"}) do local c=crypt[n.."compress"](s); assert(crypt[n.."decompress"](c)==s) end; assert(zstddecompress(zstdcompress(s))==s); assert(bit.byteswap(0x01020304)==0x04030201); assert(bit.band(7,3)==3) ]=])
    end)
    test("console headless and executor aliases", function()
        local ctx = case([=[ rconsolecreate(); rconsoleprint("hello"); consolewarn("warn"); rconsoleclear(); assert(rconsoleinput()==nil); assert(getregistry()==getreg() and #get_instances()==#getinstances()); assert(isexecutorclosure(getgenv)); assert(not isdeltafunction(function() end)); assert(getidentity()==2); assert(get_fps_cap()==60); set_fps_cap(75); assert(getfpscap()==75); queueonteleport("return 1"); clearteleportqueue() ]=])
        local found = false; for _, event in ipairs(ctx.events) do if event.kind == "console" and event.data.message == "hello" then found = true end end; expect(found, "console journal")
    end)
    test("decompile and hashes use known local source only", function()
        case([=[ local m=Instance.new("ModuleScript"); m.Source="return 42"; assert(decompile(m)=="return 42" and #getscripthash(m)==64); local f=getscriptclosure(m); assert(f() == 42 and #getfunctionhash(f)==64); assert(decompile(function() end)==nil); assert(getscriptclosure(script)~=nil) ]=])
    end)
    test("cache tracking and explicit unsupported APIs", function()
        case([=[ local p=Instance.new("Part"); assert(cache.iscached(p)); cache.invalidate(p); assert(not cache.iscached(p)); local a=pcall(function() cache.replace(p,p) end); local b=gethwid(); local c=pcall(function() WebSocket.connect("wss://example.invalid") end); assert(not a and #b==64 and not c) ]=])
    end)
    test("static call graph lookups assets and risk", function()
        local result = scanSource([=[local x=game:GetService("RunService"); local p=workspace:WaitForChild("PartA"); local a="rbxassetid://123"; local z=string.char(65,66); local y=loadstring("return 1")]=], {})
        expect(#result.calls >= 4 and #result.lookups == 1 and #result.assets == 1, "static graph")
        expect(result.risk.score >= 25 and #result.obfuscation > 0, "risk heuristics")
        local repeated = scanSource("while true do\n print(1)\n print(2)\n print(3)\n break\nend", {})
        expect(#repeated.loops == 1 and repeated.metrics.unconditionalLoops == 1 and repeated.metrics.maxRepeatedCalls == 3, "loop and repeated call metrics")
        expect(repeated.calls[1].count == 3 and #repeated.calls[1].lines == 3, "call occurrence counts")
    end)
    test("static interpolation and VM identifiers are indicators", function()
        local result = scanSource([=[local x=`hello {1+2}`; local LuraphContinue=function() end; local y=string.byte("x")]=], {})
        expect(result.metrics.interpolations == 1 and #result.obfuscation >= 2, "interpolation and VM indicators")
    end)
    test("dynamic and module event origins", function()
        local ctx = case([=[ local m=Instance.new("ModuleScript",game:GetService("ReplicatedStorage")); m.Name="OriginModule"; m.Source="print('module-origin'); return true"; require(m); local f=assert(loadstring("print('dynamic-origin')","dynamic-origin")); f() ]=])
        local module, dynamic = false, false
        for _, event in ipairs(ctx.events) do if event.kind == "output" and event.data.message == "module-origin" and event.origin and string.find(event.origin, "OriginModule", 1, true) then module = true end; if event.kind == "output" and event.data.message == "dynamic-origin" and event.origin == "dynamic-origin" then dynamic = true end end
        expect(module and dynamic, "origin journal")
    end)
    test("event cap retains final summary", function()
        local ctx = newRuntime({ maxEvents = 50, silent = true, duration = 0 })
        runSource(ctx, "for i=1,100 do print(i) end", "limit"); stopRuntime(ctx); emit(ctx, "runtime.done", { ok = true, dropped = ctx.dropped })
        expect(#ctx.events == 50 and ctx.events[#ctx.events].kind == "runtime.done" and ctx.events[#ctx.events].data.logLimit and ctx.events[#ctx.events].data.dropped == ctx.dropped, "final event cap")
    end)
    test("archive reference deduplicates 19 labels", function()
        local data = reference(); expect(data.registered == 19 and #data.environments == 19 and data.markers == 111 and data.sourceExecuted == false, "reference inventory")
        local seen = {}; for _, entry in ipairs(data.environments) do expect(not seen[entry.name], "duplicate reference label"); seen[entry.name] = true end
    end)
    test("local Actor enumeration", function()
        case([=[ local a=Instance.new("Actor",workspace); local d=Instance.new("Actor"); assert(#getactors()==2 and #getdeletedactors()==1); assert(getcurrentactor()==nil); assert(getactorfromthread(coroutine.running())==nil) ]=])
    end)
    test("Delta compatibility namespace is explicitly local", function()
        case([=[ assert(Delta.version()==getexecutorversion() and Delta.get_platform()=="offline"); assert(not Delta.is_android() and not Delta.is_ios() and Delta.roblox_version()==nil) ]=])
    end)
    test("getobjects loads a virtual local model", function()
        local ctx = newRuntime({ silent = true, duration = 0 }); local part = roblox.Instance.new("Part"); part.Name = "ModelPart"; ctx.vfs.write("model.rbxm", roblox.serializeModel({ part }))
        local ok = runSource(ctx, [=[ local objects=getobjects(getcustomasset("model.rbxm")); assert(#objects==1 and objects[1].Name=="ModelPart") ]=], "model")
        stopRuntime(ctx); expect(ok, "virtual model load")
    end)
    test("filtergc known hash and environment", function()
        case([=[ local fn=assert(loadstring("return 1","filter")); local h=getfunctionhash(fn); assert(h and #filtergc("function",{Hash=h})>=1); assert(#filtergc("function",{Environment=getfenv(fn)})>=1); assert(type(dumpstring(fn))=="string") ]=])
    end)
    test("thread and script environment introspection", function()
        case([=[ assert(getscriptfromthread(coroutine.running())==script); assert(type(gettenv())=="table"); assert(getmenv(script)==gettenv()) ]=])
    end)
    test("getinfo function and stack levels with option filtering", function()
        case([=[ local function foo() local i=getinfo(); assert(i.func==foo and i.name=="foo"); local j=getinfo(2); assert(j.func==bar); local k=debug.getinfo(foo,"n"); assert(k.name=="foo" and k.func==nil); local f=getinfo(foo,"f"); assert(f.func==foo and f.name==nil); end; function bar() foo() end; bar() ]=])
    end)

    test("native library identities and vector anti-tamper compatibility", function()
        case([=[ assert(rawequal(string.byte,("A").byte) and rawequal(string.sub,("A").sub) and not rawequal(string.byte,string.char)); assert(typeof(vector.create(1,2,3))=="vector") ]=])
        case([=[ assert(rawequal(string.byte,("A").byte) and string.sub==("A").sub and typeof(vector.create(1,2,3))=="Vector3" and typeof(Vector3.new(1,2,3))=="Vector3") ]=], { antiTamper = true })
    end)
    test("audit proxies preserve Instance semantics", function()
        local ctx = case([=[ local p=Instance.new("Part"); assert(typeof(p)=="Instance" and type(p)=="userdata" and getmetatable(p)==false); p.Name="Audit"; assert(p.Name=="Audit" and gethiddenproperty(p,"Name")=="Audit" and rawequal(p,p)); assert(p:GetFullName():find("Audit")) ]=])
        local read, write, call = false, false, false
        for _, event in ipairs(ctx.events) do if event.kind == "instance.read" then read = true elseif event.kind == "instance.write" then write = true elseif event.kind == "instance.call" then call = true end end
        expect(read and write and call and ctx.auditCalls > 0, "proxy audit journal")
    end)
    test("offline identity profile and viewport", function()
        case([=[ assert(game.PlaceId==123 and game.GameId==456 and game.JobId=="job" and game.CreatorId==789 and game.PlaceVersion==7); local p=game:GetService("Players").LocalPlayer; assert(p.UserId==42 and p.Name=="Tester" and p.DisplayName=="Test Display" and p.MembershipType==Enum.MembershipType.Premium); assert(workspace.CurrentCamera.ViewportSize==Vector2.new(800,600) and getfpscap()==75); assert(version()=="test-version" and Delta.roblox_version()=="test-version") ]=], { profile = { placeId = 123, gameId = 456, jobId = "job", creatorId = 789, placeVersion = 7, userId = 42, username = "Tester", displayName = "Test Display", membershipType = "Premium", viewportWidth = 800, viewportHeight = 600, fps = 75, robloxVersion = "test-version" } })
    end)
    test("Sound and AnimationTrack state", function()
        case([=[ local s=Instance.new("Sound"); s:Play(); assert(s.Playing and s.IsPlaying); s:Pause(); assert(s.IsPaused); s:Stop(); assert(not s.IsPlaying); local a=Instance.new("Animation"); a.Name="A"; local h=game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); local t=h:LoadAnimation(a); assert(t.Animation==a); t:Play(); assert(t.IsPlaying and #h:GetPlayingAnimationTracks()==1); t:AdjustSpeed(2); assert(t.Speed==2); t:Stop(); assert(not t.IsPlaying) ]=])
    end)
    test("Pathfinding direct route and AABB detour", function()
        case([=[ local p=game:GetService("PathfindingService"):CreatePath(); p:ComputeAsync(Vector3.new(0,5,0),Vector3.new(10,5,0)); assert(p.Status==Enum.PathStatus.Success and #p:GetWaypoints()==2); local wall=Instance.new("Part",workspace); wall.Size=Vector3.new(1,5,8); wall.CFrame=CFrame.new(5,5,0); local q=game:GetService("PathfindingService"):CreatePath(); q:ComputeAsync(Vector3.new(0,5,0),Vector3.new(10,5,0)); assert(q.Status==Enum.PathStatus.Success and #q:GetWaypoints()==3) ]=])
    end)
    test("LogService and ContextActionService", function()
        case([=[ local logs=game:GetService("LogService"); print("feature-log"); assert(#logs:GetLogHistory()>0); logs:ClearOutput(); assert(#logs:GetLogHistory()==0); local cas=game:GetService("ContextActionService"); cas:BindAction("Lab",function(n,state) return n end,true,Enum.KeyCode.E); assert(cas:GetButton("Lab") and cas:CallFunction("Lab",Enum.UserInputState.Begin)=="Lab"); cas:UnbindAction("Lab"); assert(cas:GetButton("Lab")==nil) ]=])
    end)
    test("settings and offline service defaults", function()
        case([=[ assert(settings().Rendering.ClassName=="RenderSettings" and settings().Physics.ClassName=="PhysicsSettings"); assert(settings().Rendering.QualityLevel==Enum.QualityLevel.Automatic); settings().Rendering.QualityLevel=Enum.QualityLevel.Level10; assert(settings().Rendering.QualityLevel==Enum.QualityLevel.Level10); assert(UserSettings():GetService("UserGameSettings").MasterVolume==1); assert(game:GetService("MarketplaceService"):UserOwnsGamePassAsync(42,1)==false); assert(game:GetService("BadgeService"):UserHasBadgeAsync(42,1)==false); assert(#game:GetService("Teams"):GetTeams()==0); assert(DateTime.fromUniversalTime(2020,1,2,3,4,5).UnixTimestamp>0) ]=])
    end)
    test("static anti-tamper and timing indicators", function()
        local result = scanSource([=[ local a=getfenv(); local b=debug.info(1,"s"); local c=os.clock(); local d=getmetatable(game); local e="Anti-Tamper"; local f=LPH_CRASH ]=], {})
        local kinds = {}; for _, item in ipairs(result.antiTamper) do kinds[item.kind] = true end
        expect(kinds.api and kinds.debug and kinds.timing and kinds.metatable and kinds.message and kinds.vm_marker, "anti-tamper categories")
    end)
    test("archived API catalog and status", function()
        local all = apiCatalog(); expect(all.classCount == 903 and all.totals.functions == 3150 and all.totals.events == 1067 and all.totals.callbacks == 18, "catalog totals")
        local part = apiCatalog("Part"); local status = {}; for _, member in ipairs(part.members) do status[member.name] = member.status end
        expect(status.GetPropertyChangedSignal == "emulated" and status.Clone == "emulated" and status.Touched == "emulated", "catalog status")
    end)
    test("reconstruction groups evidence and captures source", function()
        local output = reconstruct({ target = "demo\nprint('unsafe')", source = { sha256 = "hash", text = "return 42" }, static = { syntax = { ok = true }, calls = {}, antiTamper = {} }, events = { { id = 1, kind = "global.call", data = { name = "demo" } }, { id = 2, kind = "compile.dynamic", data = { name = "dynamic", source = { sha256 = "dynamic-hash", text = "return 7" } } } }, summary = { ok = true } })
        expect(string.find(output, "BEGIN CAPTURED SOURCE", 1, true) and string.find(output, "-- return 42", 1, true) and string.find(output, "CAPTURED DYNAMIC SOURCES: 1", 1, true) and string.find(output, "-- return 7", 1, true) and string.find(output, "EVENT GROUPS", 1, true) and string.find(output, "CHRONOLOGICAL TRACE", 1, true), "reconstruction sections")
        expect(not string.find(output, "\nprint('unsafe')", 1, true), "reconstruction header remains a comment")
    end)
    test("anti-tamper compatibility is opt-in and logged", function()
        local ctx = newRuntime({ silent = true, duration = 0, antiTamper = true }); local ok = runSource(ctx, [=[ error("Anti-Tamper"); return 42 ]=], "anti"); stopRuntime(ctx)
        local message, suppressed = false, false; for _, event in ipairs(ctx.events) do if event.kind == "anti_tamper.message" then message = true elseif event.kind == "anti_tamper.suppressed" then suppressed = true end end
        expect(ok and message and suppressed, "opt-in anti-tamper")
    end)

    test("default journal keeps more than legacy event caps", function()
        local ctx = newRuntime({ silent = true, duration = 0 }); local ok = runSource(ctx, "for i=1,1200 do print(i) end", "volume"); stopRuntime(ctx)
        expect(ok and ctx.options.maxEvents == 0 and ctx.dropped == 0 and #ctx.events >= 1200, "unlimited event journal")
    end)
    test("full arguments returns nested values and long strings", function()
        local ctx = case([=[ local b=Instance.new("BindableEvent"); local got; b.Event:Connect(function(...) got={...} end); b:Fire(1,2,3,4,5,6,7,8,9,10,11,12); assert(got[12]==12); local t={}; for i=1,40 do t[i]=i end; b:Fire(t,string.rep("x",2000)); assert(#got[1]==40 and #got[2]==2000) ]=])
        local found = false; for _, event in ipairs(ctx.events) do if event.kind == "signal.fire" and event.data.args and event.data.args[1] and native.type(event.data.args[1]) == "table" and #event.data.args[1] == 40 and #event.data.args[2] == 2000 then found = true end end
        expect(found, "full nested event data")
    end)
    test("function entry instrumentation preserves source and arguments", function()
        local ctx = case([=[ local function foo(a,b) return a+b end; local x=function(v) return v end; assert(foo(1,2)==3 and x(4)==4) ]=])
        local foo, x = false, false; for _, event in ipairs(ctx.events) do if event.kind == "script.call" and event.data.name == "foo" and event.data.args[1] == 1 and event.data.args[2] == 2 then foo = true elseif event.kind == "script.call" and event.data.name == "x" and event.data.args[1] == 4 then x = true end end
        expect(foo and x and ctx.rootFunction, "instrumented function entries")
    end)
    test("remote payloads and unreliable remotes are audited", function()
        local ctx = case([=[ local p=game:GetService("Players").LocalPlayer; local e=Instance.new("RemoteEvent",game:GetService("ReplicatedStorage")); local got; e.OnServerEvent:Connect(function(player,...) assert(player==p); got={...} end); e:FireServer(1,2,3,4,5,6,7,8,9,10,11,12); assert(got[12]==12); e.OnClientEvent:Connect(function(v) got=v end); e:FireClient(p,42); assert(got==42); local u=Instance.new("UnreliableRemoteEvent"); u.OnServerEvent:Connect(function(player,v) got=v end); u:FireServer(77); assert(got==77); local f=Instance.new("RemoteFunction"); f.OnServerInvoke=function(player,a,b) assert(player==p); return a,b end; local a,b=f:InvokeServer(7,8); assert(a==7 and b==8); f.OnClientInvoke=function(v) return v+1 end; assert(f:InvokeClient(p,41)==42) ]=])
        local payload, unreliable, returns = false, false, false; for _, event in ipairs(ctx.events) do if event.kind == "remote.fireServer" and event.data.argsCount == 12 and event.data.args[12] == 12 then payload = true end; if event.kind == "remote.fireServer" and event.data.instance.class == "UnreliableRemoteEvent" then unreliable = true end; if event.kind == "remote.return" and event.data.returnCount == 2 then returns = true end end
        expect(payload and unreliable and returns, "remote audit data")
    end)
    test("instance lifecycle clone and hierarchy events", function()
        local ctx = case([=[ local f=Instance.new("Folder",workspace); local p=Instance.new("Part"); local added,removed,destroyed=false,false,false; f.ChildAdded:Connect(function(c) if c==p then added=true end end); f.ChildRemoved:Connect(function(c) if c==p then removed=true end end); p.Destroying:Connect(function() destroyed=true end); p.Parent=f; assert(added); local c=p:Clone(); assert(c~=p and c.Parent==nil); p:Destroy(); assert(removed and destroyed and p.Name=="Part" and p.Parent==nil) ]=])
        local clone, destroy = false, false; for _, event in ipairs(ctx.events) do if event.kind == "instance.clone" then clone = true elseif event.kind == "instance.destroy" then destroy = true end end
        expect(clone and destroy, "lifecycle journal")
    end)
    test("destroyed Instance retains readable attributes", function()
        case([=[ local p=Instance.new("Part"); p:SetAttribute("_atkMk",77); p:Destroy(); assert(p:GetAttribute("_atkMk")==77 and p:GetAttributes()._atkMk==77 and p:GetAttribute("missing")==nil); local f=Instance.new("Folder"); local c=Instance.new("Part",f); c:SetAttribute("child",42); f:Destroy(); assert(c:GetAttribute("child")==42) ]=])
    end)
    test("Position CFrame synchronization and ray filters", function()
        case([=[ local p=Instance.new("Part",workspace); p.CFrame=CFrame.new(1,2,3)*CFrame.Angles(0,0.5,0); assert(p.Position==Vector3.new(1,2,3)); p.Position=Vector3.new(4,5,6); assert(p.CFrame.Position==Vector3.new(4,5,6) and math.abs(p.CFrame.LookVector.X+math.sin(0.5))<0.001); local params=RaycastParams.new(); params:AddToFilter(p); p.CFrame=CFrame.new(0,10,0); assert(workspace:Raycast(Vector3.new(0,10,-5),Vector3.new(0,0,10),params)==nil) ]=])
    end)
    test("AES CBC and CTR known vectors with explicit keys", function()
        case([=[ local z=string.rep(string.char(0),16); local expected="66e94bd4ef8a2c3b884cfa59ca342b2e"; local c=crypt.encrypt(z,z,z,"CBC"); assert(string.sub(crypt.hexencode(crypt.base64decode(c)),1,32)==expected); assert(crypt.decrypt(c,z,z,"CBC")==z); local k=crypt.hexdecode("2b7e151628aed2a6abf7158809cf4f3c"); local iv=crypt.hexdecode("f0f1f2f3f4f5f6f7f8f9fafbfcfdfeff"); local plain=crypt.hexdecode("6bc1bee22e409f96e93d7e117393172a"); local ctr=crypt.encrypt(plain,k,iv,"CTR"); assert(ctr==base64encode(crypt.hexdecode("874d6191b620e3261bef6864990db6ce"))); assert(crypt.decrypt(ctr,k,iv,"CTR")==plain); assert(crypt.xor(crypt.xor("abc","k"),"k")=="abc") ]=])
    end)
    test("profile executor identity and headless activity", function()
        case([=[ local n,v=identifyexecutor(); assert(n=="ProfileExecutor" and v=="9.1" and getplatform()=="Android" and is_android() and gethwid()=="offline-hwid" and getthreadidentity()==7 and isrbxactive()) ]=], { profile = { executorName = "ProfileExecutor", executorVersion = "9.1", platform = "Android", hwid = "offline-hwid", identity = 7, active = true } })
    end)
    test("limited global hooks and namecall context", function()
        case([=[ getgenv().demoHook=function() return 1 end; local old=demoHook; hookfunction(old,function() return 2 end); assert(demoHook()==2 and isfunctionhooked(old)); restorefunction(old); assert(demoHook()==1); local b=Instance.new("BindableFunction"); b.OnInvoke=function() return getnamecallmethod() end; assert(b:Invoke()=="Invoke") ]=])
    end)
    test("generic namecall rewrite preserves keyword boundaries and context", function()
        local source = [=[local p=newproxy(true); local mt=getmetatable(p); mt.__namecall=function(self,...) local m=getnamecallmethod(); if m=="Foo" then return m,... end; return m end; if p:Foo(7) then local a,b=p:Foo(8); assert(a=="Foo" and b==8) end; assert(getnamecallmethod()==nil)]=]
        local ctx = case(source, { instrument = false })
        local rewritten = false; for _, event in ipairs(ctx.events) do if event.kind == "namecall.instrumentation" and event.data.calls == 2 then rewritten = true end end
        expect(rewritten, "automatic namecall rewrite")
    end)
    test("capped observer preserves terminal output and dynamic source", function()
        local ctx = newRuntime({ maxEvents = 8, silent = true, duration = 0, instrument = false })
        local ok = runSource(ctx, [=[for i=1,100 do string.sub("abc",1,1) end; print("after-cap"); local f=loadstring("return 42","capped-dynamic"); assert(f()==42); pcall(function() game:HttpGet("https://example.invalid/cap") end)]=], "cap")
        stopRuntime(ctx); expect(ok and ctx.dropped > 0 and ctx.observedDynamic == 1 and #ctx.observedDynamicEvents == 1 and ctx.observedDynamicEvents[1].data.source.text == "return 42", "capped dynamic")
        expect(#ctx.observedOutputs == 1 and ctx.observedOutputs[1].data.message == "after-cap" and ctx.recentCalls[#ctx.recentCalls] ~= nil, "capped output and recent calls")
        local blocked = false; for _, event in ipairs(ctx.observedSpecial) do if event.kind == "http.blocked" then blocked = true end end; expect(blocked, "capped HTTP observation")
    end)
    test("compact native single-return calls preserve values and hooks", function()
        local ctx = newRuntime({ maxEvents = 8, silent = true, duration = 0, instrument = false })
        local ok = runSource(ctx, [=[for i=1,50 do string.sub("abc",1,1) end; assert(select("#",string.sub("abc",1,1))==1 and math.floor(1.9)==1 and bit32.bxor(7,3)==4); local b=buffer.create(2); assert(select("#",buffer.writeu8(b,0,7))==0 and buffer.readu8(b,0)==7); assert(select("#",string.byte("abc",1,3))==3); local old=math.floor; hookfunction(old,function() return 99 end); assert(math.floor(1.9)==99); restorefunction(old); assert(math.floor(2.9)==2)]=], "fast-cap")
        stopRuntime(ctx); expect(ok and ctx.auditCounts["math.floor"] >= 3 and ctx.dropped > 0, "compact native calls")
    end)
    test("FindService embedded NUL is explicitly normalized offline", function()
        local ctx = case([=[assert(game:FindService("Workspace\0suffix")==workspace); assert(game:FindService("SessionCheckService\0")==nil)]=], { instrument = false })
        local found = 0; for _, event in ipairs(ctx.events) do if event.kind == "service.name.normalized" then found += 1; expect(event.data.raw ~= event.data.normalized, "raw and normalized service names") end end
        expect(found == 2, "service normalization evidence")
    end)
    test("DataStore option metadata is local and auditable", function()
        local ctx = case([=[for _,n in ipairs({"DataStoreIncrementOptions","DataStoreSetOptions"}) do local o=Instance.new(n); assert(next(o:GetMetadata())==nil); o:SetMetadata({tag="offline"}); assert(o:GetMetadata().tag=="offline") end]=], { instrument = false })
        local found = 0; for _, event in ipairs(ctx.events) do if event.kind == "datastore.metadata" then found += 1 end end
        expect(found == 2, "DataStore metadata events")
    end)
    test("non-string runtime errors preserve structured evidence", function()
        local ctx = newRuntime({ silent = true, duration = 0, instrument = false })
        local ok = runSource(ctx, [=[error({code=42},0)]=], "structured-error"); stopRuntime(ctx)
        local found = false; for _, event in ipairs(ctx.terminalEvents) do if event.kind == "runtime.error" and event.data.errorType == "table" and event.data.errorValue.code == 42 then found = true end end
        expect(not ok and found, "structured runtime error")
    end)
    test("nested static decoding and string.char extraction", function()
        local inner = base64Encode("return 42"); local outer = base64Encode(inner); local result = scanSource("local x='" .. outer .. "'; local y=string.char(72,101,108,108,111)", { decode = true, captureSource = true })
        expect(#result.decoded >= 2 and result.decoded[1].scan and result.decoded[1].scan.decoded[1].preview == "return 42", "nested base64")
        local chars = false; for _, entry in ipairs(result.decoded) do if entry.kind == "string.char" and entry.text == "Hello" then chars = true end end
        expect(chars, "string.char extraction")
    end)
    test("base64 whitespace and URL-safe input", function()
        expect(base64Decode("Y Q==") == "a" and base64Decode("YQ") == "a" and base64Decode("-_8=") == string.char(251,255), "base64 normalization")
    end)
    test("typed generic functions and return values are instrumented", function()
        local ctx = case([=[ local function typed(a: number, b: string?): (number, string) if a>0 then return a,'ok' end; return 0,'no' end; local function generic<T>(v: T): T return v end; local function implicit(x: number): () local y=x+1 end; local a,b=typed(2,nil); assert(a==2 and b=='ok' and generic(7)==7); implicit(1) ]=])
        local typed, generic, implicit = false, false, false
        for _, event in ipairs(ctx.events) do if event.kind == "script.return" then if event.data.name == "typed" and event.data.values[1] == 2 and event.data.values[2] == "ok" then typed = true elseif event.data.name == "generic" and event.data.values[1] == 7 then generic = true elseif event.data.name == "implicit" and event.data.implicit and event.data.returnCount == 0 then implicit = true end end end
        expect(typed and generic and implicit, "typed function entry and returns")
    end)
    test("deep and cyclic values preserve a bounded JSON graph", function()
        local ctx = case([=[ local root={}; local current=root; for i=1,300 do current.next={i=i}; current=current.next end; current.back=root; local x={}; x.self=x; print(root,x); assert(root.next.i==1 and x.self==x); return root ]=])
        local deep, cyclic = false, false
        for _, event in ipairs(ctx.events) do if event.kind == "output" and event.data.args[1] and event.data.args[1].type == "table-graph" and #event.data.args[1].nodes == 301 then deep = true end; if event.kind == "output" and event.data.args[2] and event.data.args[2].type == "table-graph" and #event.data.args[2].nodes == 1 then cyclic = true end end
        expect(deep and cyclic and serde.encode("json", ctx.events), "deep and cyclic evidence")
    end)
    test("AES-GCM known vectors and authentication failure", function()
        case([=[ local k=string.rep(string.char(0),16); local n=string.rep(string.char(0),12); local p=string.rep(string.char(0),16); local c=crypt.encrypt(p,k,n,'GCM'); local raw=base64decode(c); assert(crypt.hexencode(raw)=='0388dace60b6a392f328c2b971b2fe78ab6e47d42cec13bdf53a67b21257bddf'); assert(crypt.decrypt(c,k,n,'GCM')==p); local empty=crypt.encrypt('',k,n,'GCM'); assert(crypt.hexencode(base64decode(empty))=='58e2fccefa7e3061367f1d57a4e7455a'); local bad=string.sub(raw,1,31)..string.char(bit32.bxor(string.byte(raw,32),1)); assert(not pcall(function() crypt.decrypt(bad,k,n,{mode='GCM',raw=true}) end)) ]=])
    end)
    test("AES-GCM AAD standard vector", function()
        case([=[ local k=crypt.hexdecode('feffe9928665731c6d6a8f9467308308'); local n=crypt.hexdecode('cafebabefacedbaddecaf888'); local a=crypt.hexdecode('feedfacedeadbeeffeedfacedeadbeefabaddad2'); local p=crypt.hexdecode('d9313225f88406e5a55909c5aff5269a86a7a9531534f7da2e4c303d8a318a721c3c0c95956809532fcf0e2449a6b525b16aedf5aa0de657ba637b39'); local expected='42831ec2217774244b7221b784d0d49ce3aa212f2c02a4e035c17e2329aca12e21d514b25466931c7d8f6a5aac84aa051ba30b396a0aac973d58e0915bc94fbc3221a5db94fae95ae7121a47'; local c=crypt.encrypt(p,k,n,{mode='GCM',aad=a}); assert(crypt.hexencode(base64decode(c))==expected and crypt.decrypt(c,k,n,{mode='GCM',aad=a})==p) ]=])
    end)
    test("anti-tamper identity metatables hooks and debug source", function()
        local ctx = case([=[ assert(getmetatable(game)=='The metatable is locked' and getrawmetatable(game).__namecall~=nil); assert(getthreadidentity()==7); setthreadidentity(8); assert(getthreadidentity()==8 and identifyexecutor()=='Executor' and getrobloxversion()~=nil and game.PlaceId~=0); local old=string.lower; hookfunction(old,function(s) return 'hook:'..s end); assert(old('x')=='hook:x'); restorefunction(old); assert(old('X')=='x' and iscclosure(print) and debug.info(print,'s')=='[C]'); local function foo() return debug.info(1,'s') end; local s=foo(); assert(s:find('Target') and not s:find('stdin') and not s:find('[string',1,true)) ]=], { antiTamper = true })
        local probe = false; for _, event in ipairs(ctx.events) do if event.kind == "anti_tamper.probe" then probe = true end end
        expect(probe, "anti-tamper probes logged")
    end)
    test("virtual file creation and content remain in evidence", function()
        local ctx = case([=[ writefile('evidence.txt',string.rep('v',2000)); appendfile('evidence.txt','tail'); assert(readfile('evidence.txt')==string.rep('v',2000)..'tail') ]=])
        local write, append = false, false
        for _, event in ipairs(ctx.events) do if event.kind == "vfs.write" and event.data.value == string.rep("v", 2000) then write = true elseif event.kind == "vfs.append" and event.data.value == "tail" then append = true end end
        expect(write and append, "virtual file contents")
    end)
    test("static headers and claims are separate from code evidence", function()
        local result = scanSource("-- protected by GenericTool v9\n-- hookfunction()\nlocal s='loadstring()'; local a='AES'", {})
        local header, hook, algorithm = false, false, false
        for _, entry in ipairs(result.evidence) do if entry.kind == "header" and entry.confidence == "claim" and string.find(entry.detail, "GenericTool", 1, true) then header = true end; if entry.kind == "api" and entry.name == "hookfunction" then hook = true end; if entry.kind == "algorithm-claim" and entry.name == "aes" then algorithm = true end end
        expect(header and algorithm and not hook and result.commentCount == 2 and not result.counts.hookfunction, "comment/header separation")
    end)
    test("static aliases and constant folding are generic", function()
        local result = scanSource([=[local sc=string.char; local bx=bit32.bxor; local a=sc(65,66)..sc(67); local b=string.char(bit32.bxor(65,1),66); local c=string.rep('x',3)]=], { decode = true })
        local combined, bitwise, falseAlias = false, false, false
        for _, entry in ipairs(result.decoded) do if entry.kind == "constant-concat" and entry.preview == "ABC" then combined = true end; if entry.kind == "string.char" and entry.preview == "@B" then bitwise = true end end
        for _, entry in ipairs(result.evidence) do if entry.kind == "alias" and (entry.name == "a=string.char" or entry.name == "b=string.char") then falseAlias = true end end
        expect(combined and bitwise and not falseAlias and result.metrics.aliases == 2, "alias and pure fold")
    end)
    test("base32 and ASCII85 static transforms", function()
        local result = scanSource([=[local a='MZXW6YTBOI======'; local b='<~9jqo^~>'; local c='hello%20world']=], { decode = true })
        local b32, b85, percent = false, false, false
        for _, entry in ipairs(result.decoded) do if entry.kind == "base32" and entry.preview == "foobar" then b32 = true elseif entry.kind == "ascii85" and entry.preview == "Man " then b85 = true elseif entry.kind == "percent" and entry.preview == "hello world" then percent = true end end
        expect(b32 and b85 and percent, "generic encoding transforms")
    end)
    test("ordinary text and alphabet literals are not forced into base64", function()
        local result = scanSource([=[local a='hello world'; local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/']=], { decode = true })
        expect(#result.decoded == 0 and #result.encoded == 0, "base64 false positives")
        local alphabet = false; for _, entry in ipairs(result.evidence) do if entry.kind == "alphabet" then alphabet = true end end; expect(alphabet, "alphabet evidence")
    end)
    test("static pipeline distinguishes candidate from successful transform", function()
        local encoded = base64Encode("return 42"); local candidate = scanSource("local x='" .. encoded .. "'", {}); local success = scanSource("local x='" .. encoded .. "'", { decode = true })
        expect(#candidate.decoded == 0 and #candidate.pipeline == 1 and candidate.pipeline[1].status == "candidate", "candidate status")
        expect(#success.decoded == 1 and success.pipeline[1].status == "success" and success.pipeline[1].outputSha256 == sha256("return 42"), "success provenance")
    end)
    test("Zstd base64 pipeline and raw binary detection", function()
        local raw = serde.compress("zstd", "return 42"); local encoded = base64Encode(raw); local result = scanSource("local x=base64.decode('" .. encoded .. "')", { decode = true })
        local zstd = false; for _, edge in ipairs(result.pipeline) do if edge.method == "decompress:zstd" and edge.status == "success" and edge.outputBytes == 9 then zstd = true end end
        expect(zstd and result.decoded[1].scan.decoded[1].preview == "return 42", "nested zstd")
        local binary = scanSource(raw, { decode = true }); expect(binary.syntax.skipped and binary.decoded[1].kind == "decompress:zstd", "raw binary magic")
    end)
    test("gzip zlib and standard LZ4 static decompression", function()
        for _, format in ipairs({ "gzip", "zlib", "lz4" }) do
            local raw = serde.compress(format, "hello"); if format == "lz4" then raw = string.sub(raw, 5) end
            local result = scanSource("local x=base64.decode('" .. base64Encode(raw) .. "')", { decode = true }); local found = false
            for _, edge in ipairs(result.pipeline) do if edge.method == "decompress:" .. format and edge.status == "success" and edge.outputBytes == 5 then found = true end end
            expect(found, format .. " static decompression")
        end
    end)
    test("compression budgets and unsupported formats are explicit", function()
        local raw = serde.compress("zstd", string.rep("x", 100)); local result = scanSource("local x=base64.decode('" .. base64Encode(raw) .. "')", { decode = true, decodeOutputBytes = 32 })
        local limited = false; for _, edge in ipairs(result.pipeline) do if edge.method == "decompress:zstd" and edge.status == "limit" then limited = true end end; expect(limited and result.decodeBudget.limited, "zstd output limit")
        local zip = scanSource("local x=base64.decode('" .. base64Encode("PK\3\4\0\0\0\0") .. "')", { decode = true }); local unsupported = false
        for _, edge in ipairs(zip.pipeline) do if edge.method == "decompress:zip" and edge.status == "unsupported" then unsupported = true end end; expect(unsupported, "unsupported signature")
    end)
    test("nested node and total-byte budgets stop safely", function()
        local encoded = base64Encode(base64Encode("return 42")); local result = scanSource("local x='" .. encoded .. "'", { decode = true, decodeNodes = 1 })
        local limited = false; for _, edge in ipairs(result.pipeline) do if edge.status == "limit" then limited = true end end; expect(limited and result.decodeBudget.nodes == 1, "node budget")
        local total = scanSource("local x='" .. encoded .. "'", { decode = true, decodeTotalBytes = 8 }); limited = false; for _, edge in ipairs(total.pipeline) do if edge.status == "limit" then limited = true end end; expect(limited, "aggregate byte budget")
    end)
    test("supplied XOR key has provenance but no plaintext claim", function()
        local plain, key = "return 42", string.char(0x11, 0x22); local encoded = base64Encode(staticTools.xor(plain, key)); local result = scanSource("local x=base64.decode('" .. encoded .. "')", { decode = true, xorKey = key })
        local xor = false; for _, edge in ipairs(result.pipeline) do if edge.method == "xor" and edge.status == "success" and edge.keySha256 == sha256(key) and edge.outputSha256 == sha256(plain) then xor = true end end
        expect(xor and result.decoded[2].preview == plain, "supplied XOR provenance")
    end)
    test("indexed dictionaries and numeric dispatchers are heuristic evidence", function()
        local dictionary = string.rep("1sAbC~2sDeF~3sGhI~4sJkL~", 8); local result = scanSource("local d=string.gmatch('" .. dictionary .. "','(%d+)s([^~]+)~')", {})
        local indexed = false; for _, entry in ipairs(result.evidence) do if entry.kind == "dictionary" then indexed = true end end; expect(indexed, "dictionary pattern")
        local branches = "local s=0; while true do if s==1 then s=2"; for i = 2, 9 do branches ..= " elseif s==" .. tostring(i) .. " then s=" .. tostring(i + 1) end; branches ..= " else break end end"
        local flow = scanSource(branches, {}); local dispatcher = false; for _, entry in ipairs(flow.evidence) do if entry.kind == "control-flow" then dispatcher = true end end; expect(dispatcher and flow.metrics.numericBranches >= 8, "dispatcher heuristic")
    end)
    test("debug guards and anti-tamper messages are aggregate evidence", function()
        local source = "local a=debug.getinfo; local b=getfenv; local m='tampering detected'; " .. string.rep("pcall(function() end);", 10); local result = scanSource(source, {})
        local debug, guard, message = false, false, false; for _, entry in ipairs(result.evidence) do if entry.kind == "api" and entry.name == "debug.getinfo" then debug = true elseif entry.kind == "guard" and entry.name == "repeated pcall" then guard = true elseif entry.kind == "message" then message = true end end
        expect(debug and guard and message and result.metrics.pcall == 10, "protection aggregates")
    end)
    test("unknown binary remains unsupported without claiming encryption", function()
        local raw = string.char(0, 1, 2, 3, 4, 5, 6, 7); local result = scanSource("local x=base64.decode('" .. base64Encode(raw) .. "')", { decode = true }); local unknown = false
        for _, entry in ipairs(result.evidence) do if entry.kind == "unknown" and entry.name == "binary data" then unknown = true end end; expect(unknown and #result.protection.unknown > 0, "unknown binary evidence")
    end)
    test("runtime dynamic analysis and crypto hashes are observed evidence", function()
        local ctx = case([=[ local f=assert(loadstring('local x=string.char(65); return x','dynamic-proof')); assert(f()=='A'); local c=crypt.zstdcompress('abc'); assert(crypt.zstddecompress(c)=='abc') ]=])
        local analysis, compress, decompress = false, false, false
        for _, event in ipairs(ctx.events) do if event.kind == "compile.dynamic.analysis" and event.data.syntax.ok and event.data.scope == "runtime-observed-static-analysis" then analysis = true elseif event.kind == "crypt.compress" and event.data.inputSha256 == sha256("abc") and event.data.scope == "runtime" then compress = true elseif event.kind == "crypt.decompress" and event.data.outputSha256 == sha256("abc") then decompress = true end end
        expect(analysis and compress and decompress, "runtime evidence")
    end)
    test("Unicode evidence truncation preserves valid UTF-8", function()
        local value = "a" .. utf8.char(0x1F600) .. "b"; local text = clip(value, 3); expect(utf8Valid(text) and string.sub(text, 1, 1) == "a", "UTF-8 boundary")
        local limited, truncated = stringLimit({ options = { maxValue = 3 } }, value); expect(truncated and utf8Valid(limited), "runtime string limit boundary")
        local observed = eventValue({ options = { maxValue = 3 } }, { value = value }); expect(observed.value.truncated and utf8Valid(observed.value.text) and serde.encode("json", observed), "serialized runtime Unicode boundary")
    end)
    test("Brotli context is recorded without unsafe auto-decompression", function()
        local raw = serde.compress("brotli", "hello"); local result = scanSource("local x=brotlidecompress(base64.decode('" .. base64Encode(raw) .. "'))", { decode = true }); local unsupported = false
        for _, edge in ipairs(result.pipeline) do if edge.method == "decompress:brotli" and edge.status == "unsupported" then unsupported = true end end; expect(unsupported, "Brotli context evidence")
    end)
    test("Zstd skippable prefixes preserve frame bounds", function()
        local raw = string.char(0x50, 0x2a, 0x4d, 0x18, 3, 0, 0, 0) .. "abc" .. serde.compress("zstd", "return 7"); local result = scanSource("local x=base64.decode('" .. base64Encode(raw) .. "')", { decode = true }); local found = false
        for _, edge in ipairs(result.pipeline) do if edge.method == "decompress:zstd" and edge.status == "success" and edge.outputBytes == 8 then found = true end end; expect(found, "skippable Zstd frame")
    end)

    test("static expression evaluator handles pure conditions and precedence", function()
        local function eval(source) local tokens = lex(source); return staticTools.logic.expression(tokens, 1, #tokens + 1, {}, {}, 0) end
        local ok, value = eval('#"" == 0'); expect(ok and value == true, "empty length")
        ok, value = eval('select("#", 1) == 1'); expect(ok and value == true, "select count")
        ok, value = eval('type(nil) == "nil"'); expect(ok and value == true, "nil argument")
        ok, value = eval('next({}) == nil'); expect(ok and value == true, "empty next")
        ok, value = eval('({})[1] == nil'); expect(ok and value == true, "empty table index")
        ok, value = eval('-2^2'); expect(ok and value == -4, "unary precedence")
        ok, value = eval('0x1.fp2'); expect(ok and value == 7.75, "hex exponent")
    end)
    test("straight-line dispatcher lifts real statements in graph order", function()
        local source = [=[local x=0; local s=1; while s~=3 do if s==2 then x=2; s=3 elseif s==1 then x=1; s=2 end end; return x]=]
        local output, changes = staticTools.logic.lift(source, { logicMaxTokens = 200000 }); local lifted = false
        for _, item in ipairs(changes) do if item.kind == "straight-line-state-dispatcher" then lifted = item.states == 2 and item.path[1] == 1 and item.path[2] == 2 end end
        expect(lifted and not string.find(output, "while", 1, true) and string.find(output, "x=1", 1, true) < string.find(output, "x=2", 1, true) and staticTools.logic.syntax(output).ok, "dispatcher order and syntax")
    end)
    test("dispatcher preserves nested loops and case-local scope", function()
        local source = [=[local x=0; local s=1; while s~=3 do if s==1 then local y=1; for i=1,2 do if i==1 then break end end; x=y; s=2 elseif s==2 then x+=1; s=3 end end; return x]=]
        local output, changes = staticTools.logic.lift(source, {}); local lifted = false; for _, item in ipairs(changes) do if item.kind == "straight-line-state-dispatcher" then lifted = true end end
        expect(lifted and string.find(output, "do", 1, true) and string.find(output, "break", 1, true) and staticTools.logic.syntax(output).ok, "nested scope")
    end)
    test("dispatcher rejects effectful successors and fallback branches", function()
        local source = [=[local s=1; while s~=3 do if s==1 then s=unknown() else s=3 end end]=]
        local output, changes, unresolved = staticTools.logic.lift(source, {}); local lifted = false; for _, item in ipairs(changes) do if item.kind == "straight-line-state-dispatcher" then lifted = true end end
        expect(not lifted and output == source and #unresolved > 0, "unsafe dispatcher retained")
        local outside = [=[local s=1; while s~=3 do if s==1 then s=2 elseif s==2 then s=3 end end; return s]=]
        local unchanged, remaining = staticTools.logic.lift(outside, {}); local found = false; for _, item in ipairs(remaining) do if item.kind == "straight-line-state-dispatcher" then found = true end end
        expect(unchanged == outside and not found, "outside state reference retained")
    end)
    test("indexed dictionary extracts typed data and substitutes getters", function()
        local source = [=[local D={}; for index,kind,value in string.gmatch("1sAlpha~2sBeta~3n42~4b1~","(%d+)(.)([^~]*)~") do if kind=="s" then D[tonumber(index)]=value elseif kind=="n" then D[tonumber(index)]=tonumber(value) else D[tonumber(index)]=value=="1" end end; local function get(i)return D[i+0]end; return get(1),get(3),get(4)]=]
        local output, changes = staticTools.logic.lift(source, {}); local dictionary
        for _, item in ipairs(changes) do if item.kind == "indexed-dictionary" then dictionary = item end end
        expect(dictionary and dictionary.entryCount == 4 and dictionary.substitutions == 3 and dictionary.entries[3].value == 42 and dictionary.entries[4].value == true, "typed dictionary")
        expect(string.find(output, 'return "Alpha",42,true', 1, true) and staticTools.logic.syntax(output).ok, "getter substitution")
    end)
    test("dictionary range reversal is statically applied", function()
        local source = [=[local D={}; for index,kind,value in string.gmatch("1sA~2sB~3sC~4sD~","(%d+)(.)([^~]*)~") do if kind=="s" then D[tonumber(index)]=value elseif kind=="n" then D[tonumber(index)]=tonumber(value) else D[tonumber(index)]=value=="1" end end; for _,r in ipairs({{1,4}}) do while r[1]<r[2] do D[r[1]],D[r[2]],r[1],r[2]=D[r[2]],D[r[1]],r[1]+1,r[2]-1 end end; local function get(i)return D[i]end; return get(1),get(4)]=]
        local output, changes = staticTools.logic.lift(source, {}); local dictionary
        for _, item in ipairs(changes) do if item.kind == "indexed-dictionary" then dictionary = item end end
        expect(dictionary and dictionary.swaps == 2 and dictionary.entries[1].value == "D" and dictionary.entries[4].value == "A" and dictionary.substitutions == 2, "range reversal")
        expect(string.find(output, 'return "D","A"', 1, true) and staticTools.logic.syntax(output).ok, "reversed getter values")
    end)
    test("dictionary mutation withholds getter substitutions", function()
        local source = [=[local D={}; for index,kind,value in string.gmatch("1sA~2sB~","(%d+)(.)([^~]*)~") do if kind=="s" then D[tonumber(index)]=value elseif kind=="n" then D[tonumber(index)]=tonumber(value) else D[tonumber(index)]=value=="1" end end; D[1]="changed"; local function get(i)return D[i]end; return get(1)]=]
        local _, changes = staticTools.logic.lift(source, {}); local dictionary; for _, item in ipairs(changes) do if item.kind == "indexed-dictionary" then dictionary = item end end
        expect(dictionary and dictionary.mutation and dictionary.substitutions == 0, "mutation guard")
        local escaped = [=[local D={}; for index,kind,value in string.gmatch("1sA~2sB~","(%d+)(.)([^~]*)~") do if kind=="s" then D[tonumber(index)]=value elseif kind=="n" then D[tonumber(index)]=tonumber(value) else D[tonumber(index)]=value=="1" end end; mutate(D); local function get(i)return D[i]end; return get(1)]=]
        local _, escapedChanges = staticTools.logic.lift(escaped, {}); local guarded; for _, item in ipairs(escapedChanges) do if item.kind == "indexed-dictionary" then guarded = item end end
        expect(guarded and guarded.mutation and guarded.substitutions == 0, "table escape guard")
    end)
    test("constant normalization preserves negative adjacency and shadowed globals", function()
        local source = [=[return (-219-312)-(91-913), -({-822})[1]]=]
        local output = staticTools.logic.lift(source, {}); expect(staticTools.logic.syntax(output).ok and not string.find(output, "--822", 1, true), "negative token boundary")
        local shadow = [=[local string={char=function() return "bad" end}; return string.char(65)]=]
        local unchanged, changes = staticTools.logic.lift(shadow, {}); local folded = false; for _, item in ipairs(changes) do if item.kind == "string.char" then folded = true end end
        expect(unchanged == shadow and not folded, "shadowed global")
    end)
    test("constant normalization preserves call parentheses and keyword boundaries", function()
        local call = [=[local f=function()end; f(-1-2); (function()end)(-1-2); local t={}; t.x(-1-2)]=]
        local output = staticTools.logic.lift(call, {}); expect(staticTools.logic.syntax(output).ok and string.find(output, "f(-1-2)", 1, true) and string.find(output, "end)(-1-2)", 1, true) and string.find(output, "t.x(-1-2)", 1, true), "call delimiters retained")
        local adjacent = [=[local x=function()return (1+2)end; local y=0; y=y+(-1-(-2))if y==1 then y=2 end]=]
        local normalized = staticTools.logic.lift(adjacent, {}); expect(staticTools.logic.syntax(normalized).ok and string.find(normalized, "3 end", 1, true) and string.find(normalized, "1 if", 1, true), "keyword separation")
        local partial = [=[return "a".."b"..unknown(), unknown().."c".."d"]=]
        local concatenated = staticTools.logic.lift(partial, {}); expect(staticTools.logic.syntax(concatenated).ok and string.find(concatenated, '"ab"..unknown()', 1, true) and string.find(concatenated, 'unknown().."cd"', 1, true), "unknown concatenation boundary")
    end)
    test("decoded source linkage is static and emits compile-valid Luau", function()
        local source = [=[local payload="cmV0dXJuIDQy"; local loader=loadstring or load; return loader(payload)]=]
        local options = { decode = true, deobfuscate = true, captureSource = false }; local scan = scanSource(source, options); local recovery = staticTools.logic.recover(source, options, scan)
        expect(recovery.status == "decoded" and recovery.selectedNode and recovery.syntax.ok and recovery._source == "return 42" and recovery.executed == false, "linked decoded source")
    end)
    test("logic token cap reports limits without losing dictionary data", function()
        local source = [=[local D={}; for index,kind,value in string.gmatch("1sA~2sB~","(%d+)(.)([^~]*)~") do if kind=="s" then D[tonumber(index)]=value elseif kind=="n" then D[tonumber(index)]=tonumber(value) else D[tonumber(index)]=value=="1" end end]=]
        local _, changes, unresolved = staticTools.logic.lift(source, { logicMaxTokens = 1 }); local dictionary, limited = false, false
        for _, item in ipairs(changes) do if item.kind == "indexed-dictionary" then dictionary = item.entryCount == 2 end end
        for _, item in ipairs(unresolved) do if item.kind == "limit" then limited = true end end
        expect(dictionary and limited, "dictionary survives token cap")
    end)

    test("v10 analysis options default to native focused tracing", function()
        local options = parseArgs({ "--analyze-dir", "samples" })
        expect(options.mode == "run-dir" and options.repairHeaders and options.traceErrors and options.vmTrace and options.followOutput and options.probeUI and options.journalMode == "focused" and not options.instrument and options.maxEvents == 100 and options.journalBatch == 1000 and options.timeout == 120 and options.duration == 0.5, "analysis defaults")
        local explicit = parseArgs({ "--analyze-dir", "samples", "--instrument" }); expect(explicit.instrument and explicit.instrumentExplicit, "explicit instrumentation")
    end)
    test("v10 header repairs preserve originals and compile known watermarks", function()
        local source = "TRO ON TOP\nreturn 42"; local repaired, header = staticTools.repairHeader(source, true)
        expect(repaired == "-- TRO ON TOP\nreturn 42" and header.syntax.original.ok == false and header.syntax.repaired.ok and header.originalSha256 == sha256(source), "TRO header")
        local leak = "-- header\n\n- - This File Was Obfuscated By LeakD\nlocal a=1 < = 2; local b=5e - 1; return a,b"; local fixed, data = staticTools.repairHeader(leak, true)
        expect(data.syntax.repaired.ok and string.find(fixed, "1 <= 2", 1, true) and string.find(fixed, "5e-1", 1, true) and data.originalSha256 == sha256(leak), "LeakD header and operators")
    end)
    test("v10 VM loop tracing preserves Luau and records PCs and stack", function()
        local source = [=[local code={11,12,13}; local pc=1; while true do local ins=code[pc]; if not ins then break end; pc=pc+1 end; return pc]=]
        local rewritten, count = v10.instrumentVM(source, "vm-test"); expect(count == 1 and string.find(rewritten, v10.traceName, 1, true), "VM loop insertion")
        local ctx = case(source, { instrument = false, vmTrace = true }); local summary = v10.vmSummary(ctx)
        expect(#summary == 1 and summary[1].steps == 4 and summary[1].minPc == 1 and summary[1].maxPc == 4 and summary[1].recent[1].op == 11, "native VM trace")
        local ignored = [=[local text="while true do local ins=code[pc]"; -- while true do local ins=code[pc]
return text]=]
        local _, comments = v10.instrumentVM(ignored, "vm-comments"); expect(comments == 0, "strings/comments ignored")
    end)
    test("v10 VM constant decoding handles native encrypted and packed data", function()
        local seed, g, plain = 1234567, 7654321, "abc"; local key = string.format("%.0f", ((g * 7919) % 2147483629 + seed) % 2147483629); local encoded = {}; local raw = string.char(50, 3) .. plain
        for i = 1, #raw do encoded[i] = string.char(bit32.bxor(string.byte(raw, i), string.byte(key, ((i - 1) % #key) + 1))) end
        expect(v10.decodeVMConstant({ 97, table.concat(encoded), g }, seed) == plain, "encrypted scalar")
        local packedKey = "2097224669:3"; local packed = {}; for i = 1, #plain do packed[i] = string.char(bit32.bxor(string.byte(plain, i), string.byte(packedKey, ((i - 1) % #packedKey) + 1))) end
        expect(v10.decodeVMConstant({ 0, 1, 3 }, seed, 0, table.concat(packed), { { 1, 3 } }, "2097224669") == plain, "packed string")
    end)
    test("v10 caught pcall and xpcall failures retain native traces", function()
        local ctx = case([=[local a,b=pcall(function() error("native-v10-error",0) end); local c,d=xpcall(function() error("native-v10-xerror",0) end,function(e) return e end); assert(not a and not c)]=], { traceErrors = true, instrument = false })
        local pcall, xpcall = false, false
        for _, event in ipairs(ctx.observedSpecial) do if event.kind == "call.failure" and event.data.name == "pcall" and event.data.error == "native-v10-error" then pcall = true end; if event.kind == "call.failure" and event.data.name == "xpcall" and event.data.error == "native-v10-xerror" then xpcall = true end end
        expect(pcall and xpcall and ctx.execution.started, "caught failures")
    end)
    test("v10 printed Luau is captured and followed natively", function()
        local ctx = newRuntime({ followOutput = true, instrument = false, silent = true, duration = 0 })
        local ok = runSource(ctx, [=[print("local function value() return 42 end; print('followed-native'); return value()")]=], "printed-test")
        expect(ok, "root printed source"); v10.followOutput(ctx, ctx.script); stopRuntime(ctx)
        expect(ctx.logic.followed and #ctx.logic.followed == 1 and ctx.logic.followed[1].returns[1] == 42 and ctx.printedCompileLoads == 1 and ctx.targetDynamicLoads == 0 and #ctx.logic.sources == 1, "printed source follow and dedup")
    end)
    test("v10 GUI inventory and synthetic button probe preserve connected logic", function()
        local ctx = newRuntime({ probeUI = true, instrument = false, silent = true, duration = 0 })
        local ok = runSource(ctx, [=[local gui=Instance.new("ScreenGui",game:GetService("CoreGui")); gui.Name="LabProbe"; local box=Instance.new("TextBox",gui); box.Name="CommandBox"; local button=Instance.new("TextButton",gui); button.Name="Execute"; button.Text="Execute"; button.MouseButton1Click:Connect(function() getgenv().clicked=box.Text end)]=], "ui-test")
        expect(ok, "root UI"); v10.probeUI(ctx); stopRuntime(ctx)
        local clicked = false; for _, item in ipairs(ctx.logic.probes) do if item.action == "click" and item.synthetic then clicked = true end end
        expect(ctx.genv.clicked == "__LUNE_LAB_PROBE__" and clicked and #ctx.logic.probes == 2 and ctx.logic.probes[1].action == "set-text" and #ctx.logic.ui >= 3, "GUI inventory and connected click")
    end)
    test("v10 focused journal samples probes while retaining audit counts", function()
        local ctx = newRuntime({ journalMode = "focused", silent = true, duration = 0 })
        for i = 1, 300 do auditBudget(ctx, "getfenv"); auditProbe(ctx, "getfenv"); emit(ctx, "global.call", { name = "getfenv" }) end
        stopRuntime(ctx); expect(ctx.auditCounts.getfenv == 300 and ctx.focusedSkipped >= 580, "focused sampling preserves audit count")
    end)

    local passed = 0
    for _, entry in ipairs(tests) do if entry.ok then passed += 1 end end
    local summary = { total = #tests, passed = passed, failed = #tests - passed, ok = passed == #tests }
    native.print("SELFTEST " .. tostring(passed) .. "/" .. tostring(#tests) .. " PASSED")
    if options.json then writeReport(options, { tool = "Lune Roblox Lab", version = VERSION, lune = _VERSION, mode = "selftest", tests = tests, summary = summary }) end
    return summary
end

local function main()
    local options = parseArgs(process.args)
    if string.match(_VERSION, "^Lune 0%.10%.") and options.mode ~= "help" and options.mode ~= "version" then
        error("Lune 0.11.2 or newer is required; Lune 0.10.x has incomplete event/property APIs", 2)
    end
    installImplementations()
    if options.mode == "help" then native.print(HELP); return 0 end
    if options.mode == "version" then native.print("Lune Roblox Lab " .. VERSION .. " / " .. _VERSION); return 0 end
    if options.mode == "inventory" then
        local data = inventory(); native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end; return 0
    end
    if options.mode == "reference" then
        local data = reference(); native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end; return 0
    end
    if options.mode == "reflection" then
        local data = reflection(options.class); native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end; return 0
    end
    if options.mode == "api" then
        local data = apiCatalog(options.class); native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end; return 0
    end
    if options.mode == "selftest" then local result = selftest(options); process.exit(result.ok and 0 or 1) end
    if options.mode == "scan" then
        local source = readHost(options.target, options.maxSource)
        local data = scanSource(source, options); data.tool = "Lune Roblox Lab"; data.version = VERSION; data.target = options.target
        staticTools.attachRecovery(options, data, source, false)
        native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end
        if options.rebuild then writeRebuild(options, { target = options.target, source = data.source, static = data, events = {}, summary = { syntax = data.syntax } }) end
        if options.deobfuscate and data.recovery then if data.recovery.changed and not data.recovery.syntax.ok then return 2 end; if data.recovery.changed and data.recovery.syntax.ok then return 0 end end
        return data.syntax.ok and 0 or 2
    end
    if options.mode == "scan-dir" then
        if not fs.isDir(options.target) then error("scan directory not found: " .. options.target, 2) end
        if options.rebuild then error("--rebuild is not supported with --scan-dir; scan a single file instead", 2) end
        local names = fs.readDir(options.target); table.sort(names); local files, categories, kinds = {}, {}, {}; local summary = { files = 0, excluded = 0, syntaxOK = 0, syntaxFailed = 0, errors = 0, evidence = 0, pipeline = 0, successfulTransforms = 0, unknown = 0, recovered = 0, decoded = 0, normalized = 0, partial = 0, noRecovery = 0, emitted = 0, dispatchers = 0, dictionaryEntries = 0, recoveryFailed = 0 }
        for _, name in ipairs(names) do
            local path = pathJoin(options.target, name); local lower = string.lower(name)
            if options.exclude[name] then summary.excluded += 1 end
            if not options.exclude[name] and fs.isFile(path) and (string.match(lower, "%.lua$") or string.match(lower, "%.luau$") or string.match(lower, "%.txt$")) then
                local ok, source = native.pcall(readHost, path, options.maxSource); local data
                if ok then data = scanSource(source, options); data.target = path; summary.files += 1; if data.syntax.ok then summary.syntaxOK += 1 else summary.syntaxFailed += 1 end; staticTools.attachRecovery(options, data, source, true)
                else data = { target = path, syntax = { ok = false, skipped = true, reason = safeString(source, 512) }, evidence = {}, pipeline = {}, protection = { categories = {}, kinds = {}, unknown = {} }, executed = false }; summary.files += 1; summary.errors += 1; summary.syntaxFailed += 1 end
                if data.recovery then local status = data.recovery.status; if status == "recovered" then summary.recovered += 1 elseif status == "decoded" then summary.decoded += 1 elseif status == "normalized" then summary.normalized += 1 elseif status == "partial" then summary.partial += 1 elseif status == "no-recovery" then summary.noRecovery += 1 end; if data.recovery.emit and data.recovery.emit.status == "written" then summary.emitted += 1 end; if data.recovery.changed and not data.recovery.syntax.ok then summary.recoveryFailed += 1 end; for _, item in ipairs(data.recovery.transformations) do if item.kind == "straight-line-state-dispatcher" then summary.dispatchers += 1 elseif item.kind == "indexed-dictionary" then summary.dictionaryEntries += item.entryCount or 0 end end end
                summary.evidence += #data.evidence; summary.pipeline += #(data.pipeline or {}); summary.unknown += #(data.protection and data.protection.unknown or {})
                for _, edge in ipairs(data.pipeline or {}) do if edge.status == "success" then summary.successfulTransforms += 1 end end
                for category, count in native.pairs(data.protection and data.protection.categories or {}) do categories[category] = (categories[category] or 0) + count end
                for kind, count in native.pairs(data.protection and data.protection.kinds or {}) do kinds[kind] = (kinds[kind] or 0) + count end
                table.insert(files, data)
                source = nil; data = nil; options._logicValues = nil; options._scanResults = nil
                hostTask.wait(0)
            end
        end
        local data = { tool = "Lune Roblox Lab", version = VERSION, lune = _VERSION, mode = "scan-dir", target = options.target, executed = false, files = files, summary = summary, categories = categories, kinds = kinds, limits = { maxScan = options.maxScan, maxSource = options.maxSource, decodeDepth = options.decodeDepth, decodeBytes = options.decodeBytes, decodeNodes = options.decodeNodes, decodeTotalBytes = options.decodeTotalBytes, decodeOutputBytes = options.decodeOutputBytes, deobfuscate = options.deobfuscate, logicMaxTokens = options.logicMaxTokens, emit = options.emit } }
        native.print(serde.encode("json", data, true)); if options.json then writeReport(options, data) end
        return summary.syntaxFailed == 0 and summary.recoveryFailed == 0 and 0 or 2
    end
    if options.mode == "run-dir" then return v10.runCorpus(options) end
    if options.mode == "run" then
        initializeJournal(options)
        local source = readHost(options.target, options.maxSource)
        if options.httpFixtures then options.fixtures = loadFixtures(options.httpFixtures) end
        if options.profile then options.profileData = loadProfile(options.profile); if options.profileData.server == true then options.server = true end end
        if options.worker or options.direct then
            local ok = runDirect(options, source); process.exit(ok and 0 or 1)
        end
        local ok, summary = runSupervised(options, source)
        return summary.timedOut and 124 or (ok and 0 or 1)
    end
    native.print(HELP); return 0
end

v10.mainOk, v10.mainResult = native.pcall(main)
if not v10.mainOk then native.warn("Lune Roblox Lab: " .. clip(v10.mainResult, 4096)); process.exit(1) end
if native.type(v10.mainResult) == "number" and v10.mainResult ~= 0 then process.exit(v10.mainResult) end

