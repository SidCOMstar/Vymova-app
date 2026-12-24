/// Тексти для читання: короткі уривки в стилі документації IT і ШІ,
/// від A1 до B2. Тексти власні (не скопійовані з чужих документацій),
/// тож ліцензійних обмежень немає.
///
/// Озвучка: assets/audio/r_ID.ogg для кожного речення (ReadLine)
/// і g_СЛОВО.ogg для слів зі словничка читання (Gloss).
/// tools/kokoro/make_audio.py читає цей файл сам.
library;

import 'de/de_reading.dart';
import 'edition.dart';
import 'es/es_reading.dart';
import 'it/it_reading.dart';
import 'us_english.dart';

/// Одне речення тексту з перекладом.
class ReadLine {
  const ReadLine(this.id, this._en, this._uk);

  final String id;
  final String _en;
  final String _uk;

  /// У Vymova USA — американський варіант, якщо він інший.
  (String, String)? get _us => isUsa ? usReadLines[id] : null;
  String get en => _us?.$1 ?? _en;
  String get uk => _us?.$2 ?? _uk;
}

/// Питання на розуміння тексту.
class ReadQuiz {
  const ReadQuiz(this.question, this.options, this.answer);

  final String question;
  final List<String> options;

  /// Номер правильної відповіді в [options].
  final int answer;
}

class ReadText {
  const ReadText({
    required this.id,
    required this.level,
    required this.title,
    required this.titleUk,
    required this.kind,
    required this.lines,
    required this.quiz,
  });

  final String id;

  /// Id рівня з levels (words.dart).
  final String level;
  final String title;
  final String titleUk;

  /// Що це за текст: інструкція, README, лист…
  final String kind;
  final List<ReadLine> lines;
  final List<ReadQuiz> quiz;
}

/// Тексти поточного видання (у Vymova FR, ES і IT текстів ще нема).
List<ReadText> get readTexts => isDe
    ? deReadTexts
    : isEs
    ? esReadTexts
    : isIt
    ? itReadTexts
    : isFr
    ? const []
    : _enReadTexts;

const _enReadTexts = <ReadText>[
  // ---------------------------------------------------------------- A1
  ReadText(
    id: 'r1_wifi',
    level: 'A1',
    title: 'Connect to Wi-Fi',
    titleUk: 'Підключитися до Wi-Fi',
    kind: 'Інструкція в телефоні',
    lines: [
      ReadLine(
        'r1_wifi_1',
        'Open the Settings app on your phone.',
        'Відкрий застосунок «Налаштування» на телефоні.',
      ),
      ReadLine(
        'r1_wifi_2',
        'Tap Wi-Fi and turn it on.',
        'Торкнися Wi-Fi і увімкни його.',
      ),
      ReadLine(
        'r1_wifi_3',
        'Choose your network from the list.',
        'Вибери свою мережу зі списку.',
      ),
      ReadLine(
        'r1_wifi_4',
        'Enter the password and tap Connect.',
        'Введи пароль і натисни «Підключитися».',
      ),
      ReadLine(
        'r1_wifi_5',
        'When you see a tick, you are online.',
        'Коли побачиш галочку, ти в мережі.',
      ),
      ReadLine(
        'r1_wifi_6',
        'If it does not work, restart your phone.',
        'Якщо не працює, перезапусти телефон.',
      ),
    ],
    quiz: [
      ReadQuiz('Що треба зробити першим?', [
        'Відкрити «Налаштування»',
        'Перезапустити телефон',
        'Ввести пароль',
      ], 0),
      ReadQuiz('Що робити, якщо не працює?', [
        'Купити новий телефон',
        'Перезапустити телефон',
        'Вимкнути Wi-Fi',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r1_password',
    level: 'A1',
    title: 'Reset your password',
    titleUk: 'Скинути пароль',
    kind: 'Лист від сервісу',
    lines: [
      ReadLine(
        'r1_password_1',
        'Hello Anna, we got a request to reset your password.',
        'Привіт, Анно, ми отримали запит на скидання твого пароля.',
      ),
      ReadLine(
        'r1_password_2',
        'Click the button below to make a new password.',
        'Натисни кнопку нижче, щоб створити новий пароль.',
      ),
      ReadLine(
        'r1_password_3',
        'The link works for one hour.',
        'Посилання працює одну годину.',
      ),
      ReadLine(
        'r1_password_4',
        'Your new password must be eight letters or longer.',
        'Новий пароль має бути з восьми або більше літер.',
      ),
      ReadLine(
        'r1_password_5',
        'If you did not ask for this, you can ignore this email.',
        'Якщо ти цього не просив, можеш не зважати на цей лист.',
      ),
      ReadLine(
        'r1_password_6',
        'Thanks, the Support Team.',
        'Дякуємо, команда підтримки.',
      ),
    ],
    quiz: [
      ReadQuiz('Скільки працює посилання?', [
        'Один день',
        'Одну годину',
        'Тиждень',
      ], 1),
      ReadQuiz('Що робити, якщо ти не просив новий пароль?', [
        'Нічого, не зважати на лист',
        'Натиснути кнопку',
        'Написати команді',
      ], 0),
    ],
  ),
  ReadText(
    id: 'r1_error',
    level: 'A1',
    title: 'Something went wrong',
    titleUk: 'Щось пішло не так',
    kind: 'Повідомлення про помилку',
    lines: [
      ReadLine(
        'r1_error_1',
        'Oops! Something went wrong.',
        'Ой! Щось пішло не так.',
      ),
      ReadLine(
        'r1_error_2',
        'We cannot load this page right now.',
        'Ми не можемо завантажити цю сторінку зараз.',
      ),
      ReadLine(
        'r1_error_3',
        'Please check your internet connection.',
        'Будь ласка, перевір підключення до інтернету.',
      ),
      ReadLine(
        'r1_error_4',
        'Then tap Try again.',
        'Потім натисни «Спробувати ще раз».',
      ),
      ReadLine(
        'r1_error_5',
        'Your files are safe, and nothing is lost.',
        'Твої файли в безпеці, нічого не втрачено.',
      ),
      ReadLine(
        'r1_error_6',
        'Error: page not found.',
        'Помилка: сторінку не знайдено.',
      ),
    ],
    quiz: [
      ReadQuiz('Що треба перевірити?', [
        'Пароль',
        'Підключення до інтернету',
        'Батарею',
      ], 1),
      ReadQuiz('Що з файлами?', [
        'Вони втрачені',
        'Вони в безпеці',
        'Їх треба завантажити знову',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r1_ai',
    level: 'A1',
    title: 'Hi, I am your AI helper',
    titleUk: 'Привіт, я твій помічник ШІ',
    kind: 'Чат-бот',
    lines: [
      ReadLine(
        'r1_ai_1',
        'Hi! I am an AI helper.',
        'Привіт! Я помічник зі штучним інтелектом.',
      ),
      ReadLine(
        'r1_ai_2',
        'You can ask me questions in English.',
        'Ти можеш ставити мені питання англійською.',
      ),
      ReadLine(
        'r1_ai_3',
        'I can explain words and write short texts.',
        'Я можу пояснювати слова і писати короткі тексти.',
      ),
      ReadLine(
        'r1_ai_4',
        'Sometimes I make mistakes, so check important facts.',
        'Іноді я помиляюся, тому перевіряй важливі факти.',
      ),
      ReadLine(
        'r1_ai_5',
        'Please do not send me your passwords.',
        'Будь ласка, не надсилай мені свої паролі.',
      ),
      ReadLine(
        'r1_ai_6',
        'What do you want to learn today?',
        'Що ти хочеш вивчити сьогодні?',
      ),
    ],
    quiz: [
      ReadQuiz('Що помічник просить не надсилати?', [
        'Питання',
        'Паролі',
        'Тексти',
      ], 1),
      ReadQuiz('Чому треба перевіряти важливі факти?', [
        'Помічник іноді помиляється',
        'Помічник не знає англійської',
        'Факти секретні',
      ], 0),
    ],
  ),

  // ---------------------------------------------------------------- A2
  ReadText(
    id: 'r2_readme',
    level: 'A2',
    title: 'README: Weather App',
    titleUk: 'Опис проєкту: застосунок погоди',
    kind: 'README (опис проєкту на GitHub)',
    lines: [
      ReadLine(
        'r2_readme_1',
        'Weather App is a small app that shows the weather in your city.',
        'Weather App — це маленький застосунок, який показує погоду у твоєму місті.',
      ),
      ReadLine(
        'r2_readme_2',
        'It uses free data from an open weather service.',
        'Він використовує безкоштовні дані з відкритого сервісу погоди.',
      ),
      ReadLine(
        'r2_readme_3',
        'The app works on Android and in the browser.',
        'Застосунок працює на Android і в браузері.',
      ),
      ReadLine(
        'r2_readme_4',
        'To run it, you need Python and an internet connection.',
        'Щоб запустити його, потрібні Python і підключення до інтернету.',
      ),
      ReadLine(
        'r2_readme_5',
        'First, download the code and open the folder.',
        'Спершу завантаж код і відкрий папку.',
      ),
      ReadLine(
        'r2_readme_6',
        'Then run the main file and enter the name of your city.',
        'Потім запусти головний файл і введи назву свого міста.',
      ),
      ReadLine(
        'r2_readme_7',
        'If you find a bug, please open an issue on GitHub.',
        'Якщо знайдеш помилку, будь ласка, створи issue (запит) на GitHub.',
      ),
    ],
    quiz: [
      ReadQuiz('Що показує застосунок?', [
        'Новини',
        'Погоду',
        'Карту міста',
      ], 1),
      ReadQuiz('Що робити, якщо знайдеш помилку?', [
        'Видалити застосунок',
        'Створити issue на GitHub',
        'Написати в чат',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r2_install',
    level: 'A2',
    title: 'Install the app',
    titleUk: 'Встановити програму',
    kind: 'Інструкція зі встановлення',
    lines: [
      ReadLine(
        'r2_install_1',
        'Before you start, make sure your computer has enough free space.',
        'Перш ніж почати, переконайся, що на комп’ютері досить вільного місця.',
      ),
      ReadLine(
        'r2_install_2',
        'Download the installer from our official website.',
        'Завантаж інсталятор з нашого офіційного сайту.',
      ),
      ReadLine(
        'r2_install_3',
        'Do not download it from other websites, because it may not be safe.',
        'Не завантажуй його з інших сайтів, бо це може бути небезпечно.',
      ),
      ReadLine(
        'r2_install_4',
        'Open the file and follow the steps on the screen.',
        'Відкрий файл і виконуй кроки на екрані.',
      ),
      ReadLine(
        'r2_install_5',
        'The installation usually takes two or three minutes.',
        'Встановлення зазвичай триває дві-три хвилини.',
      ),
      ReadLine(
        'r2_install_6',
        'When it is finished, restart your computer.',
        'Коли воно завершиться, перезапусти комп’ютер.',
      ),
      ReadLine(
        'r2_install_7',
        'Now you can find the app in the Start menu.',
        'Тепер програму можна знайти в меню «Пуск».',
      ),
    ],
    quiz: [
      ReadQuiz('Звідки завантажувати інсталятор?', [
        'З будь-якого сайту',
        'З офіційного сайту',
        'З пошти',
      ], 1),
      ReadQuiz('Скільки зазвичай триває встановлення?', [
        'Дві-три хвилини',
        'Годину',
        'Пів дня',
      ], 0),
    ],
  ),
  ReadText(
    id: 'r2_update',
    level: 'A2',
    title: 'What is new in version two',
    titleUk: 'Що нового у версії 2',
    kind: 'Що нового (release notes)',
    lines: [
      ReadLine(
        'r2_update_1',
        'Version two is here, and we hope you like it.',
        'Версія 2 вже тут, і ми сподіваємося, що вона тобі сподобається.',
      ),
      ReadLine(
        'r2_update_2',
        'We added a dark theme, so your eyes can rest at night.',
        'Ми додали темну тему, щоб очі відпочивали вночі.',
      ),
      ReadLine(
        'r2_update_3',
        'The app now starts twice as fast.',
        'Тепер застосунок запускається вдвічі швидше.',
      ),
      ReadLine(
        'r2_update_4',
        'We fixed a bug that closed the app when you saved a photo.',
        'Ми виправили помилку, через яку застосунок закривався, коли ти зберігав фото.',
      ),
      ReadLine(
        'r2_update_5',
        'Search was slow, but now it is much faster.',
        'Пошук був повільним, а тепер він набагато швидший.',
      ),
      ReadLine(
        'r2_update_6',
        'We removed the old menu because few people used it.',
        'Ми прибрали старе меню, бо ним мало хто користувався.',
      ),
      ReadLine(
        'r2_update_7',
        'Thank you for your messages and ideas!',
        'Дякуємо за ваші повідомлення та ідеї!',
      ),
    ],
    quiz: [
      ReadQuiz('Що додали у версії 2?', [
        'Темну тему',
        'Нову гру',
        'Старе меню',
      ], 0),
      ReadQuiz('Чому прибрали старе меню?', [
        'Воно було повільним',
        'Мало хто ним користувався',
        'Воно закривало застосунок',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r2_prompt',
    level: 'A2',
    title: 'How to ask an AI a good question',
    titleUk: 'Як добре запитати ШІ',
    kind: 'Порада (гайд)',
    lines: [
      ReadLine(
        'r2_prompt_1',
        'An AI chat gives better answers when your question is clear.',
        'ШІ-чат дає кращі відповіді, коли твоє питання зрозуміле.',
      ),
      ReadLine(
        'r2_prompt_2',
        'Tell it who you are and what you need.',
        'Скажи йому, хто ти і що тобі потрібно.',
      ),
      ReadLine(
        'r2_prompt_3',
        'For example: I am a beginner, please explain it in simple words.',
        'Наприклад: «Я початківець, будь ласка, поясни простими словами».',
      ),
      ReadLine(
        'r2_prompt_4',
        'Give one task at a time, not ten tasks in one message.',
        'Давай одне завдання за раз, а не десять в одному повідомленні.',
      ),
      ReadLine(
        'r2_prompt_5',
        'If the answer is too long, ask for a shorter one.',
        'Якщо відповідь задовга, попроси коротшу.',
      ),
      ReadLine(
        'r2_prompt_6',
        'You can also show an example of the answer you want.',
        'Можна також показати приклад відповіді, яку ти хочеш.',
      ),
      ReadLine(
        'r2_prompt_7',
        'Remember that the AI can be wrong, so check the facts.',
        'Пам’ятай, що ШІ може помилятися, тож перевіряй факти.',
      ),
    ],
    quiz: [
      ReadQuiz('Скільки завдань краще давати за раз?', [
        'Одне',
        'Десять',
        'Скільки завгодно',
      ], 0),
      ReadQuiz('Що робити, якщо відповідь задовга?', [
        'Закрити чат',
        'Попросити коротшу',
        'Написати ще довше питання',
      ], 1),
    ],
  ),

  // ---------------------------------------------------------------- B1
  ReadText(
    id: 'r3_python',
    level: 'B1',
    title: 'Getting started with Python',
    titleUk: 'Перші кроки з Python',
    kind: 'Документація: вступ',
    lines: [
      ReadLine(
        'r3_python_1',
        'Python is a popular programming language that is easy to read.',
        'Python — популярна мова програмування, яку легко читати.',
      ),
      ReadLine(
        'r3_python_2',
        'Before writing any code, install Python from the official website.',
        'Перш ніж писати код, встанови Python з офіційного сайту.',
      ),
      ReadLine(
        'r3_python_3',
        'To check the installation, open a terminal and ask Python for its version.',
        'Щоб перевірити встановлення, відкрий термінал і запитай у Python його версію.',
      ),
      ReadLine(
        'r3_python_4',
        'Your first program can be just one line that prints a greeting.',
        'Твоя перша програма може бути лише одним рядком, який виводить привітання.',
      ),
      ReadLine(
        'r3_python_5',
        'Save your code in a text file and give it a short name.',
        'Збережи код у текстовому файлі й дай йому коротку назву.',
      ),
      ReadLine(
        'r3_python_6',
        'Then run the file, and the computer will follow your instructions line by line.',
        'Потім запусти файл, і комп’ютер виконуватиме твої інструкції рядок за рядком.',
      ),
      ReadLine(
        'r3_python_7',
        'If you see an error, read the last line of the message first.',
        'Якщо бачиш помилку, спершу прочитай останній рядок повідомлення.',
      ),
      ReadLine(
        'r3_python_8',
        'It usually tells you what went wrong and where.',
        'Зазвичай він каже, що пішло не так і де.',
      ),
    ],
    quiz: [
      ReadQuiz('Яку частину повідомлення про помилку читати першою?', [
        'Перший рядок',
        'Останній рядок',
        'Усе одразу',
      ], 1),
      ReadQuiz('Як комп’ютер виконує програму?', [
        'Рядок за рядком',
        'Випадково',
        'З кінця',
      ], 0),
    ],
  ),
  ReadText(
    id: 'r3_apikey',
    level: 'B1',
    title: 'API keys',
    titleUk: 'API-ключі',
    kind: 'Документація API',
    lines: [
      ReadLine(
        'r3_apikey_1',
        'To use our API, you need a personal API key.',
        'Щоб користуватися нашим API, потрібен особистий API-ключ.',
      ),
      ReadLine(
        'r3_apikey_2',
        'You can create a key on your account page after you sign in.',
        'Ключ можна створити на сторінці акаунта після входу.',
      ),
      ReadLine(
        'r3_apikey_3',
        'Every request must include the key, otherwise the server will reject it.',
        'Кожен запит має містити ключ, інакше сервер його відхилить.',
      ),
      ReadLine(
        'r3_apikey_4',
        'Treat your key like a password and never share it publicly.',
        'Стався до ключа як до пароля і ніколи не поширюй його публічно.',
      ),
      ReadLine(
        'r3_apikey_5',
        'Do not put it in code that you upload to GitHub.',
        'Не вставляй його в код, який завантажуєш на GitHub.',
      ),
      ReadLine(
        'r3_apikey_6',
        'A safer way is to store it in an environment variable.',
        'Безпечніше зберігати його у змінній середовища.',
      ),
      ReadLine(
        'r3_apikey_7',
        'If you think someone has stolen your key, delete it and create a new one.',
        'Якщо думаєш, що хтось украв твій ключ, видали його і створи новий.',
      ),
      ReadLine(
        'r3_apikey_8',
        'Old keys stop working immediately after they are deleted.',
        'Старі ключі перестають працювати одразу після видалення.',
      ),
    ],
    quiz: [
      ReadQuiz('Що станеться із запитом без ключа?', [
        'Сервер його відхилить',
        'Він спрацює повільніше',
        'Нічого',
      ], 0),
      ReadQuiz('Де безпечніше зберігати ключ?', [
        'У коді на GitHub',
        'У змінній середовища',
        'У публічному чаті',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r3_bug',
    level: 'B1',
    title: 'How to report a bug',
    titleUk: 'Як повідомити про помилку',
    kind: 'Правила для учасників проєкту',
    lines: [
      ReadLine(
        'r3_bug_1',
        'Thank you for helping us make this project better.',
        'Дякуємо, що допомагаєте нам зробити цей проєкт кращим.',
      ),
      ReadLine(
        'r3_bug_2',
        'Before you report a bug, search the existing issues to see if it is already known.',
        'Перш ніж повідомити про помилку, пошукай серед наявних issues, чи про неї вже відомо.',
      ),
      ReadLine(
        'r3_bug_3',
        'A good report explains what you did, what you expected, and what actually happened.',
        'Хороший звіт пояснює, що ти зробив, чого очікував і що сталося насправді.',
      ),
      ReadLine(
        'r3_bug_4',
        'Include the version of the app and the system you are using.',
        'Вкажи версію застосунку і систему, якою користуєшся.',
      ),
      ReadLine(
        'r3_bug_5',
        'Screenshots and error messages are very useful.',
        'Знімки екрана і повідомлення про помилки дуже корисні.',
      ),
      ReadLine(
        'r3_bug_6',
        'Please write one issue for each problem.',
        'Будь ласка, пиши окреме issue для кожної проблеми.',
      ),
      ReadLine(
        'r3_bug_7',
        'We read every report, but it may take a few days to reply.',
        'Ми читаємо кожен звіт, але відповідь може зайняти кілька днів.',
      ),
      ReadLine(
        'r3_bug_8',
        'Be polite, because everyone here is a volunteer.',
        'Будь ввічливим, бо всі тут волонтери.',
      ),
    ],
    quiz: [
      ReadQuiz('Що зробити перед тим, як повідомити про помилку?', [
        'Пошукати серед наявних issues',
        'Написати автору листа',
        'Перевстановити систему',
      ], 0),
      ReadQuiz('Чому треба бути ввічливим?', [
        'Інакше звіт видалять',
        'Усі тут волонтери',
        'Так вимагає закон',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r3_limits',
    level: 'B1',
    title: 'What an AI model can and cannot do',
    titleUk: 'Що модель ШІ може і чого не може',
    kind: 'Документація ШІ',
    lines: [
      ReadLine(
        'r3_limits_1',
        'Large language models are trained on huge amounts of text.',
        'Великі мовні моделі навчаються на величезних обсягах тексту.',
      ),
      ReadLine(
        'r3_limits_2',
        'They are good at summarising, translating and explaining ideas.',
        'Вони добре підсумовують, перекладають і пояснюють ідеї.',
      ),
      ReadLine(
        'r3_limits_3',
        'However, a model does not really know facts the way a person does.',
        'Однак модель насправді не знає фактів так, як людина.',
      ),
      ReadLine(
        'r3_limits_4',
        'It predicts the next words, so it can sometimes invent details.',
        'Вона передбачає наступні слова, тож іноді може вигадувати деталі.',
      ),
      ReadLine(
        'r3_limits_5',
        'This problem is often called hallucination.',
        'Цю проблему часто називають галюцинацією.',
      ),
      ReadLine(
        'r3_limits_6',
        'A model may also not know about events after its training date.',
        'Модель також може не знати про події після дати свого навчання.',
      ),
      ReadLine(
        'r3_limits_7',
        'For important decisions, always check the answer in a reliable source.',
        'Для важливих рішень завжди перевіряй відповідь у надійному джерелі.',
      ),
      ReadLine(
        'r3_limits_8',
        'Used carefully, AI can save you a lot of time.',
        'Якщо користуватися обережно, ШІ може заощадити багато часу.',
      ),
    ],
    quiz: [
      ReadQuiz('Як називають деталі, які модель вигадала?', [
        'Галюцинація',
        'Помилка мережі',
        'Підсумок',
      ], 0),
      ReadQuiz('Що робити для важливих рішень?', [
        'Повністю довіряти моделі',
        'Перевіряти в надійному джерелі',
        'Питати модель двічі',
      ], 1),
    ],
  ),

  // ---------------------------------------------------------------- B2
  ReadText(
    id: 'r4_ratelimit',
    level: 'B2',
    title: 'Rate limits',
    titleUk: 'Обмеження кількості запитів',
    kind: 'Довідник API',
    lines: [
      ReadLine(
        'r4_ratelimit_1',
        'To keep the service stable for everyone, the API limits how many requests you can send per minute.',
        'Щоб сервіс працював стабільно для всіх, API обмежує, скільки запитів можна надіслати за хвилину.',
      ),
      ReadLine(
        'r4_ratelimit_2',
        'Limits depend on your plan and are shown in the response headers.',
        'Ліміти залежать від твого тарифу й показані в заголовках відповіді.',
      ),
      ReadLine(
        'r4_ratelimit_3',
        'If you exceed the limit, the server returns an error and asks you to wait.',
        'Якщо перевищиш ліміт, сервер поверне помилку й попросить зачекати.',
      ),
      ReadLine(
        'r4_ratelimit_4',
        'Rather than retrying immediately, your code should wait a little longer after each failed attempt.',
        'Замість того щоб одразу повторювати, код має чекати трохи довше після кожної невдалої спроби.',
      ),
      ReadLine(
        'r4_ratelimit_5',
        'This approach, known as exponential backoff, prevents your application from overloading the server.',
        'Цей підхід, відомий як експоненційна затримка, не дає застосунку перевантажити сервер.',
      ),
      ReadLine(
        'r4_ratelimit_6',
        'Sending requests in batches can also reduce the total number of calls.',
        'Надсилання запитів пакетами також може зменшити загальну кількість звернень.',
      ),
      ReadLine(
        'r4_ratelimit_7',
        'If your project genuinely needs higher limits, you can request an increase in your account settings.',
        'Якщо проєкту справді потрібні вищі ліміти, можна попросити збільшення в налаштуваннях акаунта.',
      ),
      ReadLine(
        'r4_ratelimit_8',
        'Requests are usually reviewed within two working days.',
        'Такі запити зазвичай розглядають протягом двох робочих днів.',
      ),
    ],
    quiz: [
      ReadQuiz('Що робити після невдалої спроби?', [
        'Одразу повторити',
        'Чекати щоразу трохи довше',
        'Створити новий ключ',
      ], 1),
      ReadQuiz('Де видно ліміти?', [
        'У заголовках відповіді',
        'У README',
        'Ніде',
      ], 0),
    ],
  ),
  ReadText(
    id: 'r4_modelcard',
    level: 'B2',
    title: 'Model card: intended use',
    titleUk: 'Картка моделі: для чого вона',
    kind: 'Картка моделі ШІ',
    lines: [
      ReadLine(
        'r4_modelcard_1',
        'This model card describes what the model was designed for and where it should not be used.',
        'Ця картка моделі описує, для чого модель створена і де її не варто використовувати.',
      ),
      ReadLine(
        'r4_modelcard_2',
        'The model is intended for drafting text, answering questions and assisting with code.',
        'Модель призначена для чорнових текстів, відповідей на питання і допомоги з кодом.',
      ),
      ReadLine(
        'r4_modelcard_3',
        'It was evaluated on a wide range of benchmarks, although results in real use may differ.',
        'Її оцінили на широкому наборі тестів, хоча в реальному використанні результати можуть відрізнятися.',
      ),
      ReadLine(
        'r4_modelcard_4',
        'The training data may contain biases, which can be reflected in the output of the model.',
        'Навчальні дані можуть містити упередження, які можуть відбиватися у відповідях моделі.',
      ),
      ReadLine(
        'r4_modelcard_5',
        'The model should not be relied on for medical, legal or financial advice without expert review.',
        'На модель не можна покладатися в медичних, юридичних чи фінансових порадах без перевірки фахівцем.',
      ),
      ReadLine(
        'r4_modelcard_6',
        'Developers are responsible for adding safeguards suited to their own application.',
        'Розробники відповідають за запобіжники, які підходять їхньому застосунку.',
      ),
      ReadLine(
        'r4_modelcard_7',
        'We encourage users to report harmful or inaccurate outputs so that future versions can be improved.',
        'Ми заохочуємо користувачів повідомляти про шкідливі чи неточні відповіді, щоб покращити майбутні версії.',
      ),
      ReadLine(
        'r4_modelcard_8',
        'Known limitations are listed at the end of this document.',
        'Відомі обмеження перелічено в кінці цього документа.',
      ),
    ],
    quiz: [
      ReadQuiz('Для чого модель НЕ варто використовувати без фахівця?', [
        'Для чорнових текстів',
        'Для медичних і юридичних порад',
        'Для допомоги з кодом',
      ], 1),
      ReadQuiz('Хто відповідає за запобіжники в застосунку?', [
        'Користувачі',
        'Розробники застосунку',
        'Ніхто',
      ], 1),
    ],
  ),
  ReadText(
    id: 'r4_privacy',
    level: 'B2',
    title: 'Privacy policy: your data',
    titleUk: 'Політика конфіденційності: твої дані',
    kind: 'Політика конфіденційності',
    lines: [
      ReadLine(
        'r4_privacy_1',
        'This policy explains what personal data we collect and how we use it.',
        'Ця політика пояснює, які персональні дані ми збираємо і як їх використовуємо.',
      ),
      ReadLine(
        'r4_privacy_2',
        'We only collect the information that is necessary to provide the service.',
        'Ми збираємо лише ту інформацію, яка необхідна для надання сервісу.',
      ),
      ReadLine(
        'r4_privacy_3',
        'Voice recordings are processed on your device and are never sent to our servers.',
        'Голосові записи обробляються на твоєму пристрої і ніколи не надсилаються на наші сервери.',
      ),
      ReadLine(
        'r4_privacy_4',
        'We do not sell your data to third parties under any circumstances.',
        'Ми за жодних обставин не продаємо твої дані третім особам.',
      ),
      ReadLine(
        'r4_privacy_5',
        'You have the right to request a copy of your data or ask us to delete it.',
        'Ти маєш право попросити копію своїх даних або попросити нас їх видалити.',
      ),
      ReadLine(
        'r4_privacy_6',
        'Data is stored only for as long as it is needed and is then permanently erased.',
        'Дані зберігаються лише стільки, скільки потрібно, а потім остаточно стираються.',
      ),
      ReadLine(
        'r4_privacy_7',
        'If this policy changes, we will notify you in advance.',
        'Якщо ця політика зміниться, ми повідомимо тебе заздалегідь.',
      ),
      ReadLine(
        'r4_privacy_8',
        'By continuing to use the app, you agree to the updated terms.',
        'Продовжуючи користуватися застосунком, ти погоджуєшся з оновленими умовами.',
      ),
    ],
    quiz: [
      ReadQuiz('Де обробляються голосові записи?', [
        'На сервері компанії',
        'На твоєму пристрої',
        'У третіх осіб',
      ], 1),
      ReadQuiz('Що можна попросити щодо своїх даних?', [
        'Копію або видалення',
        'Гроші за дані',
        'Нічого',
      ], 0),
    ],
  ),
  ReadText(
    id: 'r4_review',
    level: 'B2',
    title: 'Code review guidelines',
    titleUk: 'Правила перевірки коду',
    kind: 'Правила команди',
    lines: [
      ReadLine(
        'r4_review_1',
        'Every change to the main branch must be reviewed by at least one other developer.',
        'Кожну зміну в головній гілці має переглянути щонайменше ще один розробник.',
      ),
      ReadLine(
        'r4_review_2',
        'Keep pull requests small, because large changes are harder to review thoroughly.',
        'Роби pull request невеликими, бо великі зміни важче ретельно переглянути.',
      ),
      ReadLine(
        'r4_review_3',
        'In the description, explain why the change is needed, not only what it does.',
        'В описі поясни, навіщо потрібна зміна, а не лише що вона робить.',
      ),
      ReadLine(
        'r4_review_4',
        'Reviewers should focus on correctness, readability and possible security issues.',
        'Рецензенти мають зосереджуватися на правильності, читабельності й можливих проблемах безпеки.',
      ),
      ReadLine(
        'r4_review_5',
        'Comments should be specific and respectful, and they should criticise the code, not the person.',
        'Коментарі мають бути конкретними й шанобливими та критикувати код, а не людину.',
      ),
      ReadLine(
        'r4_review_6',
        'If you disagree with a suggestion, explain your reasoning rather than ignoring it.',
        'Якщо не згоден із пропозицією, поясни свої міркування, а не ігноруй її.',
      ),
      ReadLine(
        'r4_review_7',
        'Automated tests must pass before a change can be merged.',
        'Автоматичні тести мають пройти, перш ніж зміну можна злити.',
      ),
      ReadLine(
        'r4_review_8',
        'Once approved, the author is responsible for merging and monitoring the release.',
        'Після схвалення автор відповідає за злиття і стеження за релізом.',
      ),
    ],
    quiz: [
      ReadQuiz('Чому pull request мають бути невеликими?', [
        'Так швидше писати код',
        'Великі зміни важче ретельно переглянути',
        'Так вимагає GitHub',
      ], 1),
      ReadQuiz('Що мають критикувати коментарі?', [
        'Людину',
        'Код',
        'Нічого',
      ], 1),
    ],
  ),
];
