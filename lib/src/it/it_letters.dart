// ЗГЕНЕРОВАНО tools/it/build_it.py з tools/it/content/letters.txt — не редагуй вручну.
// ignore_for_file: lines_longer_than_80_chars
import '../letters.dart';

const itLetters = <Letter>[
  Letter('A', '/a/', [
    LetterSound('/a/', 'Завжди чітке «а», навіть без наголосу.', [LetterWord('casa', '/ˈkaza/'), LetterWord('acqua', '/ˈakkwa/'), LetterWord('banana', '/baˈnana/')]),
  ]),
  Letter('B', '/bi/', [
    LetterSound('/b/', 'Як «б». Подвоєне bb вимовляй довше.', [LetterWord('bello', '/ˈbɛllo/'), LetterWord('bambino', '/bamˈbino/'), LetterWord('febbre', '/ˈfɛbbre/')]),
  ]),
  Letter('C', '/tʃi/', [
    LetterSound('/k/', 'Перед a, o, u і приголосними — «к».', [LetterWord('casa', '/ˈkaza/'), LetterWord('conto', '/ˈkonto/'), LetterWord('cuore', '/ˈkwɔre/')]),
    LetterSound('/tʃ/ ce, ci', 'Перед e та i — «ч».', [LetterWord('cena', '/ˈtʃena/'), LetterWord('cinque', '/ˈtʃiŋkwe/'), LetterWord('città', '/tʃitˈta/')]),
    LetterSound('/tʃ/ cia, cio, ciu', 'Тут i не читається, вона лише робить c звуком «ч»: ciao — «чао».', [LetterWord('ciao', '/ˈtʃao/'), LetterWord('cioccolato', '/tʃokkoˈlato/'), LetterWord('bacio', '/ˈbatʃo/')]),
    LetterSound('/k/ ch', 'ch — завжди «к»: h «захищає» звук.', [LetterWord('chi', '/ki/'), LetterWord('chiave', '/ˈkjave/'), LetterWord('perché', '/perˈke/')]),
  ]),
  Letter('D', '/di/', [
    LetterSound('/d/', 'Як «д», навіть у кінці слова дзвінко.', [LetterWord('dove', '/ˈdove/'), LetterWord('due', '/ˈdue/'), LetterWord('freddo', '/ˈfreddo/')]),
  ]),
  Letter('E', '/e/', [
    LetterSound('/e/, /ɛ/', '«Е», закрите або відкрите. Без наголосу не перетворюється на «и».', [LetterWord('sera', '/ˈsera/'), LetterWord('bello', '/ˈbɛllo/'), LetterWord('pane', '/ˈpane/')]),
    LetterSound('/ɛ/ è', 'Наголошене відкрите «е» в кінці слова.', [LetterWord('caffè', '/kafˈfɛ/'), LetterWord('bignè', '/biɲˈɲɛ/')]),
  ]),
  Letter('F', '/ˈɛffe/', [
    LetterSound('/f/', 'Як «ф».', [LetterWord('film', '/film/'), LetterWord('fame', '/ˈfame/'), LetterWord('caffè', '/kafˈfɛ/')]),
  ]),
  Letter('G', '/dʒi/', [
    LetterSound('/ɡ/', 'Перед a, o, u і приголосними — «ґ» (не «г»!).', [LetterWord('gatto', '/ˈɡatto/'), LetterWord('gola', '/ˈɡola/'), LetterWord('grande', '/ˈɡrande/')]),
    LetterSound('/dʒ/ ge, gi', 'Перед e та i — «дж» одним звуком.', [LetterWord('gelato', '/dʒeˈlato/'), LetterWord('giro', '/ˈdʒiro/'), LetterWord('oggi', '/ˈɔddʒi/')]),
    LetterSound('/dʒ/ gia, gio, giu', 'Тут i не читається: giorno — «джорно».', [LetterWord('giorno', '/ˈdʒorno/'), LetterWord('giallo', '/ˈdʒallo/'), LetterWord('giusto', '/ˈdʒusto/')]),
    LetterSound('/ɡ/ gh', 'gh — завжди «ґ».', [LetterWord('spaghetti', '/spaˈɡetti/'), LetterWord('funghi', '/ˈfuŋɡi/'), LetterWord('ghiaccio', '/ˈɡjattʃo/')]),
    LetterSound('/ʎ/ gli', 'gli читається як м\'яке довге «льї».', [LetterWord('famiglia', '/faˈmiʎʎa/'), LetterWord('figlio', '/ˈfiʎʎo/'), LetterWord('moglie', '/ˈmoʎʎe/')]),
    LetterSound('/ɲ/ gn', 'gn читається як «нь».', [LetterWord('bagno', '/ˈbaɲɲo/'), LetterWord('montagna', '/monˈtaɲɲa/'), LetterWord('gnocchi', '/ˈɲokki/')]),
  ]),
  Letter('H', '/ˈakka/', [
    LetterSound('мовчазна h', 'h ніколи не читається: ho — «о», hotel — «отель».', [LetterWord('ho', '/ɔ/'), LetterWord('hanno', '/ˈanno/'), LetterWord('hotel', '/oˈtɛl/')]),
  ]),
  Letter('I', '/i/', [
    LetterSound('/i/', 'Чітке «і».', [LetterWord('vino', '/ˈvino/'), LetterWord('libro', '/ˈlibro/'), LetterWord('primo', '/ˈprimo/')]),
    LetterSound('/j/', 'Перед іншою голосною — коротке «й».', [LetterWord('ieri', '/ˈjɛri/'), LetterWord('piede', '/ˈpjɛde/'), LetterWord('bianco', '/ˈbjaŋko/')]),
  ]),
  Letter('J', '/i ˈlunɡa/', [
    LetterSound('/dʒ/, /j/', 'Лише в чужих словах та іменах.', [LetterWord('jeans', '/dʒins/'), LetterWord('jazz', '/dʒɛts/')]),
  ]),
  Letter('K', '/ˈkappa/', [
    LetterSound('/k/', 'Лише в чужих словах.', [LetterWord('kiwi', '/ˈkiwi/'), LetterWord('koala', '/koˈala/')]),
  ]),
  Letter('L', '/ˈɛlle/', [
    LetterSound('/l/', 'Світле «л», ближче до «ль».', [LetterWord('latte', '/ˈlatte/'), LetterWord('luna', '/ˈluna/'), LetterWord('sole', '/ˈsole/')]),
  ]),
  Letter('M', '/ˈɛmme/', [
    LetterSound('/m/', 'Як «м».', [LetterWord('mare', '/ˈmare/'), LetterWord('mamma', '/ˈmamma/'), LetterWord('uomo', '/ˈwɔmo/')]),
  ]),
  Letter('N', '/ˈɛnne/', [
    LetterSound('/n/', 'Як «н». Подвоєне nn довше: nonno.', [LetterWord('naso', '/ˈnazo/'), LetterWord('nonno', '/ˈnɔnno/'), LetterWord('nove', '/ˈnɔve/')]),
  ]),
  Letter('O', '/ɔ/', [
    LetterSound('/o/, /ɔ/', '«О», закрите або відкрите. Без наголосу лишається «о».', [LetterWord('sole', '/ˈsole/'), LetterWord('notte', '/ˈnɔtte/'), LetterWord('uomo', '/ˈwɔmo/')]),
  ]),
  Letter('P', '/pi/', [
    LetterSound('/p/', 'Як «п», без видиху.', [LetterWord('pane', '/ˈpane/'), LetterWord('pizza', '/ˈpittsa/'), LetterWord('cappello', '/kapˈpɛllo/')]),
  ]),
  Letter('Q', '/ku/', [
    LetterSound('/kw/ qu', 'qu читається як «ку» перед голосною, швидко й разом.', [LetterWord('quando', '/ˈkwando/'), LetterWord('quattro', '/ˈkwattro/'), LetterWord('acqua', '/ˈakkwa/')]),
  ]),
  Letter('R', '/ˈɛrre/', [
    LetterSound('/r/', 'Дзвінке «р» кінчиком язика, як в українській. Подвоєне rr — довге.', [LetterWord('Roma', '/ˈroma/'), LetterWord('birra', '/ˈbirra/'), LetterWord('treno', '/ˈtrɛno/')]),
  ]),
  Letter('S', '/ˈɛsse/', [
    LetterSound('/s/', 'На початку слова перед голосною та подвоєне ss — «с».', [LetterWord('sale', '/ˈsale/'), LetterWord('rosso', '/ˈrosso/'), LetterWord('scuola', '/ˈskwɔla/')]),
    LetterSound('/z/', 'Між голосними та перед дзвінкими — зазвичай «з».', [LetterWord('rosa', '/ˈrɔza/'), LetterWord('musica', '/ˈmuzika/'), LetterWord('sveglia', '/ˈzveʎʎa/')]),
    LetterSound('/ʃ/ sce, sci', 'Перед e та i sc читається як «ш».', [LetterWord('pesce', '/ˈpeʃʃe/'), LetterWord('piscina', '/piʃˈʃina/'), LetterWord('sciarpa', '/ˈʃarpa/')]),
  ]),
  Letter('T', '/ti/', [
    LetterSound('/t/', 'Як «т», без видиху.', [LetterWord('tavolo', '/ˈtavolo/'), LetterWord('tutto', '/ˈtutto/'), LetterWord('tempo', '/ˈtɛmpo/')]),
  ]),
  Letter('U', '/u/', [
    LetterSound('/u/', 'Чітке «у».', [LetterWord('uva', '/ˈuva/'), LetterWord('luna', '/ˈluna/'), LetterWord('uno', '/ˈuno/')]),
    LetterSound('/w/', 'Перед іншою голосною — коротке «ў», як в англійському w.', [LetterWord('uovo', '/ˈwɔvo/'), LetterWord('buono', '/ˈbwɔno/'), LetterWord('scuola', '/ˈskwɔla/')]),
  ]),
  Letter('V', '/vu/', [
    LetterSound('/v/', 'Як «в», але завжди чітке, не «у».', [LetterWord('vino', '/ˈvino/'), LetterWord('vento', '/ˈvɛnto/'), LetterWord('neve', '/ˈneve/')]),
  ]),
  Letter('W', '/ˌdoppja ˈvu/', [
    LetterSound('/w/, /v/', 'Лише в чужих словах.', [LetterWord('web', '/wɛb/'), LetterWord('weekend', '/wiˈkɛnd/')]),
  ]),
  Letter('X', '/iks/', [
    LetterSound('/ks/', 'Лише в чужих словах.', [LetterWord('taxi', '/ˈtaksi/'), LetterWord('extra', '/ˈɛkstra/')]),
  ]),
  Letter('Y', '/ˈipsilon/', [
    LetterSound('/i/, /j/', 'Лише в чужих словах.', [LetterWord('hobby', '/ˈɔbbi/'), LetterWord('yogurt', '/ˈjɔɡurt/')]),
  ]),
  Letter('Z', '/ˈdzɛta/', [
    LetterSound('/ts/', 'Часто «ц»: grazie — «ґраціє».', [LetterWord('grazie', '/ˈɡrattsje/'), LetterWord('pizza', '/ˈpittsa/'), LetterWord('piazza', '/ˈpjattsa/')]),
    LetterSound('/dz/', 'Часом «дз», зазвичай на початку слова.', [LetterWord('zero', '/ˈdzɛro/'), LetterWord('zaino', '/ˈdzaino/'), LetterWord('mezzo', '/ˈmɛddzo/')]),
  ]),
];
