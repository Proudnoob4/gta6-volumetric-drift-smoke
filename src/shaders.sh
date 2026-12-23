#!/bin/bash
# compile chaque passe en parallele puis les range dans shaders.h
cd "$(dirname "$0")"; K="/c/Program Files (x86)/Windows Kits/10/bin/10.0.26100.0/x64/dxc.exe"
E="Advect Curl Confine Diverge Clear1 Jacobi Project Predict Transport TrailStep OccTrail OccFine Noise Light Ambient MarchCS Compose ComposeOut"
rm -f sortie/*.h
for e in $E; do "$K" -nologo -T cs_6_0 -O3 -E $e -Fh sortie/$e.h -Vn g_$e fumee.hlsl > sortie/$e.log 2>&1 & done; wait
ok=1; for e in $E; do [ -f sortie/$e.h ] || { echo "ECHEC $e"; head -12 sortie/$e.log; ok=0; }; done
[ $ok = 1 ] || exit 1
{ for e in $E; do echo "#include \"sortie/$e.h\""; done; } > shaders.h; grep -h -i warning sortie/*.log | sort | uniq -c | head; echo "shaders OK"
