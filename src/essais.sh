#!/bin/bash
# reconstruit, lance les scenes demandees l'une apres l'autre et fait les planches
cd "$(dirname "$0")"; PY=${PY:-python}
cmd //c construit-essai.bat 2>&1 | grep -i -E "error|warning C4" ; rm -f sortie/*.ppm
for m in "$@"; do timeout 60 sortie/essai.exe $m | grep -v "^image [0-9]*$"; done
f=""; for m in "$@"; do case $m in burn) k="059 119 239";; pneu) k="089 119 179";; rond) k="089 179 359";; trafic) k="179 239 299";; *) k="119 239 299";; esac; for i in $k; do f="$f sortie/${m}_$i.ppm"; done; done
$PY -I -X utf8 planche.py sortie/planche.png 3 ${RED:-2} $f
