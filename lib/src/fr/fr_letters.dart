// ЗГЕНЕРОВАНО tools/fr/build_fr.py з tools/fr/content/letters.txt — не редагуй вручну.
// ignore_for_file: lines_longer_than_80_chars
import '../letters.dart';

const frLetters = <Letter>[
  Letter('A', '/a/', [
    LetterSound('/a/', 'Як українське «а».', [LetterWord('chat', '/ʃa/'), LetterWord('papa', '/papa/'), LetterWord('table', '/tabl/')]),
    LetterSound('/ɛ/ ai', 'ai читається як відкрите «е».', [LetterWord('lait', '/lɛ/'), LetterWord('maison', '/mɛzɔ̃/'), LetterWord('semaine', '/səmɛn/')]),
    LetterSound('/o/ au, eau', 'au та eau читаються як «о».', [LetterWord('eau', '/o/'), LetterWord('beau', '/bo/'), LetterWord('chaud', '/ʃo/')]),
    LetterSound('/ɑ̃/ an, am', 'Носовий звук: кажи «а» і випускай повітря через ніс. «н» у кінці не вимовляй.', [LetterWord('grand', '/ɡʁɑ̃/'), LetterWord('blanc', '/blɑ̃/'), LetterWord('jambe', '/ʒɑ̃b/')]),
  ]),
  Letter('B', '/be/', [
    LetterSound('/b/', 'Як «б».', [LetterWord('bus', '/bys/'), LetterWord('beau', '/bo/'), LetterWord('bébé', '/bebe/')]),
  ]),
  Letter('C', '/se/', [
    LetterSound('/k/', 'Перед a, o, u і приголосними — «к».', [LetterWord('café', '/kafe/'), LetterWord('école', '/ekɔl/'), LetterWord('clé', '/kle/')]),
    LetterSound('/s/', 'Перед e, i, y — «с».', [LetterWord('merci', '/mɛʁsi/'), LetterWord('cinq', '/sɛ̃k/'), LetterWord('place', '/plas/')]),
    LetterSound('/ʃ/ ch', 'ch читається як «ш».', [LetterWord('chat', '/ʃa/'), LetterWord('chien', '/ʃjɛ̃/'), LetterWord('poche', '/pɔʃ/')]),
  ]),
  Letter('Ç', '/se sedij/', [
    LetterSound('/s/', 'Ç завжди читається «с», навіть перед a, o, u.', [LetterWord('garçon', '/ɡaʁsɔ̃/'), LetterWord('français', '/fʁɑ̃sɛ/'), LetterWord('ça', '/sa/')]),
  ]),
  Letter('D', '/de/', [
    LetterSound('/d/', 'Як «д». У кінці слова мовчить: grand — «ґран» з носовим «а».', [LetterWord('deux', '/dø/'), LetterWord('dormir', '/dɔʁmiʁ/'), LetterWord('froid', '/fʁwa/')]),
  ]),
  Letter('E', '/ə/', [
    LetterSound('/ə/', 'У коротких словах і складах e — короткий нечіткий звук із заокругленими губами.', [LetterWord('le', '/lə/'), LetterWord('petit', '/pəti/'), LetterWord('cheval', '/ʃəval/')]),
    LetterSound('мовчазне e', 'e в кінці слова не читається, зате приголосна перед ним звучить.', [LetterWord('table', '/tabl/'), LetterWord('rouge', '/ʁuʒ/'), LetterWord('porte', '/pɔʁt/')]),
    LetterSound('/e/ er, ez', 'er у кінці дієслів і ez читаються як закрите «е».', [LetterWord('parler', '/paʁle/'), LetterWord('manger', '/mɑ̃ʒe/'), LetterWord('nez', '/ne/')]),
    LetterSound('/ɑ̃/ en, em', 'en та em — той самий носовий звук, що й an.', [LetterWord('dent', '/dɑ̃/'), LetterWord('enfant', '/ɑ̃fɑ̃/'), LetterWord('temps', '/tɑ̃/')]),
    LetterSound('/ø/ eu', 'eu — губи трубочкою, як для «о», а кажи «е».', [LetterWord('deux', '/dø/'), LetterWord('bleu', '/blø/'), LetterWord('feu', '/fø/')]),
    LetterSound('/œ/ eu, œu', 'Перед приголосною, яку вимовляємо, eu та œu відкритіші, ближче до «ьо» в «сьогодні».', [LetterWord('sœur', '/sœʁ/'), LetterWord('neuf', '/nœf/'), LetterWord('heure', '/œʁ/')]),
  ]),
  Letter('É', '/e aksɑ̃t‿eɡy/', [
    LetterSound('/e/', 'É — закрите «е», губи розтягнуті, ніби всміхаєшся.', [LetterWord('café', '/kafe/'), LetterWord('école', '/ekɔl/'), LetterWord('clé', '/kle/')]),
  ]),
  Letter('È', '/ɛ aksɑ̃ ɡʁav/', [
    LetterSound('/ɛ/', 'È та Ê — відкрите «е», рот ширше.', [LetterWord('mère', '/mɛʁ/'), LetterWord('frère', '/fʁɛʁ/'), LetterWord('fenêtre', '/fənɛtʁ/')]),
  ]),
  Letter('F', '/ɛf/', [
    LetterSound('/f/', 'Як «ф».', [LetterWord('frère', '/fʁɛʁ/'), LetterWord('neuf', '/nœf/'), LetterWord('café', '/kafe/')]),
  ]),
  Letter('G', '/ʒe/', [
    LetterSound('/ɡ/', 'Перед a, o, u і приголосними — «ґ» (не «г»!).', [LetterWord('gare', '/ɡaʁ/'), LetterWord('grand', '/ɡʁɑ̃/'), LetterWord('gâteau', '/ɡato/')]),
    LetterSound('/ʒ/', 'Перед e, i, y — «ж».', [LetterWord('rouge', '/ʁuʒ/'), LetterWord('manger', '/mɑ̃ʒe/'), LetterWord('page', '/paʒ/')]),
    LetterSound('/ɲ/ gn', 'gn читається як м\'яке «нь».', [LetterWord('montagne', '/mɔ̃taɲ/'), LetterWord('champignon', '/ʃɑ̃piɲɔ̃/'), LetterWord('gagner', '/ɡaɲe/')]),
  ]),
  Letter('H', '/aʃ/', [
    LetterSound('мовчазне h', 'H ніколи не читається: homme — «ом», huit — «юїт».', [LetterWord('homme', '/ɔm/'), LetterWord('heure', '/œʁ/'), LetterWord('hôtel', '/otɛl/')]),
  ]),
  Letter('I', '/i/', [
    LetterSound('/i/', 'Як «і».', [LetterWord('lit', '/li/'), LetterWord('midi', '/midi/'), LetterWord('livre', '/livʁ/')]),
    LetterSound('/ɛ̃/ in, ain', 'in, ain, ein, un — носове «е»: кажи «е» і випускай повітря через ніс.', [LetterWord('vin', '/vɛ̃/'), LetterWord('pain', '/pɛ̃/'), LetterWord('cinq', '/sɛ̃k/')]),
    LetterSound('/j/ ill', 'ill після голосної і в -ille читається як «й».', [LetterWord('fille', '/fij/'), LetterWord('famille', '/famij/'), LetterWord('bouteille', '/butɛj/')]),
  ]),
  Letter('J', '/ʒi/', [
    LetterSound('/ʒ/', 'J читається як «ж».', [LetterWord('jour', '/ʒuʁ/'), LetterWord('jaune', '/ʒon/'), LetterWord('jupe', '/ʒyp/')]),
  ]),
  Letter('K', '/ka/', [
    LetterSound('/k/', 'Як «к». Трапляється рідко, у запозиченнях.', [LetterWord('kilo', '/kilo/'), LetterWord('ski', '/ski/'), LetterWord('kiwi', '/kiwi/')]),
  ]),
  Letter('L', '/ɛl/', [
    LetterSound('/l/', 'Світле «л», ближче до «ль».', [LetterWord('lune', '/lyn/'), LetterWord('livre', '/livʁ/'), LetterWord('école', '/ekɔl/')]),
  ]),
  Letter('M', '/ɛm/', [
    LetterSound('/m/', 'Як «м».', [LetterWord('mère', '/mɛʁ/'), LetterWord('moto', '/moto/'), LetterWord('pomme', '/pɔm/')]),
  ]),
  Letter('N', '/ɛn/', [
    LetterSound('/n/', 'Як «н». Після голосної в кінці складу не читається, а робить голосну носовою.', [LetterWord('nez', '/ne/'), LetterWord('neige', '/nɛʒ/'), LetterWord('lune', '/lyn/')]),
  ]),
  Letter('O', '/o/', [
    LetterSound('/o/', 'Закрите «о»: у кінці слова, перед звуком «з» і в ô.', [LetterWord('moto', '/moto/'), LetterWord('rose', '/ʁoz/'), LetterWord('hôtel', '/otɛl/')]),
    LetterSound('/ɔ/', 'Відкрите «о» перед іншими приголосними.', [LetterWord('porte', '/pɔʁt/'), LetterWord('pomme', '/pɔm/'), LetterWord('robe', '/ʁɔb/')]),
    LetterSound('/ɔ̃/ on, om', 'Носове «о»: губи округлені, «н» не вимовляй.', [LetterWord('bon', '/bɔ̃/'), LetterWord('maison', '/mɛzɔ̃/'), LetterWord('pont', '/pɔ̃/')]),
    LetterSound('/wa/ oi', 'oi читається як «уа».', [LetterWord('trois', '/tʁwa/'), LetterWord('noir', '/nwaʁ/'), LetterWord('boire', '/bwaʁ/')]),
    LetterSound('/u/ ou', 'ou читається як українське «у».', [LetterWord('rouge', '/ʁuʒ/'), LetterWord('jour', '/ʒuʁ/'), LetterWord('soupe', '/sup/')]),
  ]),
  Letter('Œ', '/ə dɑ̃ lo/', [
    LetterSound('/œ/ œu', 'œu зазвичай читається як відкрите eu.', [LetterWord('sœur', '/sœʁ/'), LetterWord('cœur', '/kœʁ/'), LetterWord('œuf', '/œf/')]),
  ]),
  Letter('P', '/pe/', [
    LetterSound('/p/', 'Як «п», без придиху.', [LetterWord('pain', '/pɛ̃/'), LetterWord('porte', '/pɔʁt/'), LetterWord('soupe', '/sup/')]),
    LetterSound('/f/ ph', 'ph читається як «ф».', [LetterWord('photo', '/fɔto/'), LetterWord('pharmacie', '/faʁmasi/'), LetterWord('éléphant', '/elefɑ̃/')]),
  ]),
  Letter('Q', '/ky/', [
    LetterSound('/k/ qu', 'qu читається просто «к», u не звучить.', [LetterWord('quatre', '/katʁ/'), LetterWord('quand', '/kɑ̃/'), LetterWord('musique', '/myzik/')]),
  ]),
  Letter('R', '/ɛʁ/', [
    LetterSound('/ʁ/', 'Гаркаве r у горлі, ніби легко полощеш горло. Не «р» кінчиком язика.', [LetterWord('rue', '/ʁy/'), LetterWord('rouge', '/ʁuʒ/'), LetterWord('frère', '/fʁɛʁ/')]),
  ]),
  Letter('S', '/ɛs/', [
    LetterSound('/s/', 'На початку слова і в ss — «с».', [LetterWord('soleil', '/sɔlɛj/'), LetterWord('sac', '/sak/'), LetterWord('tasse', '/tas/')]),
    LetterSound('/z/', 'Одне s між голосними — «з».', [LetterWord('maison', '/mɛzɔ̃/'), LetterWord('cuisine', '/kɥizin/'), LetterWord('rose', '/ʁoz/')]),
    LetterSound('мовчазне s', 'У кінці слова s зазвичай мовчить, навіть у множині.', [LetterWord('trois', '/tʁwa/'), LetterWord('gris', '/ɡʁi/'), LetterWord('temps', '/tɑ̃/')]),
  ]),
  Letter('T', '/te/', [
    LetterSound('/t/', 'Як «т», без придиху.', [LetterWord('table', '/tabl/'), LetterWord('tête', '/tɛt/'), LetterWord('carte', '/kaʁt/')]),
    LetterSound('мовчазне t', 'У кінці слова t зазвичай мовчить.', [LetterWord('chat', '/ʃa/'), LetterWord('petit', '/pəti/'), LetterWord('nuit', '/nɥi/')]),
  ]),
  Letter('U', '/y/', [
    LetterSound('/y/', 'Губи трубочкою, як для «у», а кажи «і». Це не «у»!', [LetterWord('rue', '/ʁy/'), LetterWord('lune', '/lyn/'), LetterWord('jupe', '/ʒyp/')]),
    LetterSound('/ɥi/ ui', 'ui — дуже коротке «ü» і одразу «і».', [LetterWord('nuit', '/nɥi/'), LetterWord('huit', '/ɥit/'), LetterWord('cuisine', '/kɥizin/')]),
  ]),
  Letter('V', '/ve/', [
    LetterSound('/v/', 'Як «в» перед голосною: губа торкається зубів.', [LetterWord('vert', '/vɛʁ/'), LetterWord('vin', '/vɛ̃/'), LetterWord('livre', '/livʁ/')]),
  ]),
  Letter('W', '/dubləve/', [
    LetterSound('/w/', 'Лише в запозиченнях, як коротке «у».', [LetterWord('week-end', '/wikɛnd/'), LetterWord('kiwi', '/kiwi/'), LetterWord('sandwich', '/sɑ̃dwitʃ/')]),
  ]),
  Letter('X', '/iks/', [
    LetterSound('/ks/', 'Зазвичай «кс».', [LetterWord('taxi', '/taksi/'), LetterWord('texte', '/tɛkst/'), LetterWord('expliquer', '/ɛksplike/')]),
    LetterSound('мовчазне x', 'У кінці слова x мовчить.', [LetterWord('deux', '/dø/'), LetterWord('chevaux', '/ʃəvo/'), LetterWord('heureux', '/øʁø/')]),
  ]),
  Letter('Y', '/iɡʁɛk/', [
    LetterSound('/i/', 'Між приголосними — як «і».', [LetterWord('stylo', '/stilo/'), LetterWord('système', '/sistɛm/'), LetterWord('bicyclette', '/bisiklɛt/')]),
    LetterSound('/j/', 'Перед голосною — як «й».', [LetterWord('voyage', '/vwajaʒ/'), LetterWord('payer', '/pɛje/'), LetterWord('crayon', '/kʁɛjɔ̃/')]),
  ]),
  Letter('Z', '/zɛd/', [
    LetterSound('/z/', 'Як «з».', [LetterWord('zéro', '/zeʁo/'), LetterWord('onze', '/ɔ̃z/'), LetterWord('zoo', '/zo/')]),
  ]),
];
