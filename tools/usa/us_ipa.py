"""Американська транскрипція (IPA) зі словника CMU (cmudict).

Стиль як у Cambridge Dictionary (US): /ˈwɑːtɚ/, /kɑːr/, /hoʊm/.
Якщо слова немає у словнику, пробуємо розбити його на два відомі
(chatbot = chat + bot), а якщо й так ні, переробляємо британську IPA
простими правилами (ɒ → ɑː, əʊ → oʊ, r після голосних).
"""
import re

import cmudict

_D = cmudict.dict()

VOWELS = {
    'AA': 'ɑː', 'AE': 'æ', 'AH': 'ʌ', 'AO': 'ɔː', 'AW': 'aʊ', 'AY': 'aɪ',
    'EH': 'e', 'ER': 'ɝː', 'EY': 'eɪ', 'IH': 'ɪ', 'IY': 'iː', 'OW': 'oʊ',
    'OY': 'ɔɪ', 'UH': 'ʊ', 'UW': 'uː',
}
CONS = {
    'B': 'b', 'CH': 'tʃ', 'D': 'd', 'DH': 'ð', 'F': 'f', 'G': 'ɡ', 'HH': 'h',
    'JH': 'dʒ', 'K': 'k', 'L': 'l', 'M': 'm', 'N': 'n', 'NG': 'ŋ', 'P': 'p',
    'R': 'r', 'S': 's', 'SH': 'ʃ', 'T': 't', 'TH': 'θ', 'V': 'v', 'W': 'w',
    'Y': 'j', 'Z': 'z', 'ZH': 'ʒ',
}
# Приголосні, з яких може починатися склад (для місця наголосу).
ONSETS = {
    ('P', 'R'), ('T', 'R'), ('K', 'R'), ('B', 'R'), ('D', 'R'), ('G', 'R'),
    ('F', 'R'), ('TH', 'R'), ('SH', 'R'), ('P', 'L'), ('K', 'L'), ('B', 'L'),
    ('G', 'L'), ('F', 'L'), ('S', 'L'), ('S', 'T'), ('S', 'P'), ('S', 'K'),
    ('S', 'M'), ('S', 'N'), ('S', 'W'), ('K', 'W'), ('T', 'W'), ('D', 'W'),
    ('S', 'T', 'R'), ('S', 'K', 'W'), ('S', 'P', 'R'), ('S', 'K', 'R'), ('S', 'P', 'L'),
    ('K', 'Y'), ('P', 'Y'), ('B', 'Y'), ('F', 'Y'), ('M', 'Y'), ('HH', 'Y'),
    ('V', 'Y'),
}
LETTERS = {
    'a': 'eɪ', 'b': 'biː', 'c': 'siː', 'd': 'diː', 'e': 'iː', 'f': 'ef',
    'g': 'dʒiː', 'h': 'eɪtʃ', 'i': 'aɪ', 'j': 'dʒeɪ', 'k': 'keɪ', 'l': 'el',
    'm': 'em', 'n': 'en', 'o': 'oʊ', 'p': 'piː', 'q': 'kjuː', 'r': 'ɑːr',
    's': 'es', 't': 'tiː', 'u': 'juː', 'v': 'viː', 'w': 'ˈdʌbəljuː',
    'x': 'eks', 'y': 'waɪ', 'z': 'ziː',
}


def _arpa_to_ipa(phones, stressed=True):
    out = []
    i = 0
    # спершу знаходимо, перед якими приголосними ставити наголос
    marks = {}
    for idx, p in enumerate(phones):
        base, st = p.rstrip('012'), p[-1]
        if base in VOWELS and st in '12' and stressed:
            j = idx
            while j > 0 and phones[j - 1].rstrip('012') in CONS:
                j -= 1
            cl = tuple(x.rstrip('012') for x in phones[j:idx])
            while len(cl) > 1 and cl not in ONSETS:
                j += 1
                cl = cl[1:]
            marks[j] = 'ˈ' if st == '1' else 'ˌ'
    multi = sum(1 for p in phones if p[-1] in '012') > 1
    for idx, p in enumerate(phones):
        if idx in marks and multi:
            out.append(marks[idx])
        base, st = p.rstrip('012'), p[-1:]
        if base in VOWELS:
            if base == 'AH' and st == '0':
                v = 'ə'
            elif base == 'ER' and st == '0':
                v = 'ɚ'
            elif base == 'IY' and st == '0':
                v = 'i'
            elif base == 'UW' and st == '0':
                v = 'u'
            elif base == 'IH' and st == '0':
                v = 'ɪ'
            else:
                v = VOWELS[base]
            # ɑː/ɔː/ɪ/e/ʊ + r → ɑːr тощо (r лишаємо окремо)
            out.append(v)
        else:
            out.append(CONS[base])
    s = ''.join(out)
    # другорядний наголос показуємо лише перед головним (як у словниках)
    i = s.find('ˈ')
    if i >= 0:
        s = s[:i] + s[i:].replace('ˌ', '')
    return s


def _word(w):
    lw = w.lower().strip("'")
    if lw in _D:
        return _arpa_to_ipa(_D[lw][0])
    if w.isupper() and len(w) <= 5:      # GPU, FAQ, AI
        parts = [LETTERS.get(c.lower(), '') for c in w]
        return 'ˌ' + ''.join(parts[:-1]) + 'ˈ' + parts[-1] if len(parts) > 1 else parts[0]
    for cut in range(3, len(lw) - 2):       # chatbot = chat + bot
        a, b = lw[:cut], lw[cut:]
        if a in _D and b in _D and len(b) >= 3:
            return _arpa_to_ipa(_D[a][0] + [x.replace('1', '2') for x in _D[b][0]])
    for suf, add in (('s', 'z'), ('ed', 'd'), ('ing', 'ɪŋ'), ('er', 'ɚ')):
        if lw.endswith(suf) and lw[:-len(suf)] in _D:
            return _arpa_to_ipa(_D[lw[:-len(suf)]][0]) + add
    return None


def from_british(ipa, spelling):
    """Запасний шлях: британська IPA → американська простими правилами."""
    s = ipa.strip('/')
    s = s.replace('əʊ', 'oʊ').replace('ɒ', 'ɑː').replace('eə', 'er')
    s = re.sub('(?<!a)ɪə', 'ɪr', s).replace('ʊə', 'ʊr')
    if 'r' in spelling.lower():
        s = re.sub(r'ɑː(?!r)', 'ɑːr', s) if 'ar' in spelling.lower() else s
        s = re.sub(r'ɔː(?!r)', 'ɔːr', s) if 'or' in spelling.lower() else s
        s = re.sub(r'ɜː', 'ɝː', s)
        s = re.sub(r'ə$', 'ɚ', s) if spelling.lower().endswith(('er', 'or', 'ar')) else s
    return s


def ipa(text, british):
    """IPA для слова чи виразу; british — британська IPA як запасний варіант."""
    toks = re.findall(r"[A-Za-z]+(?:'[a-z]+)?", text)
    if not toks:
        return british
    parts = []
    for t in toks:
        p = _word(t)
        if p is None:
            if len(toks) == 1:
                return '/' + from_british(british, text) + '/'
            return '/' + from_british(british, text) + '/'
        parts.append(p)
    return '/' + ' '.join(parts) + '/'
