#!/bin/bash
set -e

python3 make_gds.py --cellname td --boundary "0/0" "152/5" --foreground "81/0" --invert-alpha --threshold 196 --pixel-size 0.6 td.png td.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc -rd decks="all,-antenna,-density" -rd input=td.gds -rd report=drc_results.lyrdb -rd run_mode=deep

python3 make_gds.py --cellname avali --boundary "0/0" "152/5" --foreground "81/0" "46/0" --pixel-size 0.6 Logo_BW.png avali.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/scripts/slots.drc -rd input=avali.gds -rd output=avali.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc -rd decks="all,-antenna,-density" -rd input=avali.gds -rd report=drc_results.lyrdb -rd run_mode=deep

python3 make_gds.py --cellname warning --boundary "0/0" "152/5" --foreground "81/0" --threshold 128 --pixel-size 0.7 warning.png warning.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc -rd decks="all,-antenna,-density" -rd input=warning.gds -rd report=drc_results.lyrdb -rd run_mode=deep

python3 make_gds.py --cellname no_ai_m5 --boundary "0/0" "152/5" --foreground "81/0" --threshold 100 --dontfix --pixel-size 0.6 no_ai_high.png no_ai_m5.gds
python3 make_gds.py --cellname no_ai_m4 --boundary "0/0" "152/5" --foreground "46/0" --threshold 100 --dontfix --pixel-size 0.6 no_ai_low.png no_ai_m4.gds
python3 gen_merged_gds.py no_ai_m5.gds no_ai_m4.gds no_ai no_ai.gds
rm no_ai_m5.gds no_ai_m4.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc -rd decks="all,-antenna,-density" -rd input=no_ai.gds -rd report=drc_results.lyrdb -rd run_mode=deep

python3 make_gds.py --cellname logo_l1 --boundary "0/0" "152/5" --foreground "46/0" --invert-alpha --threshold 196 --pixel-size 0.88 --gap-width=0.47 logo_l1.png logo_l1.gds
python3 make_gds.py --cellname logo_l2 --boundary "0/0" "152/5" --foreground "46/0" --invert-alpha --threshold 196 --pixel-size 0.88 --gap-width=0.42 logo_l2.png logo_l2.gds
python3 make_gds.py --cellname logo_l3 --boundary "0/0" "152/5" --foreground "46/0" --invert-alpha --threshold 196 --pixel-size 0.88 --gap-width=0.6 logo_l3.png logo_l3.gds
python3 gen_merged_gds.py logo_l1.gds logo_l2.gds logo_l3.gds logo logo.gds
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc -rd decks="all,-antenna,-density" -rd input=logo.gds -rd report=drc_results.lyrdb -rd run_mode=deep

rm drc_results.lyrdb
