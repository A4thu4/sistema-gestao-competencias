#!/usr/bin/env bash
# Renderiza .puml de uma pasta local em PNG na VM trabalhadora (Docker plantuml) e traz os PNGs de volta.
# Uso: render-puml.sh <pasta_diagramas> [arquivo.puml ...]   (sem arquivos: todos os .puml da pasta)
set -euo pipefail
VM="${SGC_VM:?defina SGC_VM=usuario@host da VM com Docker}"
DIR="$(realpath "${1:?pasta de diagramas}")"; shift
NOME="$(echo "$DIR" | md5sum | cut -c1-8)"
DEST="projects/sgc/render/$NOME"
ssh $VM "mkdir -p $DEST"
if [[ $# -gt 0 ]]; then ARQS="$*"; else ARQS="*.puml"; fi
# rsync, render e cópia de volta ficam todos sob o mesmo lock, para frentes paralelas não apagarem PNGs umas das outras
exec 9>"/tmp/sgc-render-$NOME.lock"; flock 9
rsync -a --include='*.puml' --include='*.iuml' --exclude='*' "$DIR"/ "$VM:$DEST/"
ssh $VM "cd $DEST && nice -n 10 sudo -n docker run --rm -m 800m --cpus 1 \
  -v \$PWD:/d -w /d plantuml/plantuml:1.2024.7 -tpng -charset UTF-8 $ARQS 2>&1; true"
rsync -a --include='*.png' --exclude='*' "$VM:$DEST/" "$DIR/"
echo "PNGs em $DIR"
