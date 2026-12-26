<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-aliasing.csd: What Aliasing Sounds Like
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          chn_k     "family", 1
          chn_k     "freq", 1
          chn_k     "graph_index", 2
          chn_k     "lvl", 1
          chn_k     "table", 1
          chn_k     "type", 1
          chn_k     "vco2type", 1

          instr     1
kfreq     init      457.2  ; Frequency, 40 to 6000
klvl      init      0.09   ; Level, 0 to 1
kfamily   init      0      ; Oscillator family, 0 to 1: oscil | vco2
ktype     init      2      ; Oscillator: Type, 0 to 2: no interp | linear | cubic
kvco2type init      1      ; VCO 2type, 0 to 1: saw | square
ktable    init      8      ; Oscillator: Table, 0 to 8: sine 128 pts | sine 256 pts | sine 512 pts | sine 1024 pts | sine 2048 pts | square 128 | square 2048 | saw 128 | saw 2048
ktrig     changed   ktable, kvco2type
          if ktrig == 1 then
          reinit    contin
          endif
itable    init      0

contin:
          if kfamily == 0 then
itable    =         i(ktable) + 1
          if ktype == 0 then
aout      oscil     klvl, kfreq, itable
          elseif ktype == 1 then
aout      oscili    klvl, kfreq, itable
          elseif ktype == 2 then
aout      oscil3    klvl, kfreq, itable
          endif
          elseif kfamily == 1 then
ivcomode  =         (i(kvco2type) == 0 ? 0 : 10)
aout      vco2      klvl, kfreq, ivcomode
          endif
          rireturn

          chnset    9, "graph_index"
          outs      aout*8.4, aout*8.4
          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1
f 2 0 256 10 1
f 3 0 512 10 1
f 4 0 1024 10 1
f 5 0 2048 10 1
f 6 0 128 7 1 64 1 0 -1 64 -1
f 7 0 2048 7 1 1024 1 0 -1 1024 -1
f 8 0 128 7 1 128 -1
f 9 0 2048 7 1 2048 -1
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
