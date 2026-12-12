#!/usr/bin/env bash
# Завантажує модель розпізнавання мовлення (NeMo Conformer-CTC small, int8,
# ~46 МБ) у assets/asr/. Модель не зберігається в git: її бере CI перед збіркою.
# Ліцензія моделі: CC-BY-4.0 (NVIDIA, stt_en_conformer_ctc_small).
set -euo pipefail
cd "$(dirname "$0")/.."
name=sherpa-onnx-nemo-ctc-en-conformer-small
if [ -f assets/asr/model.int8.onnx ]; then echo "Модель уже є"; exit 0; fi
tmp=$(mktemp -d)
curl -fsSL -o "$tmp/m.tar.bz2" \
  "https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/$name.tar.bz2"
tar xjf "$tmp/m.tar.bz2" -C "$tmp" "$name/model.int8.onnx" "$name/tokens.txt"
cp "$tmp/$name/model.int8.onnx" "$tmp/$name/tokens.txt" assets/asr/
rm -rf "$tmp"
ls -la assets/asr
