"""Іспанська транскрипція (IPA) для Vymova ES: літературна вимова Іспанії.

Іспанське письмо майже фонетичне, тож транскрипцію будуємо за правилами,
без сторонніх бібліотек. Наголос ставимо перед складом: /ˈka.sa/ → /ˈkasa/.
Між голосними b, d, g м'які (β, ð, ɣ), ll і y читаються однаково (ʝ).
Запозичення, які не йдуть за правилами, — у FIX.
"""
from __future__ import annotations

import re

FIX = {
    'jersey': 'xeɾˈsei̯', 'hámster': 'ˈxamsteɾ', 'pizza': 'ˈpitsa', 'web': 'web', 'wifi': 'ˈwifi',
    'camping': 'ˈkampin', 'selfi': 'ˈselfi', 'récord': 'ˈrekoɾð', 'kétchup': 'ˈketʃup', 'clip': 'klip', 'clic': 'klik',
    'software': 'ˈsofweɾ', 'stock': 'esˈtok', 'cookies': 'ˈkukis', 'flash': 'ˈflaʃ', 'script': 'esˈkɾipt',
    'chef': 'ʃef', 'puenting': 'ˈpwentin', 'ballet': 'baˈle', 'compost': 'ˈkompost',
    'router': 'ˈruteɾ',
    'usb': 'uˌeseˈβe',
    'club': 'kluβ', 'hielo': 'ˈʝelo', 'hierba': 'ˈʝeɾβa',
    'sándwich': 'ˈsanɡwitʃ', 'sándwiches': 'ˈsanɡwitʃes', 'y': 'i',
}
ACCENT = {'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u'}
VOWELS = set('aeiou')
# Два приголосні, що починають склад разом: li-bro, ha-blar.
ONSETS = {a + b for a in 'pbfkɡβɣ' for b in 'ɾl'} | {'tɾ', 'dɾ', 'ðɾ'}
# Слова без власного наголосу.
CLITICS = {'el', 'la', 'los', 'las', 'de', 'del', 'a', 'al', 'por', 'y', 'en', 'con',
           'se', 'que', 'para', 'he', 'un', 'lo'}


def _sounds(word: str) -> list[tuple[str, bool, bool]]:
    """[(звук, чи це голосна-вершина складу, чи наголошена значком)]."""
    out, i, n = [], 0, len(word)
    while i < n:
        c, nxt = word[i], word[i + 1] if i + 1 < n else ''
        nxt2 = word[i + 2] if i + 2 < n else ''
        front = nxt in 'eiéí' and nxt != ''
        base = ACCENT.get(c, c)
        if base in VOWELS or c == 'ü':
            out.append(('u' if c == 'ü' else base, True, c in ACCENT))
        elif c == 'h':
            pass
        elif c == 'c' and nxt == 'h':
            out.append(('tʃ', False, False)); i += 1
        elif c == 'l' and nxt == 'l':
            out.append(('ʝ', False, False)); i += 1
        elif c == 'r':
            strong = nxt == 'r' or i == 0 or word[i - 1] in 'nls'
            out.append(('r' if strong else 'ɾ', False, False))
            i += nxt == 'r'
        elif c == 'q' or (c == 'g' and nxt == 'u' and nxt2 != '' and nxt2 in 'eiéí'):
            out.append(('k' if c == 'q' else 'ɡ', False, False)); i += 1
        elif c == 'y':
            # У кінці слова (hoy, muy) — напівголосна.
            out.append(('i', True, False) if i == n - 1 else ('ʝ', False, False))
        elif c == 'c':
            out.append(('θ' if front else 'k', False, False))
            if front and out[-2:-1] == [('θ', False, False)]:
                out.pop()
        elif c == 'x':
            out += [('k', False, False), ('s', False, False)]
        else:
            simple = {'v': 'b', 'z': 'θ', 'j': 'x', 'ñ': 'ɲ', 'g': 'x' if front else 'ɡ'}
            out.append((simple.get(c, c), False, False))
        i += 1
    return out


def _word(word: str, prev: str, phrase: bool) -> str:
    """Транскрипція одного слова; prev — останній звук попереднього слова,
    phrase — чи слово стоїть у фразі."""
    if word in FIX:
        return FIX[word]
    # Прислівники на -mente мають два наголоси, сильніший — на men.
    if len(word) > 7 and word.endswith('mente'):
        return _word(word[:-5], prev, phrase).replace('ˈ', 'ˌ') + 'ˈmente'
    raw = _sounds(word)
    # Слабкі i, u поруч з іншою голосною — частина того самого складу.
    snd: list[list] = [[s, v, a] for s, v, a in raw]
    for k, (s, v, a) in enumerate(snd):
        if not v or s not in 'iu' or a:
            continue
        after = k + 1 < len(snd) and raw[k + 1][1]
        before = k > 0 and snd[k - 1][1]
        if after:
            snd[k] = ['j' if s == 'i' else 'w', False, False]
        elif before:
            snd[k] = ['i̯' if s == 'i' else 'u̯', False, False]
    # М'які b, d, g і носові перед приголосною.
    last = prev
    for k, item in enumerate(snd):
        s = item[0]
        hard = last == '' or last in 'mnɲŋ' or (last == 'l' and s == 'd')
        if s in 'bdɡ' and not item[1] and not hard:
            item[0] = {'b': 'β', 'd': 'ð', 'ɡ': 'ɣ'}[s]
        if s == 'n' and k + 1 < len(snd):
            f = snd[k + 1][0]
            item[0] = 'ŋ' if f in 'kɡx' else 'm' if f in 'bpf' else 'n'
        last = item[0]
    peaks = [k for k, x in enumerate(snd) if x[1]]
    if len(peaks) < 2:
        # У фразі наголошене й односкладове слово: el pez → /el ˈpeθ/.
        return ('ˈ' if phrase else '') + ''.join(x[0] for x in snd)
    # Початки складів.
    starts = [0]
    for p, q in zip(peaks, peaks[1:]):
        k = p + 1
        while k < q and snd[k][0] in ('i̯', 'u̯'):
            k += 1
        cons = [j for j in range(k, q) if snd[j][0] not in 'jw']
        if not cons:
            starts.append(k)
        elif len(cons) == 1 or snd[cons[-2]][0] + snd[cons[-1]][0] not in ONSETS:
            starts.append(cons[-1])
        else:
            starts.append(cons[-2])
    marked = [i for i, p in enumerate(peaks) if snd[p][2]]
    if marked:
        stress = marked[0]
    else:
        stress = len(peaks) - (2 if word[-1] in 'aeiouns' else 1)
    at = starts[stress]
    return ''.join(('ˈ' if j == at else '') + x[0] for j, x in enumerate(snd))


def ipa_word(text: str) -> str:
    """'/…/' для слова чи короткої фрази."""
    words = re.findall(r'[a-záéíóúüñ]+', text.lower())
    out, prev = [], ''
    for w in words:
        t = _word(w, prev, len(words) > 1)
        if w in CLITICS:
            t = t.replace('ˈ', '')
        out.append(t)
        prev = t[-1]
    return '/' + ' '.join(out) + '/'


if __name__ == '__main__':
    import sys
    for w in sys.argv[1:]:
        print(w, ipa_word(w))
