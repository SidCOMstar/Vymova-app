#!/usr/bin/env bash
# Завантажує модель розпізнавання мовлення (Zipformer small, англійська,
# int8, ~28 МБ) у assets/asr/. Модель не зберігається в git: її бере CI
# перед збіркою. Ліцензія моделі: Apache-2.0 (k2-fsa/icefall).
set -euo pipefail
cd "$(dirname "$0")/.."
name=sherpa-onnx-zipformer-small-en-2023-06-26
if [ -f assets/asr/encoder.int8.onnx ]; then echo "Модель уже є"; exit 0; fi
work=build/asr-download
mkdir -p "$work" assets/asr
curl -fsSL -o "$work/m.tar.bz2" \
  "https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/$name.tar.bz2"
tar xjf "$work/m.tar.bz2" -C "$work"
for part in encoder decoder joiner; do
  cp "$work/$name/$part-epoch-99-avg-1.int8.onnx" "assets/asr/$part.int8.onnx"
done
cp "$work/$name/tokens.txt" assets/asr/
ls -la assets/asr
