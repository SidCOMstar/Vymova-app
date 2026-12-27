#!/usr/bin/env bash
# Завантажує моделі розпізнавання мовлення. Моделі не зберігаються в git:
# їх бере CI перед збіркою.
#   assets/asr/    — Kroko (Banafo), англійська потокова, ~71 МБ
#                    (CC-BY-SA, у форматі sherpa-onnx) — для Vymova і Vymova USA;
#   assets/asr_de/ — NeMo FastConformer, німецька, int8, ~136 МБ
#                    (CC-BY-4.0, NVIDIA stt_de_fastconformer_hybrid_large_pc,
#                    у форматі sherpa-onnx) — для Vymova DE;
#   assets/asr_fr/ — Kroko (Banafo), французька потокова, ~68 МБ
#                    (CC-BY-SA, у форматі sherpa-onnx) — для Vymova FR;
#   assets/asr_es/ — NeMo FastConformer, іспанська, int8, ~136 МБ
#                    (CC-BY-4.0, NVIDIA, у форматі sherpa-onnx) — для Vymova ES;
#   assets/asr_it/ — NeMo FastConformer, багатомовна (зокрема італійська),
#                    int8, ~138 МБ (CC-BY-4.0, NVIDIA
#                    stt_multilingual_fastconformer_hybrid_large_pc) — для Vymova IT.
set -euo pipefail
cd "$(dirname "$0")/.."
base=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models
work=build/asr-download
# Контрольні суми архівів (2026-12-21): підмінений чи зіпсований файл зупинить збірку.
check() { echo "$1  $2" | sha256sum -c -; }
mkdir -p "$work" assets/asr assets/asr_de assets/asr_fr assets/asr_es assets/asr_it

if [ -f assets/asr/encoder.onnx ]; then
  echo "Англійська модель уже є"
else
  # Стара модель (до 0.82.0) не має потрапити у збірку.
  rm -f assets/asr/*.int8.onnx
  name=sherpa-onnx-streaming-zipformer-en-kroko-2025-08-06
  curl -fsSL -o "$work/en.tar.bz2" "$base/$name.tar.bz2"
  check c8676e5ff9ac2a85296e53ee0fd4d5fb1db6770e7a7647166eeafe349ade6834 "$work/en.tar.bz2"
  tar xjf "$work/en.tar.bz2" -C "$work"
  cp "$work/$name"/{encoder,decoder,joiner}.onnx "$work/$name/tokens.txt" assets/asr/
fi

if [ -f assets/asr_de/encoder.int8.onnx ]; then
  echo "Німецька модель уже є"
else
  name=sherpa-onnx-nemo-transducer-stt_de_fastconformer_hybrid_large_pc-int8
  curl -fsSL -o "$work/de.tar.bz2" "$base/$name.tar.bz2"
  check 73b3cce9f94a19fc04bc54b55abd576b622e3925a84ddd554a95e5984bc11677 "$work/de.tar.bz2"
  tar xjf "$work/de.tar.bz2" -C "$work"
  for part in encoder decoder joiner; do
    cp "$work/$name/$part.int8.onnx" "assets/asr_de/$part.int8.onnx"
  done
  cp "$work/$name/tokens.txt" assets/asr_de/
fi
if [ -f assets/asr_fr/encoder.onnx ]; then
  echo "Французька модель уже є"
else
  name=sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06
  curl -fsSL -o "$work/fr.tar.bz2" "$base/$name.tar.bz2"
  check e6ffd3dc43725cd6c8137b05c739f15607d0df946b9b90eb141e10059efca024 "$work/fr.tar.bz2"
  tar xjf "$work/fr.tar.bz2" -C "$work"
  cp "$work/$name"/{encoder,decoder,joiner}.onnx "$work/$name/tokens.txt" assets/asr_fr/
fi
if [ -f assets/asr_es/encoder.int8.onnx ]; then
  echo "Іспанська модель уже є"
else
  name=sherpa-onnx-nemo-fast-conformer-transducer-es-1424-int8
  curl -fsSL -o "$work/es.tar.bz2" "$base/$name.tar.bz2"
  check d6d29ffd560c366da1b177b71e79d8733a9a9910dd1ace282d9bfae94e056210 "$work/es.tar.bz2"
  tar xjf "$work/es.tar.bz2" -C "$work"
  cp "$work/$name"/{encoder,decoder,joiner}.int8.onnx "$work/$name/tokens.txt" assets/asr_es/
fi
if [ -f assets/asr_it/encoder.int8.onnx ]; then
  echo "Італійська модель уже є"
else
  name=sherpa-onnx-nemo-fast-conformer-transducer-be-de-en-es-fr-hr-it-pl-ru-uk-20k-int8
  curl -fsSL -o "$work/it.tar.bz2" "$base/$name.tar.bz2"
  check 06072bad277f0f4c29cc866d7c62b0e47936da39afafeae453faa925025ccad6 "$work/it.tar.bz2"
  tar xjf "$work/it.tar.bz2" -C "$work"
  cp "$work/$name"/{encoder,decoder,joiner}.int8.onnx "$work/$name/tokens.txt" assets/asr_it/
fi
ls -la assets/asr assets/asr_de assets/asr_fr assets/asr_es assets/asr_it
