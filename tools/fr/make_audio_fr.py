"""Озвучка Vymova FR (офлайн, у хмарі або на ПК; GPU не потрібен).

Голоси (вибір Ігоря 23.12.2026), обидва Supertonic 3 (OpenRAIL):
  слова, букви, речення і твої репліки — жіночий голос 0;
  співрозмовник у діалогах — чоловічий голос 8.

Читає lib/src/fr/*.dart і пише assets/audio_fr/*.ogg. Наявні файли
пропускає, тож після нових слів досить запустити ще раз.

  pip install sherpa-onnx soundfile
  python3 tools/fr/make_audio_fr.py                -> озвучити все нове
  python3 tools/fr/make_audio_fr.py --redo ids.txt -> ще один дубль файлів зі списку
Моделі (сторінка k2-fsa/sherpa-onnx, випуск tts-models) завантажуються самі.
"""
from __future__ import annotations

import argparse
import re
import subprocess
import unicodedata
from pathlib import Path

import numpy as np
import soundfile as sf

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'lib' / 'src' / 'fr'
BASE = 'https://github.com/k2-fsa/sherpa-onnx/releases/download/tts-models/'
SUPER = 'sherpa-onnx-supertonic-3-tts-int8-2026-05-11'
MAIN_SID, PARTNER_SID = 0, 8

# Слова, які синтезатор читає по-англійськи або неточно: як їх записати
# французькими буквами. На екрані лишається звичайне написання.
SAY_AS = {
    'hamster': 'hamstère', 'jus': 'ju', 'fille': 'fiye', 'fils': 'fisse', 'faim': 'fin', 'huit': 'huitte',
    'papi': 'papy', 'Olena': 'Oléna', 'Kovalenko': 'Kovalènko', 'singe': 'sainge', "à l'heure": 'à leure',
    'cloud': 'claoude', 'newsletter': 'niouzelèteur', 'jean': 'djine', 'cerf': 'sèr', 'hot-dog': 'hotte dogue',
    'kebab': 'kébabe', 'webcam': 'ouèbcame', 'hamburger': 'hambourgueur', 'pop-corn': 'poppe corne',
    'post-it': 'postite', 'serpillière': 'serpiyère', 'yaourt': 'yaourte', 'yaourts': 'yaourtes',
    'chatbot': 'tchatbotte', 'klaxon': 'claxonne', 'rasoir': 'razoir', 'sirop': 'siro', 'balai': 'balè',
    'but': 'butte', 'quiz': 'couize', 'hublot': 'ublo', 'vis': 'visse', 'toux': 'tou', "l'est": "l'este",
    'grille': 'griye', 'gril': 'grille', 'écho': 'éco', "l'aiguille": "l'éguiye", 'rez-de-chaussée': 'ré de chaussée',
    'sandwich': 'sandouitche', "d'essayage": "d'esséyage", 'prudemment': 'prudaman', 'cygne': 'signe',
    'vers': 'vère', 'hocher': 'ocher', 'dos': 'do',
    'estimer': 'estimé', 'couper': 'coupé', 'essayer': 'esséyé', 'restaurer': 'restoré', 'arrêter': 'arrêté',
    'fêter': 'fêté', 'prêter': 'prêté', 'flou': 'floue', "l'île": "l'ile",
    'content': 'contant', "l'aile": "l'èle",
    'cookie': 'couqui', 'cookies': 'couquis', 'wifi': 'ouifi', 'widget': 'ouidjette', 'playlist': 'pléliste',
    'burn-out': 'beurne aoute', 'toner': 'tonère', 'surbooké': 'sur bouké', 'snowboard': 'snobord',
    'jogging': 'djoguingue', 'planning': 'planingue', 'commit': 'comite', 'bug': 'beugue', 'stress': 'stresse',
    'cocktail': 'coctèle', 'set': 'sète', 'supporter': 'supportère', 'supporters': 'supportères', 'SIM': 'sime',
    'README': 'ridmi', 'clown': 'cloune', 'diesel': 'diézel', 'gluten': 'glutène', 'pickpocket': 'pique poquette',
    'pickpockets': 'pique poquettes', 'interview': 'interviou', 'œufs': 'eux', 'sourcils': 'soursi',
    'chœur': 'queur', 'appât': 'apa', "l'appât": "l'apa", 'tennis': 'tenisse', 'banc': 'ban', 'pollen': 'polène',
    'gigaoctet': 'giga octet', 'gigaoctets': 'giga octets', 'superstitieux': 'superstissieux', 'raide': 'rède',
    "l'étang": "l'étan", 'slip': 'slipe', 'suspect': 'suspè', 'gras': 'gra', 'dû': 'dut', 'vélo': 'vélau',
    'participer': 'participé', 'déclarer': 'déclaré', 'mentionner': 'mentionné', 'nier': 'nié', 'trier': 'trié',
    'cloner': 'cloné', 'chuchoter': 'chuchoté', 'noter': 'noté', 'vexer': 'vexé', 'expédier': 'expédié',
    'tricher': 'triché', 'taper': 'tapé', 'grimper': 'grimpé', 'activer': 'activé', 'tester': 'testé',
    'créer': 'créé', 'enlever': 'enlevé', 'citer': 'cité', 'hurler': 'hurlé', 'surchauffer': 'surchauffé',
    'refermer': 'refermé', 'percer': 'percé', 'maîtriser': 'maîtrisé', 'signaler': 'signalé',
    'raccommoder': 'raccommodé', 'automatiser': 'automatisé', 'vacciner': 'vacciné', 'goûter': 'goûté',
    'vingt heures': 'vin teures', 'dix-huit heures': 'dizuiteures', 'vol à main': 'vol a main', 'balayer': 'baléyé',
    'décevoir': 'dessevoir', 'août': 'oute', 'jouent': 'joue', 'toboggan': 'tobogan', 'saigner': 'ségné',
    'saluer': 'salué', 'caissette': 'quessète',
    'marient': 'marie', 'match hier': 'matche ière', 'couper-coller': 'coupé collé',
    'envisager': 'envisagé', 'puces': 'pusses',
    'thé': 'té', 'froid': 'froi', 'pieds': 'piés', 'quai': 'quet', 'bus': 'busse',
    'start-up': 'starteupe', 'smartphone': 'smartfone', 'coach': 'cotche', 'shopping': 'chopingue',
    'cluster': 'clusteur', 'prompt': 'prompte', 'VPN': 'vé pé enne', 'API': 'a pé i', 'DNS': 'dé enne esse',
    'SQL': 'esse cu elle', 'CDI': 'cé dé i', 'CDD': 'cé dé dé', "l'IRM": "l'i erre emme", 'VR': 'vé erre',
    "l'ADN": "l'a dé enne", 'bitcoin': 'bitcoïne', 'rafting': 'raftingue', 'push': 'pouche', 'casher': 'cachère',
    'sprint': 'sprinte', 'job': 'djobe', 'stand': 'stande', 'express': 'expresse', 'flash': 'flache',
    'mail': 'mèl', 'jeun': 'jin', "l'abus": "l'abu", 'désherber': 'dézèrbé', 'veto': 'véto', "l'hameçonnage": "l'amsonnage",
    'coûter': 'couté', 'plein aux as': 'plein ozasse', 'intérim': 'intérime', 'pourparlers': 'pourparlé',
    'horodatage': 'orodatage', "l'horodatage": "l'orodatage", 'ramasse-miettes': 'ramasse miettes',
    'lèche-bottes': 'lèche bottes', "l'immigration": "l'imigration", 'intermittent': 'intermitant', 'céder': 'cédé', 'vice': 'visse', 'aiguille': 'éguiye',
    'krach': 'craque', 'jacuzzi': 'jacouzi',
    'insister': 'insisté', 'mariner': 'mariné', 'semer': 'semé', 'œillères': 'euillères', 'fouilles': 'fouille',
    'flemmard': 'flèmare', 'inhalateur': 'inalateur', "l'inhalateur": "l'inalateur", 'cyberattaque': 'cibère attaque',
}

_STR = r"'((?:[^'\\]|\\.)*)'"
_WORD = re.compile(r"Word\(" + r",\s*".join([_STR] * 5))
_SAY = re.compile(r"Say\(" + r",\s*".join([_STR] * 3) + r"(, partner: true)?")
_LETTER_WORD = re.compile(r"LetterWord\(" + _STR)


def unescape(s: str) -> str:
    return s.replace("\\'", "'")


def file_key(word: str) -> str:
    """Як fileKey у lib/src/edition.dart."""
    w = word.lower().replace('œ', 'oe')
    w = ''.join(c for c in unicodedata.normalize('NFD', w) if not unicodedata.combining(c))
    return re.sub('[^a-z0-9]', '_', w)


def jobs() -> list[tuple[str, str, bool]]:
    """(файл, текст, чи це співрозмовник)."""
    out = {}
    for m in _WORD.finditer((SRC / 'fr_words.dart').read_text(encoding='utf-8')):
        out[f'w_{m[1]}.ogg'] = (unescape(m[2]) + '.', False)
        out[f's_{m[1]}.ogg'] = (unescape(m[5]), False)
    for m in _SAY.finditer((SRC / 'fr_phrases.dart').read_text(encoding='utf-8')):
        out[f'p_{m[1]}.ogg'] = (unescape(m[2]), bool(m[4]))
    for m in _LETTER_WORD.finditer((SRC / 'fr_letters.dart').read_text(encoding='utf-8')):
        out[f'x_{file_key(unescape(m[1]))}.ogg'] = (unescape(m[1]) + '.', False)
    return [(k, *v) for k, v in out.items()]


def model(name: str, folder: Path) -> Path:
    if not (folder / name).exists():
        folder.mkdir(parents=True, exist_ok=True)
        print(f'Завантажую {name}...')
        curl = subprocess.Popen(['curl', '-fsSL', f'{BASE}{name}.tar.bz2'], stdout=subprocess.PIPE)
        subprocess.run(['tar', 'xj', '-C', str(folder)], stdin=curl.stdout, check=True)
    return folder / name


class Supertonic:
    def __init__(self, folder: Path, sid: int, threads: int = 1):
        import sherpa_onnx as so
        d = model(SUPER, folder)
        f = {k: str(d / f'{k}.int8.onnx')
             for k in ('duration_predictor', 'text_encoder', 'vector_estimator', 'vocoder')}
        cfg = so.OfflineTtsSupertonicModelConfig(tts_json=str(d / 'tts.json'),
                                                 unicode_indexer=str(d / 'unicode_indexer.bin'),
                                                 voice_style=str(d / 'voice.bin'), **f)
        self.tts = so.OfflineTts(so.OfflineTtsConfig(model=so.OfflineTtsModelConfig(supertonic=cfg, num_threads=threads)))
        self.gen = so.GenerationConfig()
        self.gen.sid, self.gen.num_steps, self.gen.extra = sid, 8, {'lang': 'fr'}
        self.rate = self.tts.sample_rate

    def say(self, text: str, word: bool) -> np.ndarray:
        for w, spelled in SAY_AS.items():
            text = re.sub(rf'(?i)(?<![\w-]){w}(?![\w-])', spelled, text)
        # Окремі слова трохи повільніше: так чіткіше чути кожен звук.
        self.gen.speed = 0.88 if word else 0.95
        return np.array(self.tts.generate(text, self.gen).samples, dtype=np.float32)


def finish(audio: np.ndarray, rate: int) -> np.ndarray:
    """Обрізає тишу з запасом і вирівнює гучність двох голосів."""
    a = audio.astype(np.float32)
    loud = np.nonzero(np.abs(a) > 0.004)[0]
    if len(loud):
        a = a[max(loud[0] - int(0.05 * rate), 0):loud[-1] + int(0.15 * rate)]
    peak = float(np.abs(a).max()) or 1.0
    pad = np.zeros(int(0.05 * rate), np.float32)
    return np.concatenate([pad, a * (0.85 / peak), pad])


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', type=Path, default=ROOT / 'assets' / 'audio_fr')
    ap.add_argument('--voices', type=Path, default=ROOT / 'build' / 'voices')
    ap.add_argument('--redo', type=Path, help='список імен (w_chat.ogg…), які переписати')
    ap.add_argument('--part', default='0/1', help='частина роботи, напр. 1/4 (для паралельного запуску)')
    args = ap.parse_args()
    redo = set(args.redo.read_text(encoding='utf-8').split()) if args.redo else set()
    k, n = map(int, args.part.split('/'))
    args.out.mkdir(parents=True, exist_ok=True)
    todo = [j for j in jobs() if (j[0] in redo if redo else not (args.out / j[0]).exists())][k::n]
    print(f'Файлів: {len(todo)}')
    voices = {}
    for name, text, partner in todo:
        if partner not in voices:
            voices[partner] = Supertonic(args.voices, PARTNER_SID if partner else MAIN_SID)
        v = voices[partner]
        audio = finish(v.say(text, name[0] in 'wx'), v.rate)
        sf.write(args.out / name, audio, v.rate, format='OGG', subtype='VORBIS')


if __name__ == '__main__':
    main()
