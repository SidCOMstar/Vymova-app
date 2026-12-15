import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'lesson.dart' show requiredRepeats;
import 'letters.dart';
import 'progress.dart';
import 'phrases.dart' show allTalks;
import 'search.dart';
import 'themes.dart';
import 'words.dart';

/// Нагорода-можливість за повністю вивчену групу.
const rewards = {
  'animals': ('🐾', 'Назвеш тварин у зоопарку'),
  'food': ('🍞', 'Купиш хліб і молоко'),
  'colours': ('🎨', 'Опишеш колір речі'),
  'home': ('🏠', 'Покажеш свій дім'),
  'family': ('👨‍👩‍👧', 'Познайомиш із сім\'єю'),
  'actions': ('🏃', 'Розкажеш, що робиш'),
  'city': ('🚌', 'Знайдеш дорогу в місті'),
  'describe': ('✨', 'Опишеш, яке все навколо'),
  'numbers': ('🔢', 'Порахуєш до ста'),
  'time': ('🕒', 'Домовишся на завтра'),
  'body': ('🖐', 'Покажеш лікарю, що болить'),
  'clothes': ('👕', 'Купиш одяг у магазині'),
  'weather': ('☀️', 'Розкажеш про погоду'),
  'cafe': ('☕', 'Замовиш каву й суп у кафе'),
  'polite': ('🙂', 'Привітаєшся і подякуєш'),
  'questions': ('❓', 'Спитаєш, де, коли і як'),
  'verbs': ('🛒', 'Скажеш, чого хочеш'),
  'verbs2': ('🗣', 'Попросиш відкрити чи сісти'),
  'jobs': ('👩‍⚕️', 'Назвеш професії'),
  'computer': ('💻', 'Назвеш речі на комп\'ютері'),
  'travel': ('🚆', 'Купиш квиток на потяг'),
  'describe2': ('👍', 'Скажеш, що добре, а що погано'),
  'places': ('🏥', 'Знайдеш лікарню чи банк'),
  'things': ('📚', 'Попросиш ручку чи чашку'),
  'health': ('💊', 'Поясниш лікарю, що з тобою'),
  'feelings': ('😊', 'Розкажеш, як почуваєшся'),
  'shopping': ('🏷', 'Спитаєш ціну і заплатиш'),
  'nature': ('🏞', 'Розкажеш про поїздку в гори чи на море'),
  'sport': ('⚽', 'Поговориш про спорт і хобі'),
  'past': ('📖', 'Розкажеш, що було вчора'),
  'past2': ('🕰', 'Розкажеш смішну історію з минулого'),
  'plans': ('📅', 'Розкажеш про плани на вихідні'),
  'work2': ('💼', 'Пройдеш просту співбесіду'),
  'transport': ('✈️', 'Пройдеш аеропорт і знайдеш багаж'),
  'city2': ('🧭', 'Поясниш туристу дорогу'),
  'describe3': ('⚖️', 'Порівняєш, що легко, а що важко'),
  'linkers': ('🔗', 'Скажеш довше речення з «бо» і «але»'),
  'it_basic': ('🌐', 'Розкажеш про сайт і застосунок'),
  'it_code': ('🐞', 'Прочитаєш повідомлення про помилку'),
  'ai_docs': ('🤖', 'Прочитаєш простий крок у документації'),
  'restaurant2': ('🍽', 'Забронюєш столик і замовиш вечерю'),
  'mail': ('✉️', 'Надішлеш листа чи листівку'),
  'weekend2': ('⛺', 'Поїдеш у похід із наметом'),
  'hygiene': ('🧼', 'Збереш усе для душу в дорогу'),
  'materials': ('🧶', 'Скажеш, з чого зроблена річ'),
  'shapes': ('🔺', 'Опишеш форму і розмір'),
  'insects': ('🐝', 'Назвеш комах у саду'),
  'directions': ('🧭', 'Покажеш дорогу на перехресті'),
  'past5': ('🏊', 'Розкажеш, що робив учора'),
  'superlative': ('🏆', 'Скажеш, що найкраще і найгірше'),
  'life': ('👶', 'Розкажеш свою історію життя'),
  'amounts': ('⚖️', 'Купиш кілограм, літр чи пачку'),
  'seaside': ('🏖', 'Відпочинеш на пляжі'),
  'it_safe': ('🛡', 'Розпізнаєш шахрайський лист'),
  'it_office': ('📊', 'Попрацюєш з документами й таблицями'),
  'ai_daily': ('🤖', 'Розкажеш про розумний дім'),
  'shops2': ('🥩', 'Знайдеш потрібний магазин'),
  'cinema2': ('🍿', 'Обереш фільм і поговориш про виставу'),
  'phone2': ('☎️', 'Залишиш повідомлення і передзвониш'),
  'farm2': ('🚜', 'Розкажеш про село і ферму'),
  'tools': ('🔧', 'Попросиш потрібний інструмент'),
  'emergency2': ('🚨', 'Покличеш допомогу, коли трапилась біда'),
  'movement': ('➡️', 'Поясниш, як пройти: через, вздовж, повз'),
  'house6': ('🚪', 'Поясниш гостю, де що в будинку'),
  'sightseeing': ('🗽', 'Підеш на екскурсію і все роздивишся'),
  'character3': ('😇', 'Опишеш характер друга'),
  'party2': ('🎉', 'Влаштуєш вечірку і скажеш тост'),
  'past6': ('⏪', 'Розкажеш, що сталося вчора'),
  'language': ('🗣', 'Розкажеш, як вчиш англійську'),
  'it_settings': ('⚙️', 'Налаштуєш телефон під себе'),
  'it_video': ('🎧', 'Проведеш відеодзвінок без проблем'),
  'ai_learn': ('🎓', 'Попросиш ШІ допомогти з навчанням'),
  'airport': ('🛫', 'Пройдеш реєстрацію і сядеш у літак'),
  'teeth': ('🦷', 'Розкажеш стоматологу, що болить'),
  'books': ('📚', 'Візьмеш книжку в бібліотеці'),
  'hair': ('💇', 'Поясниш перукарю, яку зачіску хочеш'),
  'camping': ('🏕', 'Поїдеш з наметом на природу'),
  'gifts': ('🎁', 'Загорнеш подарунок і привітаєш друга'),
  'bedroom': ('🛏', 'Облаштуєш затишну спальню'),
  'ing_adj': ('🎢', 'Скажеш, що було цікаво, а що нудно'),
  'instruments': ('🎻', 'Розкажеш, на чому граєш'),
  'car': ('🚗', 'Поясниш механіку, що з машиною'),
  'subjects': ('🧪', 'Розкажеш про улюблені предмети й оцінки'),
  'cooking2': ('🥣', 'Приготуєш сніданок за рецептом'),
  'verbs10': ('🤲', 'Позичиш, пробачиш і вгадаєш'),
  'it_social': ('📱', 'Поведеш свою сторінку в соцмережах'),
  'it_screen': ('🖨', 'Впораєшся з екраном і принтером'),
  'ai_write': ('✍️', 'Попросиш ШІ покращити твій текст'),
  'train': ('🚆', 'Купиш квиток і знайдеш свій вагон'),
  'supermarket': ('🛒', 'Швидко скупишся в супермаркеті'),
  'pharmacy2': ('💊', 'Купиш у аптеці те, що треба'),
  'accessories': ('💍', 'Обереш подарунок у ювелірному'),
  'sea_animals': ('🐬', 'Розкажеш, кого бачив в океанаріумі'),
  'body_moves': ('🙆', 'Виконаєш вправи за командами тренера'),
  'sounds2': ('🔔', 'Опишеш, що чуєш навколо'),
  'museum2': ('🦕', 'Сходиш на екскурсію в музей'),
  'future': ('🔮', 'Розкажеш про свої плани й прогнози'),
  'stationery': ('📎', 'Знайдеш в офісі все потрібне'),
  'bank2': ('🏦', 'Знімеш гроші й переведеш їх другу'),
  'kitchen3': ('🍳', 'Знайдеш на кухні потрібну річ'),
  'phrasal_a2': ('🧥', 'Скажеш одягни, вимкни, поверни'),
  'it_email': ('📧', 'Впораєшся з робочою поштою'),
  'it_games': ('🎮', 'Пограєш онлайн з друзями з інших країн'),
  'ai_images': ('🎨', 'Попросиш ШІ намалювати картинку'),
  'birds': ('🦉', 'Розкажеш, яких птахів бачиш у парку'),
  'bake_shop': ('🥐', 'Купиш свіжу випічку до сніданку'),
  'fitting': ('👖', 'Підбереш одяг свого розміру'),
  'plants': ('🌷', 'Назвеш дерева й квіти у ботанічному саду'),
  'zoo2': ('🦒', 'Поведеш дитину в зоопарк'),
  'forest_animals': ('🦊', 'Розкажеш, кого зустрів у лісі'),
  'too_enough': ('⚖️', 'Скажеш, чого забагато, а чого бракує'),
  'crafts': ('🧶', 'Розкажеш про своє хобі руками'),
  'breakdown': ('🔧', 'Поясниш майстру, що зламалося вдома'),
  'fast_food': ('🌭', 'Замовиш їжу у фастфуді'),
  'holiday_plan': ('🧳', 'Обереш і забронюєш відпустку'),
  'small_talk': ('👋', 'Легко почнеш і закінчиш розмову'),
  'cleaning2': ('🧽', 'Прибереш удома з правильним інвентарем'),
  'it_backup': ('💾', 'Збережеш копії фото й документів'),
  'it_help': ('🛠', 'Опишеш техпідтримці, що не так з комп\'ютером'),
  'ai_voice': ('🗣', 'Керуватимеш домом голосом англійською'),
  'opinion': ('💬', 'Скажеш свою думку і погодишся чи ні'),
  'perfect': ('🌍', 'Розкажеш, що вже встиг у житті'),
  'character': ('🙂', 'Опишеш характер друга чи колеги'),
  'home2': ('🔑', 'Орендуєш квартиру і викличеш майстра'),
  'travel2': ('🛂', 'Пройдеш паспортний контроль і поселишся'),
  'food2': ('🍽', 'Замовиш страву в ресторані'),
  'media': ('📰', 'Прочитаєш новини і коментарі'),
  'money': ('💳', 'Заплатиш карткою і спитаєш про знижку'),
  'environment': ('♻️', 'Поговориш про клімат і екологію'),
  'education': ('🎓', 'Розкажеш про своє навчання'),
  'linkers2': ('🧩', 'Скажеш речення з «якщо» і «хоча»'),
  'work3': ('🗂', 'Поговориш на нараді про завдання і терміни'),
  'it_systems': ('🖥', 'Зрозумієш повідомлення про сервер і доступ'),
  'it_dev': ('🧪', 'Прочитаєш опис функції і тестів'),
  'ai_tech': ('🧠', 'Зрозумієш статтю про те, як працює ШІ'),
  'docs_read': ('📘', 'Прочитаєш розділ документації сам'),
  'idioms': ('🎩', 'Зрозумієш і скажеш популярні ідіоми'),
  'conditionals': ('🔮', 'Скажеш, що було б, якби…'),
  'passive': ('🏗', 'Розкажеш, ким і коли щось зроблено'),
  'discussion': ('🗣', 'Відстоїш свою думку в суперечці'),
  'feelings2': ('❤️', 'Поговориш про почуття і помиришся з другом'),
  'society': ('🏛', 'Обговориш новини про закони і вибори'),
  'health2': ('🩺', 'Опишеш симптоми лікарю і зрозумієш поради'),
  'science': ('🔬', 'Прочитаєш науково-популярну статтю'),
  'career': ('💼', 'Пройдеш співбесіду англійською'),
  'business': ('📊', 'Проведеш нараду і обговориш бюджет'),
  'formal': ('✉️', 'Напишеш і прочитаєш діловий лист'),
  'linkers3': ('🔗', 'Побудуєш довгу думку з «незважаючи на» і «отже»'),
  'it_cloud': ('☁️', 'Розберешся в розгортанні і моніторингу'),
  'it_security': ('🛡', 'Зрозумієш попередження про безпеку'),
  'ai_models': ('🤖', 'Прочитаєш статтю про навчання моделей ШІ'),
  'docs_deep': ('📚', 'Читатимеш документацію без словника'),
  'numbers2': ('🔢', 'Назвеш номер телефону і ціну'),
  'days': ('📅', 'Домовишся про зустріч на будь-який день'),
  'seasons': ('🎁', 'Привітаєш з днем народження'),
  'time2': ('⏰', 'Скажеш, коли і о котрій'),
  'fruit': ('🍅', 'Купиш овочі на ринку'),
  'breakfast': ('🥪', 'Розкажеш, що їси вранці і ввечері'),
  'kitchen': ('🍽', 'Накриєш на стіл'),
  'rooms': ('🛋', 'Покажеш свою квартиру'),
  'family2': ('👪', 'Розкажеш про всю родину'),
  'people': ('🙋', 'Познайомишся і назвеш своє ім\'я'),
  'animals2': ('🐄', 'Розкажеш про ферму'),
  'verbs3': ('🤸', 'Попросиш про допомогу'),
  'verbs4': ('🎓', 'Скажеш, що розумієш і що забув'),
  'describe4': ('🌟', 'Опишеш людей і місця'),
  'school': ('✏️', 'Поставиш питання на уроці'),
  'body2': ('🦷', 'Скажеш лікарю, що болить'),
  'colours2': ('🖌', 'Опишеш колір будь-якої речі'),
  'food3': ('🍓', 'Купиш продукти за списком'),
  'transport2': ('🚋', 'Скажеш, чим їдеш на роботу'),
  'home3': ('🪞', 'Опишеш свою квартиру до дрібниць'),
  'city3': ('🚏', 'Знайдеш потрібне місце в місті'),
  'outside': ('🌼', 'Розкажеш, що бачиш на прогулянці'),
  'clothes3': ('🧢', 'Збереш речі у відпустку'),
  'hobbies': ('🎵', 'Розкажеш, що любиш робити у вільний час'),
  'verbs5': ('🎒', 'Попросиш щось дати або принести'),
  'routine': ('🛏', 'Розкажеш, як минає твій день'),
  'likes': ('❤️', 'Скажеш, що любиш і чого не любиш'),
  'numbers3': ('💯', 'Назвеш вік, рік і порядок'),
  'calendar': ('🗓', 'Назвеш дату і місяць'),
  'where': ('📍', 'Скажеш, де лежить річ'),
  'animals3': ('🦁', 'Розкажеш про тварин у зоопарку'),
  'describe5': ('⚖️', 'Опишеш речі: повне чи порожнє, важке чи легке'),
  'family3': ('👴', 'Розкажеш про всю родину'),
  'kitchen2': ('🫖', 'Поставиш чайник і накриєш на стіл'),
  'treats': ('🍦', 'Замовиш морозиво чи лимонад'),
  'vegetables': ('🥦', 'Купиш овочі на ринку'),
  'fruit2': ('🍉', 'Зробиш фруктовий салат'),
  'body3': ('💪', 'Покажеш лікарю, де болить'),
  'clothes4': ('👔', 'Підбереш одяг для роботи і пляжу'),
  'sport3': ('🎾', 'Поговориш про улюблений спорт'),
  'jobs3': ('🎨', 'Розкажеш, хто ким працює'),
  'state': ('😋', 'Скажеш, що хочеш їсти, пити чи спати'),
  'verbs6': ('🤸', 'Опишеш, хто що робить'),
  'verbs7': ('👂', 'Скажеш, що бачиш, чуєш і знаєш'),
  'verbs8': ('🛠', 'Скажеш, що робиш і що шукаєш'),
  'house4': ('🛋', 'Опишеш вітальню і ванну'),
  'places2': ('🏰', 'Розкажеш, де ти був'),
  'school3': ('📏', 'Попросиш ручку чи аркуш на уроці'),
  'meet': ('🤝', 'Познайомишся і назвеш ім\'я по буквах'),
  'opposites': ('↔️', 'Опишеш речі: брудне чи чисте, тонке чи товсте'),
  'face': ('🙂', 'Опишеш обличчя людини'),
  'drinks2': ('🥤', 'Замовиш смузі, какао чи газовану воду'),
  'pets': ('🐹', 'Розкажеш про свого улюбленця'),
  'toys': ('🧸', 'Обереш подарунок дитині'),
  'verbs9': ('✂️', 'Скажеш, що ріжеш, торкаєшся чи ховаєш'),
  'chores': ('🧹', 'Домовишся, хто що робить удома'),
  'clock': ('🕰', 'Скажеш і зрозумієш, котра година'),
  'sky': ('🌈', 'Розкажеш про погоду і небо'),
  'transport3': ('⛴', 'Поїдеш поромом чи самокатом'),
  'food4': ('🍕', 'Замовиш піцу, бургер чи локшину'),
  'house5': ('🔌', 'Знайдеш пульт, розетку і вимикач'),
  'feelings5': ('🍀', 'Скажеш, як ти почуваєшся'),
  'places3': ('🏪', 'Знайдеш книгарню, заправку чи поліцію'),
  'ordinals': ('🥉', 'Скажеш, який ти за рахунком і яке число'),
  'hotel': ('🏨', 'Поселишся в готелі без проблем'),
  'cafe2': ('🍰', 'Замовиш десерт і скажеш, що смачно'),
  'weather2': ('🌤', 'Розкажеш прогноз погоди'),
  'phone': ('📞', 'Подзвониш і напишеш повідомлення'),
  'housework': ('🧹', 'Домовишся, хто що робить удома'),
  'clothes2': ('🧥', 'Скажеш, що одягнути в дорогу'),
  'looks': ('🧔', 'Опишеш, як виглядає людина'),
  'town': ('🎭', 'Знайдеш аптеку, кіно і ринок'),
  'travel3': ('🎒', 'Знайдеш свою платформу і місце'),
  'past3': ('🕰', 'Розкажеш, як пройшли вихідні'),
  'compare': ('⚖️', 'Порівняєш речі й ціни'),
  'often': ('🔁', 'Скажеш, як часто щось робиш'),
  'friends': ('🎉', 'Запросиш друзів у гості'),
  'it_devices': ('🖨', 'Збережеш файл і знайдеш потрібну папку'),
  'it_web': ('🌐', 'Увійдеш в акаунт і оновиш програму'),
  'ai_basic': ('💬', 'Поговориш із чат-ботом англійською'),
  'events': ('💍', 'Привітаєш друзів зі святом'),
  'illness': ('🤧', 'Поясниш лікарю, що з тобою'),
  'cooking': ('🍳', 'Приготуєш страву за рецептом'),
  'money2': ('👛', 'Порахуєш гроші і скажеш, що тобі не по кишені'),
  'jobs2': ('🧑‍🔧', 'Розкажеш, хто чим займається'),
  'school2': ('📚', 'Розкажеш про улюблені предмети'),
  'countries': ('🌍', 'Розкажеш, звідки ти і де бував'),
  'past4': ('⏪', 'Розкажеш, що сталося вчора'),
  'time3': ('⏳', 'Скажеш, коли це було або буде'),
  'sport2': ('🏆', 'Обговориш матч з друзями'),
  'repairs': ('🔨', 'Попросиш інструмент і полагодиш дрібницю'),
  'nature2': ('🌊', 'Опишеш море, гори і пустелю'),
  'adverbs': ('🐢', 'Скажеш, як саме щось робиш'),
  'it_apps': ('📲', 'Розберешся з програмою і сповіщеннями'),
  'it_team': ('🗂', 'Розкажеш на мітингу, що робиш'),
  'ai_chat': ('🪄', 'Попросиш ШІ переписати текст як треба'),
  'health3': ('🚑', 'Викличеш швидку і поясниш, що сталося'),
  'driving': ('🚗', 'Порозумієшся з поліцейським на дорозі'),
  'weather3': ('⛈', 'Зрозумієш прогноз погоди англійською'),
  'shop_online': ('📦', 'Замовиш річ в інтернеті і знайдеш посилку'),
  'character2': ('🦁', 'Опишеш характер друга чи колеги'),
  'moving': ('🚚', 'Організуєш переїзд і поясниш вантажникам, що куди'),
  'jobhunt': ('📄', 'Надішлеш резюме і поговориш з рекрутером'),
  'phrasal3': ('🧩', 'Скажеш коротко і по-живому, як британці'),
  'used_to': ('🕰', 'Розкажеш, як було раніше і як тепер'),
  'flavour': ('🍋', 'Скажеш, який смак у страви, і спитаєш про склад'),
  'series': ('🎬', 'Обговориш серіал і фільм з друзями'),
  'city4': ('🏙', 'Поговориш про свій район і дорогу на роботу'),
  'it_web2': ('🖥', 'Розкажеш, як влаштований сайт'),
  'it_debug': ('🐞', 'Знайдеш баг і поясниш колегам, що сталося'),
  'ai_check': ('🔍', 'Перевіриш відповідь ШІ і не повіриш вигадкам'),
  'docs_guide': ('📘', 'Знайдеш потрібне в посібнику до програми'),
  'crime': ('🚓', 'Заявиш у поліцію про крадіжку'),
  'wedding': ('💍', 'Привітаєш молодят на весіллі'),
  'garden': ('🌱', 'Поговориш із сусідом про город'),
  'appointments': ('📅', 'Запишешся чи перенесеш прийом'),
  'talk2': ('🤫', 'Опишеш, як хтось говорить'),
  'charity': ('🤝', 'Станеш волонтером'),
  'disasters': ('🌪', 'Зрозумієш новини про стихійне лихо'),
  'sleep': ('😴', 'Розкажеш, як спав'),
  'phrasal4': ('🔗', 'Скажеш як носій: show up, get over'),
  'sequence': ('⏱', 'Розкажеш історію по порядку'),
  'music': ('🎸', 'Поговориш про музику і концерти'),
  'workday': ('🗓', 'Домовишся про зміни й відпустку'),
  'it_git': ('🌿', 'Попрацюєш із гілками й pull request'),
  'it_mobile': ('📱', 'Опишеш мобільний застосунок'),
  'ai_prompt': ('✍️', 'Напишеш добрий запит до ШІ'),
  'docs_setup': ('🧰', 'Встановиш програму за інструкцією'),
  'contest': ('🏅', 'Обговориш матч і турнір з уболівальниками'),
  'fault': ('🙊', 'Визнаєш помилку і не дозволиш звинуватити себе даремно'),
  'ing_verbs': ('🔁', 'Скажеш, що любиш, чого уникаєш і що терпіти не можеш'),
  'generations': ('👪', 'Розкажеш історію своєї родини'),
  'choices': ('⚖️', 'Зважиш за і проти і приймеш рішення'),
  'energy': ('🔋', 'Розкажеш, як ви живете без світла і як економите енергію'),
  'inventions': ('💡', 'Розкажеш, хто що винайшов і відкрив'),
  'traditions': ('🎆', 'Розповіси іноземцю про українські свята'),
  'injuries': ('🩹', 'Поясниш лікарю, що трапилося і де болить'),
  'paperwork': ('📄', 'Оформиш документи в установі за кордоном'),
  'friendship': ('🤝', 'Розкажеш про друзів і знайдеш нових'),
  'travel5': ('🛄', 'Розв\'яжеш проблему в аеропорту, коли все пішло не так'),
  'it_hardware': ('🖥', 'Обереш деталі й сам оновиш комп\'ютер'),
  'it_terminal': ('⌨️', 'Запустиш програму з командного рядка'),
  'ai_local': ('🏠', 'Запустиш ШІ у себе на комп\'ютері без інтернету'),
  'docs_faq': ('❓', 'Знайдеш у документації відповідь і перевіриш вимоги'),
  'history': ('🏰', 'Розкажеш іноземцю про історію своєї країни'),
  'photos': ('📷', 'Поговориш про фото і налаштуєш камеру'),
  'pet_care': ('🐕', 'Подбаєш про собаку чи кота і поговориш з ветеринаром'),
  'body_lang': ('🤨', 'Зрозумієш жести і погляди без слів'),
  'hiking': ('🥾', 'Сплануєш похід у Карпати й розкажеш про нього'),
  'delays': ('🚧', 'Впораєшся зі скасованим поїздом і страйком'),
  'diet': ('🥗', 'Поговориш про раціон і поживність їжі'),
  'phrasal6': ('🔑', 'Скажеш, з ким ладнаєш і як даєш собі раду'),
  'if_would': ('🎰', 'Помрієш уголос: що б ти зробив, якби…'),
  'promises': ('🤞', 'Пообіцяєш і поясниш, чому не зміг дотримати слова'),
  'neighbours': ('🏢', 'Домовишся із сусідами про ремонт і шум'),
  'space': ('🚀', 'Поговориш про планети, ракети й космонавтів'),
  'it_network': ('📶', 'Налаштуєш роутер і знайдеш, чому повільний інтернет'),
  'it_release': ('🏷', 'Зрозумієш, яку версію ставити і коли буде оновлення'),
  'ai_code': ('🧑‍💻', 'Писатимеш код разом із ШІ-помічником'),
  'docs_tutorial': ('🧭', 'Пройдеш туторіал крок за кроком і запустиш приклад'),
  'fashion': ('👗', 'Поговориш про моду і вибереш стильний образ'),
  'insurance': ('🛡', 'Оформиш страховку і поясниш, що сталося'),
  'festival': ('🎪', 'Поїдеш на фестиваль і не загубишся в натовпі'),
  'habits': ('🔁', 'Розкажеш, як позбуваєшся шкідливих звичок'),
  'wildlife': ('🦉', 'Поговориш про рідкісних тварин і як їх захистити'),
  'medicine': ('💊', 'Поговориш із лікарем про ліки й алергію'),
  'relative': ('🔗', 'Скажеш «чий», «будь-хто» і «що завгодно»'),
  'phrasal7': ('🧗', 'Скажеш, що почав нове хобі й чим усе закінчилося'),
  'conflict': ('🕊', 'Посваришся без образ і помиришся'),
  'football': ('⚽', 'Обговориш матч і правила футболу'),
  'memories': ('🧠', 'Розкажеш про спогади й як краще запам\'ятовувати'),
  'parenting': ('🧸', 'Поговориш про малюків, садочок і кишенькові гроші'),
  'it_files': ('🗂', 'Запакуєш, розпакуєш і врятуєш пошкоджений файл'),
  'it_accounts': ('🔐', 'Захистиш акаунт і відновиш доступ'),
  'ai_data': ('📊', 'Зрозумієш, на яких даних вчать і перевіряють модель'),
  'docs_changelog': ('📝', 'Прочитаєш список змін і вирішиш, чи оновлюватися'),
  'at_border': ('🛂', 'Пройдеш паспортний контроль і митницю без нервів'),
  'stress2': ('🧘', 'Розкажеш, як справляєшся з тиском і відновлюєш сили'),
  'advice': ('💡', 'Попросиш поради і порадиш іншим без нав\'язливості'),
  'phrasal8': ('🔍', 'Скажеш, що розберешся з проблемою і не відстанеш'),
  'decorating': ('🪚', 'Домовишся з майстрами про ремонт і обереш матеріали'),
  'teamwork': (
    '🤝',
    'Працюватимеш у команді: ділитимешся ідеями і допомагатимеш',
  ),
  'formal_mail': (
    '✉',
    'Напишеш ввічливий діловий лист від звертання до підпису',
  ),
  'bike': ('🚲', 'Полагодиш проколене колесо і поїдеш велодоріжкою'),
  'returns': ('📦', 'Повернеш бракований товар і отримаєш заміну'),
  'community': ('🏘', 'Поскаржишся на яму на дорозі і підпишеш петицію'),
  'recipes': ('🥄', 'Приготуєш страву за англійським рецептом'),
  'skills': ('🎯', 'Розкажеш, чого навчився сам і в чому ти експерт'),
  'it_install': ('💿', 'Встановиш програму і перевіриш системні вимоги'),
  'it_os': ('🖥', 'Зрозумієш, що таке ядро, розділ диска і прошивка'),
  'ai_translate': ('🌐', 'Перевіриш машинний переклад і знайдеш помилки'),
  'docs_readme': ('📘', 'Прочитаєш README і запустиш проєкт з GitHub'),
  'time_mgmt': ('⏱', 'Сплануєш день і встигнеш головне без поспіху'),
  'online_study': (
    '🎓',
    'Запишешся на онлайн-курс і здаси всі завдання вчасно',
  ),
  'travel_booking': ('🧳', 'Забронюєш квитки і вибереш зручне місце в літаку'),
  'sales': ('🏷', 'Знайдеш найвигіднішу ціну і скористаєшся промокодом'),
  'hotel2': (
    '🛎',
    'Попросиш на рецепції все виправити і отримаєш пізній виїзд',
  ),
  'car_rent': ('🚙', 'Візьмеш авто напрокат і повернеш без зайвих штрафів'),
  'phrasal9': ('📚', 'Скажеш, що наздоженеш групу і здаси роботу вчасно'),
  'intensifiers': (
    '💥',
    'Скажеш «трохи», «досить» і «абсолютно» точно до місця',
  ),
  'first_day': ('🪪', 'Пройдеш перший день на новій роботі впевнено'),
  'bills': ('🧮', 'Розберешся з рахунками за світло і газ'),
  'market': ('🧺', 'Поторгуєшся на ринку і купиш найсвіжіше'),
  'phone_plan': (
    '📶',
    'Обереш вигідний мобільний тариф і не переплатиш у роумінгу',
  ),
  'it_browser': (
    '🧭',
    'Налаштуєш браузер: закладки, розширення, приватний режим',
  ),
  'it_sheets': ('📈', 'Порахуєш суму і зробиш зведену таблицю'),
  'ai_summary': ('📝', 'Попросиш ШІ стисло переказати довгий текст'),
  'docs_license': ('⚖', 'Зрозумієш, що дозволяє ліцензія програми'),
  'plans2': ('🗓', 'Скажеш, що точно або, мабуть, зробиш'),
  'shopping2': ('🧾', 'Повернеш або обміняєш покупку'),
  'fitness': ('🏋️', 'Поговориш із тренером у спортзалі'),
  'housing': ('🔑', 'Знімеш квартиру і зрозумієш договір'),
  'feelings3': ('😮‍💨', 'Скажеш, що хвилюєшся або тобі полегшало'),
  'travel4': ('🛂', 'Розберешся, якщо рейс скасували'),
  'phrasal': ('🧩', 'Зрозумієш give up, find out, set up'),
  'modals': ('⚠️', 'Даси пораду і скажеш, що можна, а що ні'),
  'reported': ('🗣', 'Перекажеш, що сказав інший'),
  'culture': ('🎨', 'Підеш на концерт чи виставку'),
  'services': ('📮', 'Надішлеш посилку і знімеш гроші'),
  'project': ('📋', 'Розкажеш на роботі, як іде проєкт'),
  'it_data': ('🗃', 'Напишеш запит і відсортуєш таблицю'),
  'it_tools': ('⌨️', 'Працюватимеш із Git і терміналом'),
  'ai_use': ('🎯', 'Напишеш ШІ точне завдання'),
  'docs_api': ('📘', 'Прочитаєш довідник API'),
  'idioms2': ('🎭', 'Зрозумієш ідіоми в серіалах і розмовах'),
  'phrasal2': ('🧠', 'Скажеш come up with, figure out, take over'),
  'hedging': ('🤔', 'Говоритимеш обережно: likely, apparently'),
  'negotiation': ('🤝', 'Домовишся про ціну й умови'),
  'relationships': ('💞', 'Поговориш про стосунки й непорозуміння'),
  'politics': ('🗳', 'Зрозумієш новини про вибори й реформи'),
  'law2': ('⚖️', 'Розберешся в новинах про суд'),
  'economy': ('💹', 'Поговориш про податки, кредит та іпотеку'),
  'abroad2': ('🌍', 'Облаштуєшся в іншій країні'),
  'writing': ('✍️', 'Напишеш чіткий лист чи звіт'),
  'presentation': ('📊', 'Проведеш презентацію англійською'),
  'it_devops': ('🚀', 'Випустиш нову версію і розберешся зі збоєм'),
  'it_arch': ('🏗', 'Поясниш, як побудована програма'),
  'ai_agents': ('🤖', 'Зрозумієш, як працюють ШІ-агенти'),
  'ai_ethics': ('🛡', 'Прочитаєш правила безпечного ШІ'),
  'docs_spec': ('📐', 'Прочитаєш специфікацію і знайдеш обмеження'),
  'idioms3': ('🎯', 'Скажеш живою мовою, як британці на роботі'),
  'collocations': ('🧱', 'Скажеш природно: make, take, do у потрібних місцях'),
  'modals2': ('🔙', 'Скажеш, що слід було зробити інакше'),
  'news': ('📰', 'Зрозумієш новини і відрізниш правду від фейку'),
  'feelings4': ('🌋', 'Точно опишеш, що відчуваєш'),
  'finance': ('🏦', 'Відкриєш рахунок і розберешся з відсотками'),
  'complaints': ('📢', 'Поскаржишся ввічливо і отримаєш компенсацію'),
  'sustainability': ('♻️', 'Поговориш про екологію, енергію і відходи'),
  'leadership': ('🧭', 'Поведеш команду і домовишся з усіма'),
  'critical': ('🧠', 'Перевіриш аргументи і знайдеш слабке місце'),
  'wellbeing': ('🌿', 'Поговориш про стрес і вигорання і попросиш підтримки'),
  'arts': ('🎨', 'Поговориш про картини, музику і виставки'),
  'it_perf': ('⚡', 'Знайдеш, чому програма гальмує, і пришвидшиш її'),
  'it_review': ('👀', 'Пройдеш код-рев\'ю і чемно відповіси на коментарі'),
  'ai_train': ('🏋', 'Розкажеш, як донавчити модель на своїх даних'),
  'docs_legal': ('⚖️', 'Зрозумієш ліцензію і умови використання програми'),
  'idioms4': ('🐘', 'Скажеш як носій: the elephant in the room'),
  'phrasal5': ('🔗', 'Скажеш як носій: sort out, rule out'),
  'wishes': ('💭', 'Скажеш, про що шкодуєш і чого прагнеш'),
  'persuasion': ('🗣', 'Переконаєш співрозмовника аргументами'),
  'media2': ('📲', 'Відрізниш новину від фейку в стрічці'),
  'psychology': ('🧠', 'Поговориш про характер і звички'),
  'innovation': ('💡', 'Розкажеш про новий винахід чи стартап'),
  'urban': ('🏙', 'Обговориш, як зробити місто зручнішим'),
  'marketing': ('📣', 'Придумаєш, як прорекламувати продукт'),
  'interview2': ('🤝', 'Пройдеш другий етап співбесіди'),
  'disputes': ('🕊', 'Помиришся і знайдеш спільну мову'),
  'linkers4': ('🧩', 'Напишеш зв\'язний текст із висновком'),
  'it_testing': ('✅', 'Напишеш тести, яким довіряє команда'),
  'it_db': ('🗄', 'Зміниш структуру бази й нічого не втратиш'),
  'ai_vision': ('👁', 'Попросиш ШІ описати фото чи розшифрувати запис'),
  'docs_paper': ('📑', 'Прочитаєш наукову статтю про ШІ'),
};

const appVersion = '0.37';

List<Word> get allWords => [for (final g in groups) ...g.words];

bool groupFinished(Progress p, WordGroup g) =>
    g.words.every((w) => p.isLearned(w.id));

/// Групи в порядку плану: спершу від обраного рівня ([Progress.startLevel])
/// і далі, потім пропущені рівні.
List<WordGroup> planGroups(Progress p) {
  final start = levels.indexWhere((l) => l.id == p.startLevel);
  if (start <= 0) return groups;
  bool after(WordGroup g) => levels.indexWhere((l) => l.id == g.level) >= start;
  return [...groups.where(after), ...groups.where((g) => !after(g))];
}

/// Поточний рівень: перший за планом, у якому ще є невивчена група.
Level currentLevel(Progress p) {
  for (final g in planGroups(p)) {
    if (!groupFinished(p, g)) return levelById(g.level);
  }
  return levels.last;
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final learned = progress.learnedCount(allWords.map((w) => w.id));
    final level = currentLevel(progress);
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: const Text('Рівень'),
            subtitle: Text('${level.title} · ${level.about}'),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: const Text('Вивчено слів'),
            subtitle: Text('$learned з ${allWords.length}'),
          ),
          ListTile(
            leading: const Icon(Icons.abc),
            title: const Text('Пройдено букв'),
            subtitle: Text(
              '${progress.lettersDone.length} з ${letters.length}',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.construction_outlined),
            title: Text('Скоро'),
            subtitle: Text(
              'Тест рівня, вибір професії-нагороди і британська/американська вимова.',
            ),
          ),
        ],
      ),
    );
  }
}

class DictionaryScreen extends StatefulWidget {
  const DictionaryScreen({
    super.key,
    required this.progress,
    required this.audio,
  });

  final Progress progress;
  final AudioService audio;

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.progress;
    final q = _search.text;
    final shown = [
      for (final g in groups)
        (g, g.words.where((w) => wordMatches(w, q)).toList()),
    ].where((e) => e.$2.isNotEmpty).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Словник')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _search,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Слово українською або англійською',
                  border: const OutlineInputBorder(),
                  isDense: true,
                  suffixIcon: q.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Очистити',
                          icon: const Icon(Icons.clear),
                          onPressed: () => setState(_search.clear),
                        ),
                ),
              ),
            ),
            Expanded(
              child: shown.isEmpty
                  ? const Center(child: Text('Нічого не знайдено'))
                  : ListView(
                      children: [
                        for (final (g, words) in shown) ...[
                          ListTile(
                            title: Text(
                              g.level == '0'
                                  ? g.title
                                  : '${g.title} · ${g.level}',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                  ),
                            ),
                            dense: true,
                          ),
                          for (final w in words)
                            ListTile(
                              leading: Icon(
                                progress.isLearned(w.id)
                                    ? Icons.check_circle
                                    : progress.isStarted(w.id)
                                    ? Icons.timelapse
                                    : Icons.circle_outlined,
                              ),
                              title: Text('${w.en}  ${w.ipa}'),
                              subtitle: Text(w.uk),
                              trailing: const Icon(Icons.volume_up),
                              onTap: () => widget.audio.speakReference(
                                w.en,
                                asset: 'assets/audio/w_${w.id}.ogg',
                              ),
                            ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.progress,
    required this.audio,
  });

  final Progress progress;
  final AudioService audio;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final p = widget.progress;
    return Scaffold(
      appBar: AppBar(title: const Text('Налаштування')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Автозапис після еталону'),
            subtitle: const Text('Запис вмикається сам через 1 секунду'),
            value: p.autoRecord,
            onChanged: (v) async {
              await p.setAutoRecord(v);
              setState(() {});
            },
          ),
          SwitchListTile(
            title: const Text('Перевірка вимови'),
            subtitle: const Text(
              'Після запису показує, що почув розпізнавач (офлайн). '
              'Це підказка: зараховуєш слово ти. Еталони озвучені з '
              'британським акцентом, а розпізнавач навчений на '
              'американській англійській, тому британські голосні '
              'інколи чує неточно.',
            ),
            value: p.checkPronunciation,
            onChanged: (v) async {
              await p.setCheckPronunciation(v);
              setState(() {});
            },
          ),
          const Divider(),
          ListTile(
            leading: Icon(brandIcon(context)),
            title: const Text('Колір і значок'),
            subtitle: const Text(
              'Новий колір відкривається з кожним новим рівнем.',
            ),
          ),
          RadioGroup<String>(
            groupValue: p.chosenTheme ?? 'auto',
            onChanged: (v) async {
              await p.setChosenTheme(v == 'auto' ? null : v);
              themeNotifier.value = activeTheme(p);
              setState(() {});
            },
            child: Column(
              children: [
                const RadioListTile<String>(
                  value: 'auto',
                  title: Text('Автоматично'),
                  subtitle: Text('Колір найвищого відкритого рівня'),
                ),
                for (final t in levelThemes)
                  p.unlockedThemes.contains(t.levelId)
                      ? RadioListTile<String>(
                          value: t.levelId,
                          title: Text(t.name),
                          subtitle: Text(
                            'Значок «${t.badge}» · рівень ${t.levelId}',
                          ),
                          secondary: CircleAvatar(
                            backgroundColor: t.light,
                            child: Icon(t.icon, color: t.seed),
                          ),
                        )
                      : ListTile(
                          enabled: false,
                          leading: const SizedBox(
                            width: 48,
                            child: Icon(Icons.lock_outline),
                          ),
                          title: Text(t.name),
                          subtitle: Text('Відкриється на рівні ${t.levelId}'),
                          trailing: CircleAvatar(
                            backgroundColor: t.light.withValues(alpha: 0.4),
                            child: Icon(t.icon, color: Colors.grey),
                          ),
                        ),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.graphic_eq),
            title: const Text('Останній запис (діагностика)'),
            subtitle: Text(widget.audio.pronunciation.lastInfo),
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('Приватність'),
            subtitle: Text(
              'Записи голосу лишаються лише на телефоні і стираються після кожного слова.',
            ),
          ),
        ],
      ),
    );
  }
}

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Досягнення')),
      body: ListView(
        children: [
          for (final g in groups)
            ListTile(
              leading: Text(
                rewards[g.id]?.$1 ?? '⭐',
                style: TextStyle(
                  fontSize: 28,
                  color: groupFinished(progress, g) ? null : Colors.grey,
                ),
              ),
              title: Text(rewards[g.id]?.$2 ?? g.title),
              subtitle: Text(
                groupFinished(progress, g)
                    ? 'Відкрито'
                    : 'Вивчи групу «${g.title}»',
              ),
              trailing: Icon(
                groupFinished(progress, g) ? Icons.lock_open : Icons.lock,
              ),
            ),
        ],
      ),
    );
  }
}

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final p = progress;
    final theme = Theme.of(context);
    final ids = allWords.map((w) => w.id).toList();
    final learned = p.learnedCount(ids);
    final inWork = ids
        .where((id) => p.isStarted(id) && !p.isLearned(id))
        .length;
    final due = ids.where(p.isDue).length;
    final finished = groups.where((g) => groupFinished(p, g)).length;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final week = [
      for (var i = 6; i >= 0; i--)
        DateTime(today.year, today.month, today.day - i),
    ];
    final wordsToday = p.studyWords[Progress.dayKey(today)] ?? 0;
    final weekMinutes = week.fold(0, (a, d) => a + p.minutesOn(d));
    final passedTests = [
      for (final l in levels)
        if (p.levelTestBest(l.id) case final best?) '${l.id}: $best%',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              _StatTile(
                icon: Icons.local_fire_department,
                iconColor: Colors.deepOrange,
                value: '${p.currentStreak()}',
                label: 'днів поспіль',
                detail: 'рекорд ${p.bestStreak}',
              ),
              const SizedBox(width: 8),
              _StatTile(
                icon: Icons.check_circle_outline,
                iconColor: theme.colorScheme.primary,
                value: '$learned',
                label: 'слів вивчено',
                detail: 'з ${ids.length}',
              ),
              const SizedBox(width: 8),
              _StatTile(
                icon: Icons.timer_outlined,
                iconColor: theme.colorScheme.primary,
                value: '${p.minutesOn(today)}',
                label: 'хв сьогодні',
                detail: 'слів сьогодні $wordsToday',
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Хвилини за тиждень · разом $weekMinutes',
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          _WeekChart(
            days: week,
            minutes: [for (final d in week) p.minutesOn(d)],
          ),
          const SizedBox(height: 8),
          Text(
            'Рахується час на екранах тренування, речень, букв, '
            'граматики й тесту. День іде в серію, якщо тренувався '
            'хоча б хвилину або вимовив хоч одне слово.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          const Divider(),
          _StatRow('Усього хвилин', '${p.totalMinutes}'),
          _StatRow('Днів із заняттями', '${p.activeDays.length}'),
          _StatRow('Слова, які вчиш зараз', '$inWork'),
          _StatRow('Чекають повторення', '$due'),
          _StatRow('Пройдено груп', '$finished / ${groups.length}'),
          _StatRow(
            'Речення та діалоги',
            '${p.talksDone.length} / ${allTalks.length}',
          ),
          _StatRow(
            'Пройдено букв',
            '${p.lettersDone.length} / ${letters.length}',
          ),
          _StatRow(
            'Тести вимови',
            passedTests.isEmpty ? 'ще не було' : passedTests.join(', '),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
    required this.detail,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            Text(
              detail,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow(this.title, this.value);

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    title: Text(title),
    trailing: Text(value, style: Theme.of(context).textTheme.titleSmall),
  );
}

/// Стовпчики хвилин за 7 днів; сьогодні справа і з підписом.
class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.days, required this.minutes});

  final List<DateTime> days;
  final List<int> minutes;

  static const _names = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Нд'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final top = minutes.fold(0, (a, b) => b > a ? b : a);
    const height = 110.0;
    return SizedBox(
      height: height + 44,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < days.length; i++)
            Expanded(
              child: Tooltip(
                message: '${minutes[i]} хв',
                triggerMode: TooltipTriggerMode.tap,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      height: 16,
                      child: i == days.length - 1 || minutes[i] == top
                          ? Text(
                              '${minutes[i]}',
                              style: theme.textTheme.labelSmall,
                            )
                          : null,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      height: top == 0
                          ? 2
                          : (minutes[i] / top * height).clamp(2, height),
                      decoration: BoxDecoration(
                        color: minutes[i] == 0
                            ? scheme.outlineVariant
                            : scheme.primary,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      i == days.length - 1
                          ? 'Сьогодні'
                          : _names[days[i].weekday - 1],
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: i == days.length - 1
                            ? FontWeight.bold
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Як працює навчання: повтори, коли слово вивчене, як перейти на рівень.
class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget section(IconData icon, String title, String text) => ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title, style: theme.textTheme.titleSmall),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(text, style: theme.textTheme.bodyMedium),
      ),
    );
    final later = Progress.intervals.skip(Progress.daysToLearn - 1).join(', ');
    return Scaffold(
      appBar: AppBar(title: const Text('Правила')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          section(
            Icons.record_voice_over_outlined,
            'Одне тренування слова',
            'Слухаєш еталон і повторюєш слово $requiredRepeats рази. '
                'Потім кажеш його в реченні. Після кожного запису ти сам '
                'вирішуєш, чи звучить правильно: підказка розпізнавача '
                'лише допомагає.',
          ),
          section(
            Icons.event_repeat,
            'Коли слово вивчене',
            'Слово треба вимовити ${Progress.daysToLearn} різні дні '
                'поспіль. Перші дні воно з\'являється щодня в «Повторенні». '
                'На ${Progress.daysToLearn}-й день слово вивчене ✓. Повтор '
                'того самого дня не рахується.',
          ),
          section(
            Icons.schedule,
            'Далі все рідше',
            'Вивчене слово повертається через $later днів. '
                'Якщо пропустити повторення більше ніж на '
                '${Progress.graceDays} дні, слово знову стає невивченим.',
          ),
          section(
            Icons.timelapse,
            'Значки в словнику',
            '○ ще не вчили, ◔ вчиш зараз, ✓ вивчене.',
          ),
          section(
            Icons.flag_outlined,
            'Перехід на наступний рівень',
            'Рівень пройдено, коли вивчені всі слова всіх його груп. '
                'Тоді «Далі за планом» веде до наступного рівня. Групи '
                'будь-якого рівня можна обрати й раніше в меню вибору слів.',
          ),
          section(
            Icons.emoji_events_outlined,
            'Нагороди',
            'За кожну повністю вивчену групу відкривається можливість, '
                'наприклад «Замовиш каву й суп у кафе».',
          ),
          section(
            Icons.forum_outlined,
            'Речення та діалоги',
            'Говориш цілі фрази. У діалозі співрозмовник (чоловічий голос) '
                'каже свою репліку, а ти свою. Після проходження можна '
                'помінятися ролями або повторити без англійського тексту, '
                'з пам\'яті. Слова тут не зараховуються: це практика.',
          ),
          section(
            Icons.spellcheck,
            'Перевірка граматики',
            'Набираєш слова й складаєш речення без мікрофона. '
                'Він допомагає запам\'ятати, але не зараховує слова.',
          ),
        ],
      ),
    );
  }
}

void showAbout(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Vymova'),
      content: const Text(
        'Версія $appVersion (прототип).\n\n'
        'Безкоштовно, без реклами, працює без інтернету. '
        'Відкритий код (GPL-3.0).\n\n'
        'Еталонні голоси: Kokoro (британська вимова).',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Добре'),
        ),
      ],
    ),
  );
}
