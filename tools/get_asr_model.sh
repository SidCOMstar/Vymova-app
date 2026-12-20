#!/usr/bin/env bash
# Завантажує моделі розпізнавання мовлення. Моделі не зберігаються в git:
# їх бере CI перед збіркою.
#   assets/asr/    — Zipformer small, англійська, int8, ~28 МБ
#                    (Apache-2.0, k2-fsa/icefall) — для Vymova і Vymova USA;
#   assets/asr_de/ — NeMo FastConformer, німецька, int8, ~136 МБ
#                    (CC-BY-4.0, NVIDIA stt_de_fastconformer_hybrid_large_pc,
#                    у форматі sherpa-onnx) — для Vymova DE.
set -euo pipefail
cd "$(dirname "$0")/.."
base=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models
work=build/asr-download
mkdir -p "$work" assets/asr assets/asr_de

if [ -f assets/asr/encoder.int8.onnx ]; then
  echo "Англійська модель уже є"
else
  name=sherpa-onnx-zipformer-small-en-2023-06-26
  curl -fsSL -o "$work/en.tar.bz2" "$base/$name.tar.bz2"
  tar xjf "$work/en.tar.bz2" -C "$work"
  for part in encoder decoder joiner; do
    cp "$work/$name/$part-epoch-99-avg-1.int8.onnx" "assets/asr/$part.int8.onnx"
  done
  cp "$work/$name/tokens.txt" assets/asr/
fi

if [ -f assets/asr_de/encoder.int8.onnx ]; then
  echo "Німецька модель уже є"
else
  name=sherpa-onnx-nemo-transducer-stt_de_fastconformer_hybrid_large_pc-int8
  curl -fsSL -o "$work/de.tar.bz2" "$base/$name.tar.bz2"
  tar xjf "$work/de.tar.bz2" -C "$work"
  for part in encoder decoder joiner; do
    cp "$work/$name/$part.int8.onnx" "assets/asr_de/$part.int8.onnx"
  done
  cp "$work/$name/tokens.txt" assets/asr_de/
fi
ls -la assets/asr assets/asr_de
