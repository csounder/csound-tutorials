<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-akbari-missa-01.csd: A Choir a Fifth Above Itself
; David Akbari. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

itmp      ftgen     1, 0, 16384, 20, 9, 1

          instr     1

al        diskin2   "brahms.aif", 1

fl        pvsanal   al, 1024, 1024/4, 1024, -1
fr        pvsanal   al, 1024, 1024/4, 1024, -1

f0l       pvsblur   fl, 0.0618, 0.2
f0r       pvsblur   fr, 0.0618, 0.2

; a0l pvsynth f0l
a0l       pvsadsyn  f0l, 32, 1
; a1l pvsadsyn f0l, 32, 1.33
a1l       pvsadsyn  f0l, 32, 1.49831

; a0r pvsynth f0r
a0r       pvsadsyn  f0r, 32, 1
a1r       pvsadsyn  f0r, 32, 1.33
; a1r pvsadsyn f0r, 32, 1.49831

amixl     =         (a0l + a1l)/1.618
amixr     =         (a0r + a1r)/1.618

kenv      linenr    1, 0.01, 0.01, 0.01

amixl     =         amixl*kenv
amixr     =         amixr*kenv

          outs      amixl, amixr

          endin
</CsInstruments>
<CsScore>
i 1 0 8
</CsScore>
</CsoundSynthesizer>
